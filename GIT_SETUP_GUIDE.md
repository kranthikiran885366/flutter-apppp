# Git Setup & Deployment Guide

This guide will help you set up Git and push your EventHub Flutter app to GitHub.

## Prerequisites

- Git installed on your machine
- GitHub account (https://github.com)
- Repository already created: https://github.com/kranthikiran885366/flutter-apppp.git

## Step-by-Step Setup

### Step 1: Navigate to Project Directory

```bash
cd /vercel/share/v0-project
```

### Step 2: Initialize Git Repository

```bash
git init
```

**What this does:** Creates a new `.git` directory to track version history.

### Step 3: Add All Files to Staging Area

```bash
git add .
```

**What this does:** Stages all files (respecting .gitignore) for commit.

**Verify with:**
```bash
git status
```

### Step 4: Create Initial Commit

```bash
git commit -m "Initial commit: Complete EventHub Flutter app with 21 screens, animations, and full UI"
```

**What this does:** Creates your first commit with all project files.

### Step 5: Create and Switch to Main Branch

```bash
git branch -M main
```

**What this does:** Renames the default branch to 'main' (GitHub standard).

### Step 6: Add Remote Repository

```bash
git remote add origin https://github.com/kranthikiran885366/flutter-apppp.git
```

**What this does:** Connects your local repo to GitHub.

**Verify with:**
```bash
git remote -v
```

### Step 7: Push to GitHub

```bash
git push -u origin main
```

**What this does:** 
- Pushes all commits to GitHub
- Sets up tracking (next push will be simpler)
- Creates main branch on GitHub if it doesn't exist

## Complete Command Sequence

Copy and paste this entire sequence:

```bash
cd /vercel/share/v0-project

git init

git add .

git commit -m "Initial commit: Complete EventHub Flutter app with 21 screens, animations, and full UI"

git branch -M main

git remote add origin https://github.com/kranthikiran885366/flutter-apppp.git

git push -u origin main
```

## After Initial Push

### Making Updates

When you make changes to the code:

```bash
# Stage changes
git add .

# Commit with meaningful message
git commit -m "Description of changes"

# Push to GitHub
git push
```

### Checking Status

```bash
# See what files changed
git status

# See commit history
git log

# See what will be committed
git diff --cached
```

## Branching Strategy (Optional)

For organized development:

```bash
# Create feature branch
git checkout -b feature/feature-name

# Make changes and commit
git add .
git commit -m "Feature description"

# Push feature branch
git push origin feature/feature-name

# Create Pull Request on GitHub
```

## Troubleshooting

### Error: "fatal: not a git repository"

**Solution:** Run `git init` first

### Error: "remote already exists"

**Solution:** Remove existing remote and re-add:
```bash
git remote remove origin
git remote add origin https://github.com/kranthikiran885366/flutter-apppp.git
```

### Error: "permission denied (publickey)"

**Solution:** Set up SSH keys on GitHub:
1. Generate: `ssh-keygen -t ed25519 -C "your_email@example.com"`
2. Add to GitHub: https://github.com/settings/keys
3. Test: `ssh -T git@github.com`

### Error: "Your branch is ahead of origin/main"

**Solution:** Push your changes:
```bash
git push
```

## Useful Commands Reference

```bash
# Initialize repository
git init

# Clone repository
git clone <url>

# Check status
git status

# Add files
git add .           # Add all
git add file.dart   # Add specific file

# Commit
git commit -m "message"

# Branches
git branch                    # List branches
git branch -M main           # Rename to main
git checkout -b feature-name # Create and switch

# Remote
git remote -v                # List remotes
git remote add origin <url>  # Add remote
git remote remove origin     # Remove remote

# Push/Pull
git push                      # Push to default branch
git push -u origin main      # Push and set upstream
git pull                     # Fetch and merge
git pull --rebase           # Fetch and rebase

# View history
git log                      # Full history
git log --oneline           # Short history
git log -p                  # History with changes

# Undo changes
git restore file.dart       # Undo changes in file
git reset --soft HEAD~1    # Undo last commit (keep changes)
git reset --hard HEAD~1    # Undo last commit (discard changes)
```

## Project Structure in GitHub

After pushing, your repository will contain:

```
flutter-apppp/
├── flutter_app/              # Flutter project
│   ├── lib/
│   │   ├── main.dart
│   │   ├── config/
│   │   ├── core/
│   │   ├── features/
│   │   └── assets/
│   ├── pubspec.yaml
│   ├── android/
│   ├── ios/
│   ├── test/
│   └── README.md
├── README.md                 # Main documentation
├── .gitignore               # Git ignore rules
├── GIT_SETUP_GUIDE.md      # This file
└── [Other documentation files]
```

## GitHub Pages (Optional)

To create a project website:

1. Go to repository Settings
2. Find "Pages" section
3. Select branch: main
4. Select folder: /docs
5. Create docs/index.html with project info

## GitHub Actions (Optional)

For automated testing and building:

Create `.github/workflows/flutter.yml`:

```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
```

## Verification Checklist

After pushing to GitHub, verify:

- [ ] Repository exists on GitHub
- [ ] All files are visible
- [ ] README.md displays correctly
- [ ] .gitignore is respected
- [ ] No large files (>100MB)
- [ ] Commit history shows
- [ ] Can clone repository
- [ ] Can make pull requests
- [ ] Actions pass (if configured)

## Next Steps

1. Add team members as collaborators (Settings > Collaborators)
2. Set up branch protection (Settings > Branches)
3. Configure issues template (Settings > Issues)
4. Add project board (Projects tab)
5. Document issues and track progress

## Security Notes

- Never commit API keys or secrets
- Use .env files for sensitive data
- Add secrets to GitHub Secrets (not in repo)
- Review code before merging
- Keep dependencies updated

## Deployment

### Release Version

```bash
# Create a release tag
git tag -a v1.0.0 -m "Version 1.0.0 - Initial release"

# Push tags to GitHub
git push origin v1.0.0

# Or push all tags
git push origin --tags
```

### GitHub Releases

1. Go to Repository > Releases
2. Click "Create a new release"
3. Select tag version
4. Add release notes
5. Upload APK/IPA files
6. Publish release

## Continuous Deployment (Optional)

For auto-deployment to app stores:
1. Configure GitHub Actions
2. Set up Fastlane
3. Configure store credentials
4. Set up CD pipeline

---

**Ready to deploy!** 

Run the complete command sequence above to push your EventHub app to GitHub.

For more information: https://docs.github.com/en/repositories
