# First-time setup (Windows)

## 1. Install Git
Download and install Git for Windows from https://git-scm.com/download/win.
Verify:
```cmd
git --version
```

## 2. Install AWS CLI v2
Download the Windows AWS CLI v2 installer from:
https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
Verify:
```cmd
aws --version
```

## 3. Configure credentials
For a simple training IAM user (only if your institution provides one):
```cmd
aws configure
```
Enter Access Key ID, Secret Access Key, default region (example `ap-south-1`) and output format (`json`).
Prefer temporary credentials / IAM Identity Center where available. Never paste credentials into GitHub or command files.

## 4. Verify identity and region
```cmd
aws sts get-caller-identity
aws configure get region
aws configure list
```

## 5. Clone the repository
```cmd
git clone https://github.com/<YOUR-GITHUB-USERNAME>/AWS-Cloud-Practicals.git
cd AWS-Cloud-Practicals
```

## 6. Update later
```cmd
git pull origin main
```

If you edited files and Git refuses to pull because of local changes:
```cmd
git status
git add .
git commit -m "Update practical notes"
git pull --rebase origin main
git push origin main
```
Resolve any merge conflicts before continuing.
