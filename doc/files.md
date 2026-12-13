---
title: File Management
---

The left-hand drawer (accessible via the Menu icon) provides file and
clipboard options:

## 1. File Options

-   **New**: Clears the current scene to start drawing on a blank canvas.

-   **Open**: Prompts you to load a drawing from:

    -   **Recent**: Reopen recently used drawings, upload a local file
        (**Upload from file**), or paste from the clipboard (**Load from
        Clipboard**).

    -   **Local Data**: Pick files saved in the device's local app storage.

    -   **Google Drive**: Access synced drawings from your Google Drive files.

-   **Save**: Saves the current drawing to local storage, the clipboard, or
    Google Drive.

-   **Save As**: Saves the current drawing to a new location (Local Data,
    Google Drive, or local file download).

## 2. Clipboard Integration

-   **Copy to Clipboard**: Copies the scene serialized as a raw JSON string or
    as a shareable URL containing the encoded JSON data.

-   **Paste from Clipboard**: Parses a copied JSON string or shareable URL from
    your clipboard and loads the drawing.

## 3. Sharing Diagrams & Classroom Links {#sharing-links}

Teachers and students can share spacetime diagrams directly in syllabi, course
pages (LMS), or emails without requiring recipients to install anything:

-   **Self-Contained Shareable URLs (Recommended for Classrooms)**: After
    building a diagram, choose **Menu -> File -> Save -> Copy URL** (or **Save
    As** -> **Copy URL**). This copies a direct link of the form
    `https://spacetime.gchouse.org/#/scene?json=...` with the entire diagram
    embedded in the URL. Anyone who clicks the link opens the diagram
    immediately without signing in or needing Google Drive permissions.

-   **Sharing via Google Drive**: Save a `.spacetime` drawing to Google Drive
    and share it with students (e.g., *Anyone with the link can view*).
    Students should open the shared file in [Google
    Drive](https://drive.google.com) and select **Open with -> Spacetime
    Drawing Tool** to grant the app permission to read that file.

-   **Built-In Tutorials**: For guided self-paced lessons (simultaneity, time
    dilation, length contraction, and the twin paradox), direct students to
    **Menu -> Tutorials** inside the app.

## 4. Upload / Download

-   **Upload**: Import a JSON file from your computer's filesystem via **File
    -> Open -> Recent -> Upload from file**.

-   **Download**: Export the active scene as a downloadable JSON file via
    **File -> Save As -> Recent**.

## 5. Google Drive Setup and Old Files {#google-drive-setup}

To protect your privacy, Version 6 uses Google Drive's limited per-file
permission (`drive.file`). Spacetime can only access files created by this
version or files you explicitly open with Spacetime from Google Drive.

### Connecting Inside Spacetime

-   Open the **Menu** (top-left icon), expand **File**, and select **Open** or
    **Save As**.

-   Switch to the **Google Drive** tab.

-   Sign in with your Google account and approve access when prompted. Leave
    both permission checkboxes checked so Spacetime can access your drawings
    and register **Open with** in Google Drive.

### Installing / Connecting in Google Drive (Web)

To open Spacetime files directly from Google Drive using **Open with**:

-   Open [Google Drive](https://drive.google.com) in your browser.

-   Click the **Settings** gear icon (top right), choose **Settings**, and
    select **Manage apps**.

-   Confirm **Spacetime Drawing Tool** is listed, or click **Connect more
    apps** and install **Spacetime Drawing Tool** from the Google Workspace
    Marketplace.

-   Optionally check **Use by default** so double-clicking a Spacetime file in
    Google Drive opens it directly in the app.

### Troubleshooting Authorization (Pre-6.4 Users) {#troubleshooting}

If you have trouble authorizing Google Drive and previously used an older
version of Spacetime (before version 6.4), you may need to uninstall the app
from Google Drive and then re-install it:

-   In [Google Drive](https://drive.google.com), go to **Settings -> Manage
    apps**.

-   Find **Spacetime Drawing Tool**, click **Options**, and choose **Disconnect
    from Drive**.

-   Click **Connect more apps** and re-install **Spacetime Drawing Tool**, then
    sign in again inside the app.

-   In Google Drive, if you see two apps named **Spacetime Drawing Tool**, use
    the one whose icon has a purple background with green text. The one with a
    green triangle and purple text is old and broken.

### Loading Old Files (Version 6.3 and Earlier)

Because Version 6 uses per-file Drive permission and Version 6.4 switched to a
new Google Drive integration, files saved in Version 6.3 or earlier will not
appear in **File -> Open -> Google Drive** until you grant Version 6.4 access
to them.

You can load old files in any of these ways:

-   **Open directly from Google Drive ("Open with")**: Locate your old file in
    [Google Drive](https://drive.google.com), right-click it, and choose **Open
    with -> Spacetime Drawing Tool** (the purple-background icon). Once opened
    this way, the file is authorized for Version 6.4 and will appear in **File
    -> Open -> Google Drive** and your recent files list.

-   **Upload a local file**: Download the old file from Google Drive (or locate
    it on your device), then go to **Menu -> File -> Open**, stay on the
    **Recent** tab, and click **Upload from file**. You can then save a new
    copy to Google Drive via **File -> Save As -> Google Drive**.

-   **Paste from Clipboard**: Copy the drawing JSON text (for example, from
    [Version 5](https://spacetime.gchouse.org/version5/index.html)), then go to
    **Menu -> File -> Open** and click **Load from Clipboard**.

### Loading Old Files (Version 5 and Earlier) {#version-5-files}

Version 6 is backward-compatible with drawings saved in Version 5 and earlier,
which used a legacy JSON file format. When you load an older file, it is
automatically converted to the Version 6 format. If the objects appear too
small or are not positioned well on screen, open the right-hand menu, select
**View**, and click **Fit Scene**.
