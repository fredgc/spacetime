---
title: Recent Changes (v{{ VERSION }})
---

This page highlights important updates in the **Spacetime Drawing Tool**. You
can reopen this page anytime from the **Help (?)** menu or the **Help & Docs**
sidebar.

## Version 6.4

-   **Google Drive Integration Updated:** Version 6.4 uses a new Google Drive
    integration.

-   **Upgrading from Version 6.3 or Earlier:**

    -   Your existing drawings are still safe in Google Drive, but they will
        not appear in **File -> Open -> Google Drive** until you open each file
        once from Google Drive (**Open with -> Spacetime Drawing Tool**).

    -   If you get authorization errors or see two **Spacetime Drawing Tool**
        apps in Google Drive, go to Google Drive **Settings -> Manage apps**,
        disconnect the old app (green triangle with purple text), and keep the
        new one (purple background with green text).

    -   See [Troubleshooting Authorization](files.html#troubleshooting) in
        [File Management](files.html) for step-by-step instructions.

-   **New Users:** Open **Menu -> File -> Open -> Google Drive**, sign in with
    your Google account, and leave both permission checkboxes checked (file
    access and Google Drive **Open with**). See [Google Drive Setup and Old
    Files](files.html#google-drive-setup) for details.

## Version 6 Highlights

-   **Limited Per-File Drive Permission:** Version 6 uses Google Drive's
    `drive.file` permission for improved privacy. It can only access files
    created by this version or files you explicitly open with Spacetime from
    Google Drive.

-   **Version 5 Legacy File Format:** Version 6 uses an updated JSON file
    format, and automatically converts drawings saved in Version 5 or earlier.
    If a converted drawing looks too small or off-center, open the right-hand
    menu, select **View**, and click **Fit Scene**. See [Loading Version 5 and
    Earlier Files](files.html#version-5-files).

-   Interactive step-by-step physics tutorials under **Menu -> Tutorials**.

-   Multi-language support (English, British English, German, Spanish, French,
    Japanese, Lithuanian, Portuguese, and Chinese).

-   Improved undo/redo history, unsaved-change warnings, and JSON syntax error
    recovery.
