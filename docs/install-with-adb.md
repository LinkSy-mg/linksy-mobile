# Installing Linksy with adb

For when Google Play Protect refuses to install the **Play Protect APK** (`linksy-X.Y.Z-sms.apk`)
from your phone's browser or file manager. Installing it from a computer over a USB cable
normally avoids that block. It takes about five minutes, and you don't need root.

> [!TIP]
> Don't need notifications or texts on your computer? Use the **normal APK** and skip all this.
> See [Which APK?](../README.md#which-apk)

## 1. Get adb on your computer

| System | Command |
|---|---|
| Debian, Ubuntu, Mint | `sudo apt install adb` |
| Fedora | `sudo dnf install android-tools` |
| Arch, CachyOS, Manjaro | `sudo pacman -S android-tools` |
| openSUSE | `sudo zypper install android-tools` |
| Anything else | [Google's Platform Tools](https://developer.android.com/tools/releases/platform-tools) |

## 2. Turn on USB debugging on the phone

1. Open **Settings › About phone** and tap **Build number** seven times. On Samsung it's under
   **About phone › Software information**.
2. Go back to Settings and open **Developer options** (on some phones it's under **System**).
3. Turn on **USB debugging**.

## 3. Connect the phone

Plug it in with a USB cable that carries data, then run:

```sh
adb devices
```

The phone asks whether to allow USB debugging from this computer: accept. Run the command again.
Your phone should be listed as `device`. If it says `unauthorized`, unlock the phone and look for
that question.

## 4. Install

Download `linksy-X.Y.Z-sms.apk` from
[linksy-releases](https://github.com/LinkSy-mg/linksy-releases/releases) to your computer, then:

```sh
adb install -r linksy-X.Y.Z-sms.apk
```

`-r` installs over the Linksy you have, keeping your paired devices and settings. Wait for
`Success`.

## 5. Allow the permissions

Choose either way. You don't need both.

### On the phone

Linksy asks for what it needs as you turn things on. Android can grey out notifications and texts
for apps from outside a store, so try the switch once first: the menu in step 2 can appear only
after Android has refused.

1. In Linksy, open **Settings › With your computers** and turn on **Show this phone's
   notifications** and, if you want it, **Texts on computers**.
2. If Android refuses, open **Settings › Apps › Linksy › ⋮ › Allow restricted settings**.
3. Turn the switches on in Linksy again.

### Or with adb, which is easier

With the phone still connected, copy and paste these. Leave out anything you don't want to allow.

Notifications on your computer:

```sh
adb shell cmd notification allow_listener app.linksy.mg/app.linksy.PhoneNotifications
```

Texts, with contact names:

```sh
adb shell pm grant app.linksy.mg android.permission.READ_SMS
adb shell pm grant app.linksy.mg android.permission.SEND_SMS
adb shell pm grant app.linksy.mg android.permission.RECEIVE_SMS
adb shell pm grant app.linksy.mg android.permission.READ_CONTACTS
```

Camera, microphone and location:

```sh
adb shell pm grant app.linksy.mg android.permission.CAMERA
adb shell pm grant app.linksy.mg android.permission.RECORD_AUDIO
adb shell pm grant app.linksy.mg android.permission.ACCESS_FINE_LOCATION
adb shell pm grant app.linksy.mg android.permission.ACCESS_COARSE_LOCATION
```

All the phone's files (Android 11 or later):

```sh
adb shell appops set app.linksy.mg MANAGE_EXTERNAL_STORAGE allow
```

Optional, only to let Linksy install its own updates:

```sh
adb shell appops set app.linksy.mg REQUEST_INSTALL_PACKAGES allow
```

No output means it worked. These only give Android's permission: open Linksy afterwards and turn on
the features you want, such as **Texts on computers**.

## 6. Turn USB debugging off again

You only need it for the installation. Turn it off in Developer options.

## If it doesn't work

| Message | What to do |
|---|---|
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | The Linksy on the phone was signed with another key, for example a build of your own. Uninstall it first. You'll have to pair again. |
| `INSTALL_FAILED_VERSION_DOWNGRADE` | The phone has a newer Linksy. Download the latest APK. |
| `INSTALL_FAILED_VERIFICATION_FAILURE`, or Play Protect still blocks it | In Developer options, turn off **Verify apps over USB** if your phone has it. Otherwise pause Play Protect: **Play Store › your picture › Play Protect › the gear › Scan apps with Play Protect**. Install Linksy, then turn it back on. |
| `no devices/emulators found` | Try another cable or USB port, and check that USB debugging is on. |

## Updating

Update Now in Linksy keeps to the APK you have. If Play Protect blocks the update too, repeat
steps 3 and 4 with the new file.
