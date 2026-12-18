$BackupDir="$HOME\.cache\nvim\old"

New-Item $BackupDir -Type directory

Remove-Item "$BackupDir\vimrc"
Remove-Item "$BackupDir\goda_vim" -Recurse
Remove-Item "$BackupDir\vim" -Recurse

Move-Item "$HOME\.vimrc" "$BackupDir\vimrc"
Move-Item "$HOME\AppData\Local\goda_vim" "$BackupDir\goda_vim"
Move-Item "$HOME\.vim" "$BackupDir\vim"

New-Item -Type Directory "$HOME\AppData\Local\goda_vim"
New-Item -Type Directory "$HOME\AppData\Local\goda_vim\goda-pm"
New-Item -Type Directory "$HOME\AppData\Local\goda_vim\goda-cmp"

Copy-Item "..\vimrc" "$HOME\.vimrc"
Copy-Item "..\init_goda.vim" "$HOME\AppData\Local\goda_vim\init.vim"
Copy-Item "..\vim" "$HOME\.vim" -Recurse

Copy-Item "..\vim\goda\config_goda-vim\goda-cmp\config.go" "$HOME\AppData\Local\goda_vim\goda-cmp\config.go"
Copy-Item "..\vim\goda\config_goda-vim\goda-cmp\main.go" "$HOME\AppData\Local\goda_vim\goda-cmp\main.go"
Copy-Item "..\vim\goda\config_goda-vim\goda-pm\main.go" "$HOME\AppData\Local\goda_vim\goda-pm\main.go"
