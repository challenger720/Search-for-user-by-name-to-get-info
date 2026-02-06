$users = Import-Csv "C:\Temp\trainee.csv"

$results = foreach ($u in $users) {
    Get-ADUser -Filter "Surname -eq '$($u.LastName)' -and GivenName -eq '$($u.FirstName)'" `
        -Properties GivenName,Surname,mobile |
    Select-Object `
        @{Name='LastName'; Expression={$_.Surname}},
        @{Name='FirstName'; Expression={$_.GivenName}},
        @{Name='Mobile'; Expression={
            $digits = ($_.mobile -replace '\D','')
            if ($digits.Length -eq 10) {
                "$($digits.Substring(0,3))-$($digits.Substring(3,3))-$($digits.Substring(6,4))"
            }
        }}
}

$results | Export-Csv "C:\Temp\trainee_output.csv" -NoTypeInformation
