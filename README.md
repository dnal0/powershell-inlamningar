# Strukturverktyg - PowerShell Inlämning 1

## Beskrivning
Detta skript skapar automatiskt en mappstruktur enligt uppgiften. 

När du kör skriptet:
- Frågar det efter ett namn på huvudmappen
- Skapar huvudmappen + undermapparna `logs`, `scripts` och `temp`
- Skapar en loggfil i `logs`-mappen med dagens datum
- Skriver ett meddelande i loggfilen

## Hur man kör skriptet

1. Öppna PowerShell
2. Navigera till mappen där skriptet ligger (t.ex. `cd ~/Desktop/inlamning1`)
3. Kör kommandot:
   .\strukturverktyg.ps1