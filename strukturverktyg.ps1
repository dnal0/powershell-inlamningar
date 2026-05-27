# Enkelt Powershellscript 

# Funktion: Skapa Mapp-struktur
# Denna funktion gör allt arbete för att skapa mappar och loggfiler

function Skapa-Mappstruktur {
    param (
        [string]$MappNamn
    )

    try {
        # Skapa huvudmappen
        New-Item -Path $MappNamn -ItemType Directory -Force | Out-Null

        # Skapa undermappar
        New-Item -Path "$MappNamn\logs"    -ItemType Directory -Force | Out-Null
        New-Item -Path "$MappNamn\scripts" -ItemType Directory -Force | Out-Null
        New-Item -Path "$MappNamn\temp"    -ItemType Directory -Force | Out-Null


        # Skapa loggfilen med dagens datum
        $idag = Get-Date -Format "yyyy-MM-dd"
        $loggfil = "$MappNamn\logs\log-$idag.txt"

        # Meddelandet som ska skrivas i loggfilen
        $meddelande = "Struktur skapad: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

        # Skriv meddelande till loggfilen
        Add-Content -Path $loggfil -Value $meddelande 

        # Berätta för användaren att det gick bra
        Write-Host "Strukturen är skapad i mappen: $MappNamn"

    } catch { 
        # om något går fel
        Write-Error "Något gick fel: $($_.Exception.Message)"
    }

}

# Huvudprogrammet börjar här 
Write-Host "=== Välkommen till Strukturverktyg! ==="

# Fråga användaren efter namnet på mappen
$MappNamn = Read-Host "Ange ett namn för huvudmappen"

# Anropa funktionen och skicka med namnet
Skapa-Mappstruktur -MappNamn $MappNamn

Write-Host "`nKlart! Du kan nu titta i mappen '$MappNamn'."
Write-Host "Loggfilen ligger i $MappNamn\logs\"