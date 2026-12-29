<img width="1800" height="900" alt="Linksy for Android: your Linux computer, in your pocket. Three phone screens: your devices, a computer's page, and the deck of buttons in the Dot Matrix look." src="docs/banner.webp" />

<div align="center">

  <sub>The phone app for <a href="https://github.com/LinkSy-mg/linksy-desktop">Linksy</a>: files, clipboard, screens, webcam, microphone and a remote between your Android phone and your own computers. Directly over the local network, with no account, cloud or server.</sub>
  <br/><br/>

<p align="center">
  <a href="https://github.com/LinkSy-mg/linksy-releases#android">
    <img src="https://shieldcn.dev/github/release/LinkSy-mg/linksy-releases.svg?mode=dark&radius=999&font=geist&split=true&height=28&fontSize=13&labelColor=141821&labelTextColor=ffffff&color=1e2a4a&valueColor=ffffff&label=Android&logo=android&logoColor=22c3e6" alt="Android version"></a>
  <a href="https://github.com/LinkSy-mg/linksy-releases/releases">
    <img src="https://shieldcn.dev/github/downloads/LinkSy-mg/linksy-releases.svg?mode=dark&radius=999&font=geist&split=true&height=28&fontSize=13&labelColor=141821&labelTextColor=ffffff&color=1e2a4a&valueColor=ffffff" alt="Downloads"></a>
  <a href="https://flutter.dev">
    <img src="https://shieldcn.dev/badge/Built%20with-Flutter%20%2B%20Rust-1e2a4a.svg?mode=dark&radius=999&font=geist&split=true&height=28&fontSize=13&labelColor=141821&labelTextColor=ffffff&color=1e2a4a&valueColor=ffffff&logo=flutter&logoColor=22c3e6" alt="Built with Flutter and Rust"></a>
  <br/>
  <a href="https://github.com/LinkSy-mg/linksy-mobile/stargazers">
    <img src="https://shieldcn.dev/github/stars/LinkSy-mg/linksy-mobile.svg?mode=dark&radius=999&font=geist&split=true&height=28&fontSize=13&labelColor=141821&labelTextColor=ffffff&color=1e2a4a&valueColor=ffffff" alt="Stars"></a>
  <a href="https://github.com/LinkSy-mg/linksy-mobile/issues">
    <img src="https://shieldcn.dev/github/issues/LinkSy-mg/linksy-mobile.svg?mode=dark&radius=999&font=geist&split=true&height=28&fontSize=13&labelColor=141821&labelTextColor=ffffff&color=1e2a4a&valueColor=ffffff" alt="Issues"></a>
  <a href="https://linksy.diary.mg">
    <img src="https://shieldcn.dev/badge/Website-linksy.diary.mg-1e2a4a.svg?mode=dark&radius=999&font=geist&split=true&height=28&fontSize=13&labelColor=141821&labelTextColor=ffffff&color=1e2a4a&valueColor=ffffff" alt="Website"></a>
</p>

