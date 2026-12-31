# Online Browser Installer

This Bash script enables you to quickly install various web browsers using Docker containers. It provides a simple menu interface for selecting the browser you want to install.

## Features

- Installation of multiple web browsers including Chromium, Firefox, Opera, Mullvad Browser, Brave, Vivaldi, LibreWolf, and Google Chrome.
- Easy-to-use menu interface for browser selection.
- Docker-based installation ensures easy deployment and isolation.

## Preview

![Online Browser Installer](https://i.hammouch.com/online-browser.png)

## Video

[Watch the video](https://www.youtube.com/watch?v=C9IEaX9yzRE)

## Usage

### Running in Google Cloud Shell

- You can use this script directly in the [Google Cloud Shell](https://console.cloud.google.com/welcome) by pasting this command.

```bash
curl -fsSLo online-browser https://hammou.ch/online-browser && bash online-browser
```

- Select a browser from the menu. The first download can take a few minutes.
- When the browser starts, open **Web Preview**, choose **Change port**, enter **3000**, and click **Change and preview**.
- To switch browsers, run the command again, choose another browser, and confirm. Refresh the preview on port **3000**. Your previous browser's profile is saved.

### Cloning the Repository

1. Clone this repository to your local machine:

    ```bash
    git clone https://github.com/hhammouch/online-browser.git
    ```

2. Navigate to the cloned directory:

    ```bash
    cd online-browser
    ```

### Running the Script

3. Make the script executable:

    ```bash
    chmod +x online-browser.sh
    ```

4. Run the script:

    ```bash
    ./online-browser.sh
    ```

### Selecting a Browser

5. Select a browser from the menu and open `https://127.0.0.1:3001/` after it starts. New containers bind to localhost and use the LinuxServer image's self-signed certificate.

### Run two browsers at once

Give the second browser its own port pair. This example opens Brave on Cloud Shell Web Preview port `4000`, or at `https://127.0.0.1:4001/` on your local machine.

```bash
bash online-browser.sh brave --port 4000
```

In Cloud Shell, use `bash online-browser brave --port 4000` if you downloaded the script with the tutorial command. Run the same command again to open an existing browser with its saved profile. Use `--help` to see all browser names.

## License

This project is licensed under the MIT License. See the [LICENSE](https://github.com/hhammouch/online-browser/tree/main?tab=MIT-1-ov-file) file for details.
