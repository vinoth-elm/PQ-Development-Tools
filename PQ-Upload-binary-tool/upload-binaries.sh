#!/bin/bash

# Ask the user to select Single or Dual
echo "Select the binary type:"
echo "1. Single"
echo "2. Dual"
read -r -p "Enter your choice (1/2): " CHOICE

# Select GitHub repository and local directory
case "$CHOICE" in
    1)
        REPO_URL="https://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@github.com/Raghu41189/rockpi_binary.git"
        REPO_DIR="$HOME/rockpi-binaries"
        GW_BINARY="gwbuild"
        ;;
    2)
        REPO_URL="https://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@github.com/Raghu41189/rockpi_Dual_binary.git"
        REPO_DIR="$HOME/rockpi-dual-binaries"
        GW_BINARY="gwbuild-Dual"
        ;;
    *)
        echo "ERROR: Invalid choice. Please select 1 or 2."
        exit 1
        ;;
esac

# GitHub branch
BRANCH="main"

# Binaries to upload
BINARIES=(
    "$GW_BINARY"
    "WriteRawLogData"
)

echo "Selected repository: $REPO_URL"
echo "Local repository directory: $REPO_DIR"

# Ask the user to enter the source directory
read -r -p "Enter the source directory path: " SOURCE_DIR

# Check whether the directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory does not exist!"
    exit 1
fi

# Check whether required binaries exist
MISSING=0

for file in "${BINARIES[@]}"
do
    if [ ! -f "$SOURCE_DIR/$file" ]; then
        echo "ERROR: Required binary '$file' not found!"
        MISSING=1
    fi
done

if [ "$MISSING" -eq 1 ]; then
    echo "Please check the missing binary files."
    exit 1
fi

echo "Required binary files found successfully."

# Clone repository if it does not exist
if [ ! -d "$REPO_DIR/.git" ]; then
    echo "Git repository does not exist. Cloning..."
    git clone "$REPO_URL" "$REPO_DIR" || exit 1
fi

# Go to repository
cd "$REPO_DIR" || exit 1

# Update remote repository URL
git remote set-url origin "$REPO_URL"

# Switch to the main branch
git checkout "$BRANCH" || exit 1

# Get latest changes from GitHub
git pull --rebase origin "$BRANCH" || exit 1

# Copy binaries into the repository
for file in "${BINARIES[@]}"
do
    echo "Copying $file ..."
    cp -f "$SOURCE_DIR/$file" "$REPO_DIR/$file" || exit 1
done

echo "Files copied successfully at: $(date '+%d-%m-%Y %H:%M:%S')"

# Add binaries to staging area
git add "${BINARIES[@]}" || exit 1

# Check whether there are any changes
if git diff --cached --quiet; then
    echo ""
    echo "No binary changes to upload."
    exit 0
fi

# Ask for commit name (maximum 2 attempts)
for attempt in 1 2
do
    echo ""
    read -r -p "Enter commit name: " COMMIT_NAME

    if [ -n "$COMMIT_NAME" ]; then
        break
    fi

    echo "ERROR: Commit name cannot be empty."
done

if [ -z "$COMMIT_NAME" ]; then
    echo "Maximum 2 attempts reached. Exiting."
    exit 1
fi

# Commit binaries
git commit -m "$COMMIT_NAME" > /dev/null || exit 1

# Push committed binaries to GitHub
git push origin "$BRANCH" || exit 1

# Display upload information
echo ""
echo "Binaries uploaded successfully to GitHub."
echo "Commit time: $(git log -1 --format="%ci")"
echo "Commit ID: $(git log -1 --format="%H")"
echo "Commit Name: $(git log -1 --format="%s")"
