# Binary Uploading Script

## 1. What the Script Does

- Automates the process of uploading binary files to GitHub.
- Checks the availability of required binary files.
- Copies the binary files into the GitHub repository.
- Uploads the binaries to the `main` branch.
- Displays the latest Git commit details.


## 2. How It Works

- Asks the user to select **Single** or **Dual** service.
- Selects the corresponding GitHub repository and binary files.
- Asks the user to enter the source directory path.
- Checks whether the source directory and required binary files exist.
- Clones the selected GitHub repository if it does not exist locally.
- Pulls the latest changes and copies the binaries into the local repository.
- Stages the binary files and checks for changes.
- Asks the user to enter a commit name.
- Commits and pushes the binaries to GitHub.
- Displays the commit date, ID, and name.

  
## 3. Steps to Use It

1. Open the Ubuntu terminal.
2. Download the binary uploading script.

   ```bash
  wget -O upload-binaries.sh https://raw.githubusercontent.com/vinoth-elm/PQ-Development-Tools/main/PQ-Upload-binary-tool/upload-binaries.sh
3. Copy the shell script into `/usr/bin`.

   ```bash
   sudo cp upload-binaries.sh /usr/bin/
4. Change the permission for the file.

   ```bash
   sudo chmod a+x upload-binaries.sh
5. Run the binary uploading script.

   ```bash
   upload-binaries.sh
6. select single or Dual service.
7. Enter the source path of binaries.
8. Enter the commit name
9. Wait until the binary files are uploaded successfully to GitHub.
10. Displays the commit time, commit ID, and commit name.
    
**Note:** Verify the commit details in both the local repository and Raghu's GitHub repository.
