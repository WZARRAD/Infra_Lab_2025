Version 1.4 : correction, ajout de fonctions, sécurité, et mise en situation de production

# Prérequis : module NTFSSSecurity installé
Import-module NTFSSSecurity

param(
    [string]$CSVFile = "C:\SCRIPTS\UsersImport.csv"
)

# Vérifie si dossier de logs existe
if (!(Test-Path "C:\Logs")) {
    New-Item -ItemType Directory -Path "C:\Logs" -Force
}

function CreatePersonnalFiles {
    param(
        [string]$Login
    )
    New-Item -ItemType Directory -Path "E:\UTILISATEURS\$Login" -Force 
    New-SmbShare -Name $Login -Path "E:\UTILISATEURS\$Login" -FullAccess "Administrators" -ChangeAccess $Login 
    Add-NTFSAccess -Path "E:\UTILISATEURS\$Login" -Account "AXEPLANE\$Login" -AccessRights Modify 
    Add-NTFSAccess -Path "E:\UTILISATEURS\$Login" -Account "BUILTIN\Administrators" -AccessRights FullControl 
    Set-ADUser -Identity $Login -HomeDrive "Z:" -HomeDirectory "\\SRV-AD-2025\$Login"
}

if (Test-Path $CSVFile) {
    $CSVData = Import-CSV -Path $CSVFile -Delimiter ";" -Encoding UTF8
} else {
    Write-Output "Le fichier spécifié est introuvable !"
    exit
} 

foreach ($User in $CSVData) {
    $GivenName = $User.GivenName
    $Surname = $User.Surname
    $Login = $User.Login
    $Mail = "$Login@axeplane.loc"
    $Service = $User.Service
    $Function = $User.Function
    $OU = $User.Group

    if (-not $Login -or -not $Surname -or -not $GivenName -or -not $OU) {
        Write-Warning "Utilisateur $GivenName $Surname incomplet : ligne ignorée"
        continue
    }

    if (Get-ADUser -Filter {SamAccountName -eq $Login}) {
        Write-Warning "L'identifiant $Login existe déjà dans l'AD"
        continue
    }

    $Password = [System.Web.Security.Membership]::GeneratePassword(12,3)
    $AccountPassword = ConvertTo-SecureString $Password -AsPlainText -Force

    try {
        New-ADUser `
            -Name "$Surname $GivenName" `
            -DisplayName "$Surname $GivenName" `
            -GivenName $GivenName `
            -Surname $Surname `
            -SamAccountName $Login `
            -UserPrincipalName "$Mail" `
            -EmailAddress $Mail `
            -Title "$Function" `
            -Department "$Service" `
            -Path "OU=$OU,DC=axeplane,DC=loc" `
            -AccountPassword $AccountPassword `
            -ChangePasswordAtLogon $true `
            -Enabled $true `
            -ErrorAction Stop

        CreatePersonnalFiles -Login $Login

        "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] - Created user : $Login ($GivenName $Surname)" | Out-File -Append C:\Logs\users_created.log
        "$GivenName;$Surname;$Login;$Password;$Mail;$Function;$Service" | Add-Content -Path "C:\Logs\CreatedUsers.csv"
    }
    catch {
        "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] - ERROR création utilisateur $Login : $_" | Out-File -Append C:\Logs\errors.log
    }
}