**[Install](#install)** &nbsp;·&nbsp; **[What it does](#what-it-does)** &nbsp;·&nbsp; **[For developers](#for-developers)** &nbsp;·&nbsp; **[The Rust bridge](#the-rust-bridge)** &nbsp;·&nbsp; **[Linux app](https://github.com/LinkSy-mg/linksy-desktop)**

</div>

> [!NOTE]
> This is the source of the Android app. To install it, get the APK from [linksy-releases](https://github.com/LinkSy-mg/linksy-releases#android). The product, the wire protocol and the feature status are in [`docs/protocol.md`](https://github.com/LinkSy-mg/linksy-desktop/blob/main/docs/protocol.md) in linksy-desktop: read it before changing anything that talks to other devices.

---

## Install

### Which APK?

There are two, and both are the full, official Linksy, except for what Google punishes.

| | **Normal APK** | **Play Protect APK** |
|---|---|---|
| File | `linksy-X.Y.Z.apk` | `linksy-X.Y.Z-sms.apk` |
| Installs | Should work on most phones | Google may block it in some countries |
| Files, clipboard, screens, webcam, remote, deck and the rest | Yes | Yes |
| Your phone's notifications on the computer, with replies | **No** | Yes |
| Message conversations in the computer's Inbox | **No** | Yes |
| Reading and sending SMS from the computer | **No** | Yes |
| Contact names on those texts | **No** | Yes |

**Not sure? Start with the normal APK.** You can switch at any time: both have the same version
and signature, so one installs over the other and keeps your paired devices and settings.

### Install it

1. On the phone, open [linksy-releases](https://github.com/LinkSy-mg/linksy-releases#android) and
   download the APK you picked.
2. Open the file, allow installing from your browser once, and install.
3. Install Linksy on your computer too, open it on both, and pair once: both screens show the same code.

To update, use Update Now in the app, or install a newer APK the same way.

> [!IMPORTANT]
> **Did Google Play Protect block the Play Protect APK?** You have two choices:
> - **Use the normal APK**, and give up the features it lacks.
> - **[Install it from a computer with adb](docs/install-with-adb.md)**, and keep everything.

### Why are there two? Because of Google.

Linksy didn't want this, and nothing is wrong with your phone or with the app. **This is Google's
doing, and only Google's.**

Google Play Protect automatically blocks apps downloaded from a browser, a messaging app or a file
manager if they can read notifications or SMS. It doesn't matter that the app is open about it,
that your data goes only to your own computers, or that **you** chose to install it on a phone
**you** paid for. Google decides, and you don't get a say.

It gets worse. This happens only in some countries, and Google's own
[documentation](https://developers.google.com/android/play-protect/warning-dev-guidance) doesn't
say which: just "select markets". So we can't tell you in advance whether your phone will refuse
the APK. Google won't tell us either.

Showing your notifications on your own computer is a basic feature. Splitting the app in two is
the price of Google treating its users as if they can't be trusted with their own phones. If it
annoys you as much as it annoys us, [tell Google](https://support.google.com/googleplay/).

---

## What it does

- **Discovery and pairing:** QR scanner, `linksy://pair` links, address or 6-digit code,
  presence, **away from home** over iroh and Linksy's relay, the **USB cable** (AOA bridge).
- **Files** both ways (Accept/Decline also in the notification, Downloads/Linksy), the share
  sheet, clipboard text and **files**, clipboard watch from computers, ping, open links.
- **Everyday:** battery, ring both ways, the computer's players, calls pause music, lock
  when away (heartbeats), photo backup, the Files sidebar on a picked folder.
- **Sessions:** screen sharing, **webcam** (full controls, 720p/1080p, 30/60 fps, controls
  from the computer), **microphone**, second display in the phone's shape, watching and
  controlling the computer's screen, touchpad/keyboard/slides.
- **And more:** device pictures both ways, locate (opt-in), service notices, push news.
- **10 languages** (English, French, Malagasy, Spanish, Portuguese, German, Italian,
  Russian, Chinese, Japanese), first-run setup, light/dark/system appearance.

Not possible in a sideloaded app (see [`docs/android-app.md`](docs/android-app.md) §3): the
phone's own media on the computer, remote control of the phone without the cable, watching its
clipboard in the background, background location.

**The phone's notifications and texts on a computer** need the Play Protect APK
([Which APK?](#which-apk)). Setup steps are in [`docs/android-app.md`](docs/android-app.md) §3.1.
Build it with `flutter build apk --flavor sms`; a plain `flutter build apk` is the normal build.

---

## For developers

### Status

The app runs on **linksy-core itself** (Rust, from linksy-desktop) through
flutter_rust_bridge, so it speaks the desktop's exact protocol. Tested against a node on
the same network: pairing by invite link and by 6-digit code, files both ways (resume
and BLAKE3 checks are the core's), clipboard and pings both ways, and screen, camera,
remote control and second-display sessions (streams checked for profile, SPS/PPS before
keyframes, size, frame rate and rotation; input checked both ways).

Up to date with desktop 0.6.0 (core `1c8ebe4`). Translations use gen-l10n:
`lib/l10n/app_*.arb`, Android's own text in `android/app/src/main/res/values-*`.

### For the desktop side

[`docs/android-app.md`](docs/android-app.md) tells linksy-desktop what the phone does, what it needs from the
desktop, and which features Android won't allow in a sideloaded app.

### Lean on purpose

What ships is only what runs. Dependencies are Flutter and `flutter_rust_bridge`, plus
ZXing core (Java, offline) for reading QR codes and Firebase Cloud Messaging for push
(wired natively in `Push.kt`, analytics off; config in `android/app/google-services.json`,
project `linksy-mg`; every install joins the `all` topic, so the console can send news). Everything else is the platform's own:
Android's document picker for sending, a read-only `ReceivedFiles` provider for opening
received files, Camera2 for the scanner and sharing, and folder paths over the
platform channel. No ML Kit, analytics or storage permissions; folders come from
Android's folder picker.

The normal APK declares: network and Wi-Fi multicast, camera, microphone (asked only when a
computer wants it), location while in use (asked only when "Let computers locate this
phone" is turned on), notifications, vibration, push (`c2dm.permission.RECEIVE`), and
foreground services for screen capture, camera and microphone (only while sharing) and
for staying connected (lock when away, opt-in background), and starting at boot
(`RECEIVE_BOOT_COMPLETED`, for "Start when the phone starts": after a restart Linksy comes
back in the background with its quiet notification, never its screen, so computers see the
phone without opening the app). No SMS, notification-listener,
accessibility or background-location permissions: SMS and the notification listener belong to the
"sms" flavor only (`android/app/src/sms`, with stand-ins in `src/normal`). Check a build with
`aapt2 dump xmltree --file AndroidManifest.xml <apk>` before releasing (the listener is a service,
so `dump permissions` doesn't list it).

The Rust library is built for size (`opt-level = "z"`, fat LTO) except the hot paths,
QUIC, TLS and BLAKE3, which stay at `opt-level = 3`.

---

## The Rust bridge

Per `docs/protocol.md` §3 the protocol is **not** reimplemented in Dart (QUIC, mutual TLS with
self-signed certificates, the TLS exporter behind the pairing code). Instead:

- `rust/` is a thin crate over `linksy_core::Node` (a git dependency pinned to a
  linksy-desktop commit). Values cross as JSON in the core's own serde shapes; errors as
  kinds (`unreachable`, `declined`…) that `lib/core/rust_node.dart` words with the
  device's name.
- `lib/src/rust/` and `rust/src/frb_generated.rs` are generated by
  `flutter_rust_bridge_codegen generate` (committed, so Dart builds without Rust).
- `lib/core/rust_node.dart` implements the app's `LinksyNode` on the bindings.
- `MainActivity.kt` holds a `WifiManager.MulticastLock` from `onStart` to `onStop`,
  gives Dart the phone's name, forwards `linksy://pair` links, and asks for screen
  capture and camera consent.
- Screen and camera sharing (`android/…/media/`): `ShareService` (foreground, types
  `mediaProjection|camera`) feeds MediaProjection or Camera2 into a hardware H.264
  encoder (Constrained Baseline, Annex-B, keyframe every 2 s, SPS/PPS before each,
  screen at its exact shape within 1920×1080 at ≤ 30 fps, restarted on rotation; camera
  1280×720 at 30 fps). Video and input cross through JNI (`rust/src/sessions.rs`, one
  task per session owning its streams), not through Dart.
- Second display: `DisplayReceiver` decodes the desktop's stream into a Flutter texture
  (`TextureRegistry.SurfaceProducer`); `DisplayScreen` sends touches back as framed
  `pointer`/`button`/`scroll` messages.

### Build

Build the native libraries before `flutter run` or a release (release.sh does it):

```sh
tool/build_rust.sh
```

It needs `rustup` (Homebrew's keg: `/opt/homebrew/opt/rustup/bin`), the targets
`aarch64-linux-android armv7-linux-androideabi x86_64-linux-android`, `cargo-ndk`,
`flutter_rust_bridge_codegen` 2.13.0, NDK 28.2 and SSH access to linksy-desktop. To move
to a newer core, change the `rev` in `rust/Cargo.toml` and rebuild.

Core logs go to logcat under the tag `linksy`.
