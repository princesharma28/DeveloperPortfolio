# Q2 — Run and verify the scripts on Linux

The scripts are drafted but have not been run on Linux yet because WSL is not installed in the current environment. Before submission:

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
ROLL_NUMBER='<your real roll number>' ./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

Also verify the missing-argument behavior:

```bash
./ShellScripts/backup.sh
```

It should print `Usage: ./backup.sh <folder>` and return a nonzero exit code. Take the required screenshot of a successful backup and save it as `Screenshots/backup_demo.png`. The script stores archives and its log under `~/DeveloperPortfolio_Backups/`.
