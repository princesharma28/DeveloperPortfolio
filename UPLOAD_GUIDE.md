# Upload and evidence guide

## A. Publish this project as a new repository

The capstone requires a **public repository named exactly `DeveloperPortfolio`**. The existing `developer-portfolio` repository is a different repository; keep it as-is.

1. Extract `DeveloperPortfolio.zip`.
2. On GitHub, choose **New repository**, enter `DeveloperPortfolio`, select **Public**, and create it without adding a README (the project already has one).
3. Install/open GitHub Desktop and clone the new empty repository.
4. Copy the contents inside the extracted `DeveloperPortfolio` folder into the cloned repository folder. Keep the root files and all five folders.
5. Commit the question folders in stages with conventional messages, then push to GitHub. Q3 requires at least eight commits total; do not make one giant upload commit. Suggested commit sequence is listed below.

Suggested commits (make them as work is completed):

1. `docs: add Linux system profile and binary conversion`
2. `docs: add Linux command outputs`
3. `feat: add system information report script`
4. `feat: add timestamped folder backup script`
5. `data: add GitHub and JSONPlaceholder API responses`
6. `docs: add API summary and Python client`
7. `docs: add technical resume PDF`
8. `docs: add semester-wise learning roadmap`
9. `docs: add profile evidence screenshots`
10. `feat: add GitHub Pages portfolio website`

These are suggested messages, not proof that work has run. Replace pending files with your real results before the related commits.

## B. Fill the Linux evidence on your Linux terminal

Open a terminal in the cloned repository. Run the commands in `Linux/README.md` and paste their actual output into `Linux/system_profile.md` and `Linux/commands_output.txt`. Do not leave `PENDING` in a submitted file.

## C. Run scripts and capture proof

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
ROLL_NUMBER='your actual roll number' ./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

The script defaults to PENDING so you do not accidentally publish a student identifier. If the instructor requires the actual roll number in a public file, confirm that requirement with them before changing it. Capture the system report and backup success with the archive name and size. Save screenshots as `Screenshots/sysinfo_demo.png` and `Screenshots/backup_demo.png`.

## D. Run API demonstration

Follow `API/README.md` in Linux with `curl` and `jq`. Save a screenshot showing the commands and output as `Screenshots/api_demo.png`.

## E. Check profiles, Pages, and evidence

- Confirm GitHub profile README, bio, skills, and pinned capstone repo.
- Confirm LinkedIn headline, education, and the capstone project entry.
- In the new repository, open **Settings → Pages**, choose **Deploy from a branch → main → /(root) → Save**.
- Wait for the Pages URL to appear, open it, and capture `Screenshots/github_pages.png`.
- Capture `Screenshots/github_profile.png` and `Screenshots/linkedin_profile.png` from the real account pages.
- Add each screenshot to `Screenshots/` and link it from the root `README.md` before committing.

Screenshots in the starter bundle are intentionally not fabricated. The Linux profile/output and script output files are also marked pending until they are collected on your machine.

