# Changelog

All notable changes to Linksy for Android. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), versions follow [SemVer](https://semver.org/).

## [Unreleased]

> [!IMPORTANT]
> **The phone's notifications on the computer are now only in the Play Protect APK** (`linksy-X.Y.Z-sms.apk`). Google Play Protect blocks installing apps that can read notifications in some countries, so the normal APK no longer can. If you use them, Linksy offers to switch the first time it opens after this update: one tap, and your devices and settings stay. See [Which APK?](https://github.com/LinkSy-mg/linksy-mobile#which-apk)

### Added

- **Switching to the Play Protect APK from inside Linksy.** From the message after the update, or Settings › With your computers › Show this phone's notifications. It downloads the APK, checks it and installs it over the normal one, then helps you allow notification access again.

- **Sync Clipboard, the phone's side.** With Sync Clipboard turned on for this phone in Linksy on the computer (Linux 0.20.0 or later: the phone's page, then Settings), text you copy there lands on the phone without a message each time. Text you copy on the phone goes to the computer when you open Linksy, and from Copy to Computer. Android lets no app read the clipboard in the background, so it cannot go at the moment you copy. What a password manager copies as a secret is never sent by itself. The computer's page on the phone says whether the switch is on.
- **A Send clipboard tile for Quick Settings.** One tap sends the text you just copied to the computers that have Sync Clipboard on, from any app, without opening Linksy. Add it from the Quick Settings editor.
- **Linksy over Bluetooth.** With no Wi-Fi in common, the phone can reach a computer it is paired with in Android's Bluetooth settings: notifications, the clipboard and the other light things, and files, slowly. Turn on Bluetooth without Wi-Fi in Settings › Connection. Screens, the camera and the microphone still need Wi-Fi or the cable, and those take over by themselves as soon as they're there. The computer needs Linux 0.21.0 or later.

### Changed

- **The normal APK has no notification listener and no SMS code**, so it declares none of what Play Protect's documentation says it blocks. Everything of the kind is in the `-sms` APK, now called the Play Protect APK. The file name stays, so its updates keep working.
- **Notifications arrive at once.** The link between the phone and a computer that gets its notifications now stays open while both are on the same network. It was closed after a minute of quiet, and the next notification had to find the computer again first. It comes back by itself after a drop or a change of network, and each notification is confirmed by the computer or sent again. Linksy's core is the one of Linux 0.21.0.
- Send what you copy (Settings › Connection) sends only what was copied since it last sent, also after Linksy was closed, and leaves out what an app copied as a secret.

### Security

- The check that refuses to build a release without the release key works again. It stopped matching when the second APK was added in 0.3.13.

### Fixed

- **Android 7 no longer stops after pairing.** On Android 7 and 7.1, Linksy closed right after pairing with a computer, and again each time it was opened (mobile#41). It also closed when a file was offered while the app wasn't in front. And Ring my phone now vibrates there.
- **Notifications reach a computer that was away a moment ago.** A computer that didn't answer once got none of the phone's notifications for the next minute, and the one it missed was gone. Now what didn't go waits, and is sent as soon as the computer is back: the last 20, for up to two minutes, in order. A computer that isn't there is tried again every 30 seconds while something waits for it, not once for each notification. One you dismissed on the phone meanwhile isn't sent.
- **Viewing a computer's screen on phones whose video decoder gives up at once** (a POCO X4 Pro 5G): Linksy now tries the phone's other decoders, down to Android's own, instead of ending (mobile#26). The Logs page says which one is used.
- **A memory card shows in the phone's files on the computer.** With Settings › Files on All files, a card or USB drive in the phone is a folder next to the phone's own, under the name Android gives it (Android 11 or later, desktop#93).
- On Android 10, a computer you forgot no longer stays in the share sheet.
- **A deck theme removed on the computer leaves the look it was made from.** A layout that had it on the phone turned into Stock instead.
- **"Connecting over the USB cable…" no longer comes back every few seconds** when no computer answers on the cable: on a charger after the phone had been on a computer, or with Linksy stopped on that computer (mobile#42). The message also hid what pairing said, so scanning a code seemed to do nothing. Linksy now leaves the port alone while only a charger is on it, tries a silent computer again after 10, 30, then 60 seconds without a word, and no longer offers to pair with a computer that isn't there.

## [0.3.13] - 2026-12-01

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- **A second build, "sms", for texting from a computer.** Your computer can show the phone's text conversations (the whole history, not just new notifications), and you can answer from the computer. It is a separate APK, `linksy-X.Y.Z-sms.apk`, the same app and package: it installs over the normal one and keeps your pairings, and installing the normal APK over it goes back. It is separate because Android blocks apps with SMS permissions in places (Play Protect's fraud protection in some countries, and "restricted settings"). Plain SMS only; MMS and RCS chats are not included. Needs Linksy for Linux 0.19.1 (mobile#37, thanks @yurividal). A text the computer wants to send waits for your yes on the phone (or tick "Don't ask again" for that computer), and from away it all needs Allow Everything From Away.
  **To turn it on:**
  1. Install the `-sms` APK over Linksy (if Play Protect refuses it, use the normal build).
  2. In Linksy, Settings › **Texts on computers** › turn it on. Android may show no permission dialog.
  3. Then open Android Settings › Apps › Linksy › the ⋮ menu (top right) › **Allow restricted settings** (Android 13 or later; the entry can appear only after the first refusal).
  4. Still in the app's settings, Permissions › allow **SMS** and **Contacts** (for names).
  5. Back in Linksy, turn **Texts on computers** on again. The computer's Inbox now lists your texts.

### Changed

- Linksy's core is the one of Linux 0.19.1: pairing is answered only while Add a device is open, and texts follow the away rule.

## [0.3.12] - 2026-11-25

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- **Gauges on the deck** (needs Linksy for Linux 0.18): the computer's CPU, memory, swap, disk, battery, temperature, download, upload and uptime, under The computer now in Add.
- **Three new deck looks:** Fluoro, a glowing tube display; Pads, rubber pads lit from behind with a real fader and knobs; and Crystal, a light pocket computer screen. The accent picks the glow, the light or the tint of the glass.
- **Custom deck themes** made on the computer show in the deck's themes, and one being made there shows on the deck as it goes.
- Your own commands show the icon picked for them on the computer.
- The computer keeps a copy of the deck laid out on the phone, as far as it takes one. Shortcuts, the touchpad, free sizes and the phone's own themes stay on the phone.
- **Quick actions on Home** (mobile#24): the button on a computer's card is now More, with Send files, Clipboard, Ping, Find it, Snap, Remote, Deck, Terminal, play, previous, next and mute, without opening the computer first.

### Fixed

- A new deck is always Dot Matrix; one the computer made itself came in Stock.
- Leaving the deck from its Remote page ends Remote Input and gives the status bar back, as from any other page.
- A deck with more than 12 rows or columns is no longer squeezed into 12 when the app restarts.
- Viewing a computer's screen no longer crashes the app when the phone's video decoder stops (mobile#26, thanks @bearyjd).
- After editing the deck, it stays on the page you were on, and the dots match it (Discussion #79).

### Security

- A link in a Linksy announcement opens only over https, and Android's own web clients in the app refuse plain http. A release can no longer be built without the release key (thanks @bearyjd).

## [0.3.11] - 2026-11-19

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- **Middle click** on the Remote's touchpad: tap with three fingers, or use the new Middle button between Left and Right click. The deck has a Middle click tile too.
- **Scroll strip:** slide one finger along the right edge of the touchpad to scroll, handy with one hand. A faint bar shows where it is; you can turn it off in Settings.
- **Swipe typing and suggestions** on the Remote's keyboard. You can turn them off in Settings to send each key exactly as you press it.
- **Write:** type a whole message on the phone with your keyboard's words and corrections, then send it where the computer's cursor is.
- **Choose the deck's grid:** the deck editor's Theme sheet has a Grid setting. More columns give smaller tiles and room for more of them.

## [0.3.10] - 2026-11-18

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Responsive

- Linksy now fits a phone held sideways, a tablet and an unfolded phone, both ways up.
- Onboarding sideways: the welcome sits beside the language list and Continue, and Set up sits beside its choices. Before, Continue was off the screen.
- A computer's or phone's page puts its picture in a pane on the left, with the page beside it, instead of the header filling the first screen.
- The Remote's touchpad, Next and Back keep the full height on the left, with the buttons in a column on the right.
- Home, Settings, Logs, Transfers and What's new stay a phone's width and centred on a wide screen. Photos get more columns, not bigger ones.
- Sheets stay centred on a wide screen, and sideways they show everything they hold. Send files lost its second choice before.

### Fixed

- On the deck's Remote page, sliding a finger on the touchpad moves the pointer and no longer turns the page.

## [0.3.9] - 2026-11-17

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- The deck has its own **Remote** page: the touchpad button goes there and back instead of opening the separate Remote page. It's made the first time for your screen, upright and sideways: a big touchpad, left and right click, the keyboard, Esc, Tab and the arrows, all in the deck's theme. Its tiles can be moved, resized or added to any page like the others (Touchpad, Left click, Right click, Keyboard in Add).

## [0.3.8] - 2026-11-17

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Fixed

- No more yellow mark in the corner of deck tiles that ask before they run (Restart, turning off and the like). They still ask.

## [0.3.7] - 2026-11-17

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- Deck: tiles the phone runs itself, under **From this phone** in Add: **Shortcut** (keys pressed together on the computer, like Ctrl+Shift+T), **Type text**, **Open link**, **Send clipboard**, **Ping** and **Find it**. Shortcuts and text go through Remote Input, which the computer allows once.
- Deck: each tile can show its icon and name, only one of them, smaller or bigger.
- Deck: the player has 10 s back and forward when the player can seek and there's room, and picks up the whole tile.

### Changed

- The deck takes the whole screen upright too, with no status bar, navigation bar or header; a swipe down from the top brings them back. Full screen can be turned off in the deck's Theme.
- Deck tiles are square and as many as fit the screen, so tablets and unfolded phones get more of them instead of huge tiles, and the deck fills the screen edge to edge with the same room around the tiles as between them.
- A new deck fills the screen both ways up: what the computer offers, then the phone's own tiles, the bigger tiles taking what's left.
- The deck's clock is as big as its tile, with the date in full when it fits.
- In the editor, a tile dropped on others swaps with them, so a full deck can still be rearranged; one added to a full page goes on a new page.
- The files on the transfer lane run faster the faster the transfer goes.

### Fixed

- A deck label with a word too wide for its tile is a little smaller instead of broken in two ("Mute micr / ophone").

## [0.3.6] - 2026-11-13

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- **Start when the phone starts** (Settings › Connection): after a restart, Linksy comes back in the background with its quiet notification, and your computers see the phone without you opening the app. On once a computer is paired. Not after Force stop: Android keeps a force-stopped app closed until you open it.
- The phone's volume buttons step the computer's volume on the Deck too, as they do on its page. A held button no longer floods the computer.
- A touchpad button on the Deck opens Remote Input in one tap.
- Touchpad: double-tap and slide to drag (select text, move windows). The button stays down when you lift your finger, so you can keep going; a tap lets go.
- The Deck's player: pick which of the computer's players it controls (tap its title), one row high, long titles that slide by, and words and buttons that grow with the tile. Buttons the player can't use are gone instead of grey.
- Deck › Theme: Full screen, without the status and navigation bars, and Album art as it is, not redrawn in the theme's dots or pixels.
- Terminal: Enter, F1 to F12, Delete, % and + on the key bar, for htop, btm and the like. Ctrl and Alt now work with the arrows and other keys too.
- Remote Input: a key row under the touchpad with Ctrl, Alt, Shift and Super (tap for the next key or typed letter, hold to press alone), Esc, Tab, the arrows, Home, End, PgUp, PgDn, Delete, Insert, PrtSc and F1 to F12.
- Remote Input: a Browser tab beside Slides, with Back, Forward, Reload, Home, tabs, page up and down, and Address to type in the address bar.
- Slides: First, Last, Black screen, White screen and From here.
- Settings › With your computers › Touchpad speed.
- Switch between Remote Input, the Deck and the Terminal from their headers, without going back. What each had open stays open.
- Logs: what Linksy takes of the phone's memory, under This phone, and a line a minute after it leaves the screen, then every half hour, for idle memory reports.

### Changed

- Your computer can set this phone's volumes, ringer, Do Not Disturb and flashlight from away too, and browse its Gallery, without Allow Everything From Away.

### Fixed

- A file transfer cut off by a lost connection (a network change, a link that moved, a device gone for a moment) carries on once the devices are connected again, for up to 2 minutes, instead of failing: the sender offers again what may not have arrived, the receiving phone takes it without asking, and nothing that already arrived is sent or saved twice. It fails only if the other device stays unreachable.
- A network change that takes nothing away (DNS, routes, an address added, mobile data's details, and every network once more at startup) no longer makes Linksy check every connection and drop the ones that don't answer within 2 seconds. The log now says what changed, including the default network moving between Wi-Fi and mobile data.
- Wi-Fi Direct between two phones: the host phone makes its group on its own Wi-Fi channel, not anywhere on 5 GHz, so a phone whose Wi-Fi chip works on one channel at a time can join. The joining phone logs its own Wi-Fi channel and what Android says while it joins.
- On another phone's page, See all on Photos opens again.
- See all for apps: a picked app gets a thin blue outline instead of a thick one, long notes stop at two lines, and the send bar no longer covers the list.
- Terminal: the arrow keys work in full-screen programs (htop, vim) that switch to application cursor keys.
- The Deck's player no longer loses or cuts off its buttons at some sizes.
- The Deck turned the other way round in landscape keeps clear of the camera cut-out and the bars.
- Tiles for actions the computer doesn't let this phone use are no longer shown greyed out on the Deck; they're left out.
- The computer's volume on its page reads 100 % on one line.
- Going from Remote Input to the Deck, Media or Terminal and back no longer starts a new session each time, so the computer stops announcing it again and again. The session stays open a minute after you leave the page, and ends at once when Linksy goes to the background or the network changes.
- A Remote Input session reads "Touchpad and keyboard" in History and on the device card, not "Its screen".
- This phone's notifications, battery and calls reach a paired computer even when no link is up, on the same Wi-Fi or from away. They used to stop once the link went quiet.
- A deck left open stays ready: its tiles no longer go dim after a quiet minute, and a tap connects by itself. They dim only when the computer doesn't answer, and a tap on a dim tile tries it again.

## [0.3.5] - 2026-11-06

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- A page for another phone or tablet, with no computer between them: send what you copied, a note or a link, and find it; then your latest photos and your apps right there to tap, files and folders, and what went between them. See all has photos by day and album, and every app.
- Apps between phones. Each is marked against the other phone: not there, older there (an update), already there, newer, or from another developer. Android asks before installing; a package that isn't what the other phone said is refused. An app's data and logins don't move.
- Before a send: how it will go and about how long, room on the other phone, and whether it will ask first. A direct link comes up while you choose.
- Transfers say which way they go, and why not direct when a direct link failed.
- History with a phone reads as a conversation, newest first: photos, apps, files, links and what you copied, each shown as itself, with Open on an app that came and Copy on text that came.
- A computer's Ask the Phone: a sheet when Linksy is open, a notification when it isn't, for the Inbox or the Gallery.

- **Snap to Computer**: from a computer's page or a Quick Settings tile, the camera opens and the picture goes to that computer, as a file and on its clipboard. It stays in Pictures/Linksy here too.
- **Copy to Computer** in Android's menu over selected text, and Settings › Connection › Send what you copy (off by default) for what you copied when you come back to Linksy.
- **Why can't I see my computer?** in Settings › Connection, and on a computer that isn't connected: Wi-Fi, a VPN, battery saving, Data Saver and whether anything is heard on the network, each with what to do.
- **Connect by USB Cable** on a computer's page while this phone is plugged into it.
- The terminal's key bar has Home, End, PgUp, PgDn and Ctrl-C.
- A computer's screen shows at the phone's fastest refresh rate.

- **Your computer can set this phone's volumes, ringer, Do Not Disturb and flashlight**, and sees them change. Do Not Disturb needs the access in Settings › Connection.
- **Your computer's notifications here**, in Settings › Connection, off by default, in their own channel.
- **Snap from a computer**: it can open this phone's camera, or ask with a notification when Linksy isn't on screen.
- **The sound of what plays here**, with this phone's screen on a computer, on Android 10 and up.
- This phone's screen at 60 fps where its encoder can.
- Wi-Fi Direct on the channel the computer's Wi-Fi is on.

- **The deck, sideways, takes the whole screen**: no bars or header, square tiles across the width. Swipe from the top for them.
- **Hold a tile to edit the deck**, or an empty spot, as on a home screen. The tile comes up picked, ready to move or resize. Edit sits right under Back when sideways.
- **Deck editor on the phone**: edit right on the deck with the pencil. Drag a tile, pull any corner or side to any size, and the others make room. Turn the phone for the landscape deck, with its own editor. Tap an empty cell to add, with undo, pages, layouts, themes and Try It. New decks start on Dot Matrix. Saved on this phone until the computer can take it.

### Changed

- A computer's page: its picture or the grid, gray while it isn't around, the bar past it in the page's own color, a slim player that opens up, its controls as tiles, what this phone can be as chips, and History as the conversation.
- Files on their way: a bar along the bottom of a device's page, with the way they go, instead of the circle. Tap it to open it up, to the speed, each file and Cancel.
- The home screen before your first device: an arrow leads from the steps to Add a device, instead of a second set of buttons for the same thing.

### Fixed

- A file that arrived after leaving Linksy with Back stayed in Linksy's private folder, out of reach of other apps. Back now leaves Linksy running, like Home, and anything left there moves to your Save location when Linksy opens.
- Linksy could crash when a small file finished arriving just as it opened.

## [0.3.4] - 2026-11-05

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on.

### Added

- First-run setup offers Messages on your computers (the computer's Inbox) and Photos on your computers (its Gallery), with an Allow button each.
- A one-time card on the home screen, for people updating: "Your messages and photos on your computers", with a Turn On button for whichever is off.
- Settings > Files > Save location: tap it to choose where received files go. Use Downloads › Linksy brings it back.

### Changed

- Show this phone's notifications is on by default: nothing is sent until Android's Notification access is allowed. If you turned it off, it stays off.
- On Android 13 and later, the steps for Android's greyed-out switch now come first, starting with tapping that switch: App info only shows ⋮ › Allow restricted settings after Android has refused once. They close by themselves once it's allowed.
- If Android won't ask for your photos again, the message has a button to App info.

### Fixed

- A one-cell deck label like "Bluetooth" could break mid-word in Stock, Signal, Glass and Midnight.

## [0.3.3] - 2026-11-03

> [!IMPORTANT]
> **If Play Protect stops the install,** pause **Scan apps with Play Protect** while installing (Play Store › your picture › Play Protect › the gear at the top right), then turn it back on. Linksy now asks for your photos too, for Photos on your computers.

### Added

- Deck: this phone as buttons for a computer (its page › Control › Deck, with Linksy for computers' next release). Play, skip, volume, mute, lock, Wi-Fi, power profiles and the computer's own commands, laid out in the computer's deck editor: pages of tiles, the music playing there with its cover, a clock, a volume slider, a layout for each way the phone is held. Five looks from the computer (Standard, Dot Matrix, E-Ink, Terminal, Pixel) and three of the phone's own (Signal, Glass, Midnight): hold the deck's name to pick one. Restart, turn off, Wi-Fi and airplane mode ask first. The deck shows straight away, even while the computer is away; the screen stays on and dims after a minute untouched.
- Photos on your computers (Settings › Files): a computer's Gallery looks through this phone's photos and videos page by page, and saves the ones picked there. Asks Android for the photos the first time.
- Messages on your computer: the conversation's earlier messages, mail subjects, your own answers on your side, and Reply still working for a day after the notification is gone. Turning notifications on the computers off forgets the messages kept for it.
- Reduce motion (Settings › This app): screens fade instead of sliding, and buttons dim instead of shrinking. Linksy also follows the phone's own "Remove animations".

### Changed

- Update sheet: the release notes show in full; the sheet scrolls down to Update Now instead of the notes scrolling in their own small box.
- Every tap shows: buttons dip even on a quick tap in a list, keys and media buttons light up while pressed, and a switch row toggles from anywhere on it.
- Phone as mouse: Touchpad and Slides slide from one to the other, as does the pill above them; the camera's tabs and choices slide the same way.
- Clipboard and Ping show "Sent" for a moment, Find it rings at once, Pair and Stop show they're working, and the last few Material buttons now press like the rest.
- Things that come and go (notices, share banners, players, the number pad, the Recommended card) make room and close up instead of jumping.
- What arrives is felt too: a ping knocks twice, copied text and links give a light tick, as do files when they come in and when they're all there, both ways. The snack bar shows what came.
- A ping or a link from a computer while Linksy isn't on screen now shows a notification ("From your computers") instead of waiting in the timeline.
- Find my phone: a soft wave leaves the bell while it rings.

### Fixed

- A one-to-one chat answered on the phone showed on the computer under your own name ("You", "Vous"); it keeps the other person's.
- A computer copying files to or from the phone no longer waits for each request in turn, and paths outside the shared folder are refused.
- The transfer bubble's check vanished at once when files finished; it now stays while the bubble goes.

## [0.3.2] - 2026-11-02

> [!IMPORTANT]
> **Play Protect may block this version.** Linksy can now show your phone's notifications on your computers, so Google Play Protect may stop the install ("App blocked to protect your device") when it doesn't come from the Play Store. To install it:
> 1. Open the Play Store, tap your picture, then **Play Protect**, then the gear at the top right.
> 2. Turn off **Scan apps with Play Protect**.
> 3. Install Linksy (or tap **Update Now** in the app), then turn scanning back on.
>
> **To show notifications on your computer:** turn on Settings › With your computers › Show this phone's notifications. On Android 13 and later, Android greys out Linksy's switch in Notification access when it was installed from the web: open **App info** for Linksy, tap **⋮** at the top right, then **Allow restricted settings**, and turn Linksy on again. Linksy walks you through it.

### Added
- **This phone's notifications on your computers**: Settings › With your computers › Show this phone's notifications. Each one shows on your paired computers (Linksy 0.11 there), with Reply for messages (WhatsApp, Signal, Telegram, the SMS app, without any SMS permission) and the app's own buttons. Dismissing it on the computer dismisses it on the phone, and the other way. Linksy's own notifications and ongoing ones (music, navigation, downloads) stay on the phone, and nothing is kept on either side. It needs Android's Notification access: on Android 13 and later, Android greys out that switch for apps installed from the web, and Linksy shows how to allow it (App info › ⋮ › Allow restricted settings). Android 15 may still hide the text of some notifications from Linksy, such as one-time codes.
- **Messages on your computer**: a chat's notification also tells the computer which chat it's in, who wrote the newest message, when, whether it's a group, and the person's or group's picture, so the computer can show your conversations on its Messages page (needs the computer's Linksy that has it). Turning notifications on or off tells your connected computers at once, without reconnecting.
- **Keep Linksy alive**: Settings › Connection › Keep Linksy alive lists what to change on your phone's brand (Xiaomi, Samsung, OPPO, realme, OnePlus, vivo, Huawei, Honor and others) so it doesn't close Linksy in the background.
- **Logs**: each read and write on the USB cable, for the first moments of a connection, then a summary every few seconds.

### Changed
- **Update sheet**: says what to do when Play Protect blocks the install, step by step.
- **What's New** is back for this version: notifications on your computer, and Keep Linksy alive.

### Fixed
- **USB cable**: when the cable's link closes because the computer said nothing for 5 seconds, Linksy lets the cable go and opens it again, instead of staying on "connecting" until it's unplugged. Only Linksy reads the cable, and closing it no longer leaves a read waiting on it.
- **Smaller download**: the app no longer carries two libraries it never used (about 1.4 MB on 64-bit phones).

## [0.3.1] - 2026-11-02

### Changed
- **Update check**: Linksy now looks for a new version each time you open it, at most once an hour, instead of once a day when it starts. Linksy keeps running in the background, so a new version could go unnoticed for days. It still never downloads anything by itself: "Linksy X Is Available" shows at the top of the home page, and closing it hides that version.

## [0.3.0] - 2026-11-02

A new look across the app: calmer, with the same blue and the same island.

### Added
- **All files**: "Let computers browse files" can share all of the phone's storage instead of one folder. Choosing All files opens Android's own "All files access" page for Linksy; a folder you choose stays the default ([#17](https://github.com/LinkSy-mg/linksy-mobile/issues/17)).
- **Device settings**: each device has its own settings page behind the gear on its page: its picture, photo backup, its clipboard, what it may do from away, and Forget.
- **Settings search**: type what you're looking for and Linksy opens the right page with that setting lit up.

### Changed
- **Settings**: a short main page with a Recommended next step and four pages: Files, Connection, With your computers and This app. Check for Updates and Logs stay on the main page, permissions are in This app, and the relay server is set in a sheet from the bottom.
- **Device pages**: Send files and the quick actions (Clipboard, Ping, Find it) share one card. Remote, the computer's screen and the Terminal are under Control; the webcam, microphone and second display are under "This phone as", as status only. Back and the gear stay at the top while you scroll. Watching a computer's screen asks Control or Watch in a sheet.
- **Home**: calmer, with quieter headings and status, soft send and pair buttons, and a centred welcome when nothing is paired yet.
- **Updates**: the update sheet shows what changed and the APK it installs, with a full-width Update Now that fills as it downloads.
- **Launch**: the Linksy mark flies from the splash screen into the logo at the top.

## [0.2.13] - 2026-11-01

### Fixed
- **Screen sharing on phones whose video encoder refuses the screen's size**: a Samsung Galaxy A70 on Android 11 refused its own portrait screen and sharing failed at once. Linksy now uses the largest size of the same shape the encoder takes, or Android's own encoder when it refuses anyway. The webcam does the same, and the Logs page says which encoder and size it uses ([releases#6](https://github.com/LinkSy-mg/linksy-releases/issues/6)).

## [0.2.12] - 2026-11-01

### Changed
- **USB cable**: the phone's end of the cable now runs on linksy-core's own bridge, which speaks the cable's new version (Linksy 0.11 on the computer): it reads the cable the way Android expects, answers the computer's checks and lets go cleanly when the cable goes quiet. Computers with an older Linksy keep working as before.
- Names of other devices are tidied by linksy-core: no invisible or direction-changing characters, at most 48 characters.

### Added
- **Controlled over the cable**: when a computer with Linksy 0.11 takes control of this phone's screen over the USB cable, the screen sharing notification says "Controlled from" that computer, and Stop ends it.
- **Choose Screen**: watching or controlling a computer's screen, a button in the corner asks the computer to pick another monitor ([desktop#15](https://github.com/LinkSy-mg/linksy-desktop/issues/15)). Someone picks it on the computer.
- **USB cable**: the phone says it's connecting while it reaches the computer through the cable, then opens that computer's page.
- **Logs**: what the video encoder and the camera do (which encoder, the first frame, or none after 3 seconds), and each step of the USB cable, so a shared log says why a webcam or screen share shows no picture, or why the cable didn't connect.

### Fixed
- **USB cable on a phone that's already paired**: the phone tries the computer a few times before offering to pair over the cable, instead of offering pairing after one failed try.
- **Webcam with the phone locked**: the phone keeps its processor and Wi-Fi awake while it shares its camera, microphone or screen, so the picture doesn't freeze when it locks.

### Security
- **Device keys stay on this phone**: Android backups and phone-to-phone transfers leave Linksy's data out, so the phone's identity can't be copied to another phone. After moving to a new phone, pair your computers again ([#18](https://github.com/LinkSy-mg/linksy-mobile/issues/18), [#19](https://github.com/LinkSy-mg/linksy-mobile/pull/19), thanks [@bearyjd](https://github.com/bearyjd)).

## [0.2.11] - 2026-10-27

### Added
- **Safer pairing codes**: pairing now commits to its code before revealing it, so the six digits are even harder to fake (linksy-core, protocol §4.3 and §4.4). When the other device has an older Linksy, a small line under the code suggests updating it; pairing works as before.

### Fixed
- **Switching networks**: when the phone moves between Wi-Fi and mobile data, or gets a new address, Linksy checks its links at once, closes the ones that no longer answer, and reconnects, instead of waiting up to 30 seconds. Away from home connects alongside Wi-Fi when the computer isn't seen on the network.
- **Logs**: lines from an earlier day show their date.

## [0.2.10] - 2026-10-25

### Changed
- **Scroll direction everywhere**: the reverse scroll setting now also applies to two-finger scrolling on a computer's screen (extended screen and control screen), not only the touchpad ([#14](https://github.com/LinkSy-mg/linksy-mobile/issues/14)).

### Fixed
- **Extended and control screens react faster**: after a tap, the computer's screen on the phone updated noticeably later than while swiping, because the last frame waited for the next one. It now shows as soon as the stream pauses ([desktop#42](https://github.com/LinkSy-mg/linksy-desktop/issues/42)).
- **Computers stay nearby**: the phone looks again a few seconds after paired devices change their private name (every 15 minutes) and right after one goes, so a computer no longer stays "not nearby" while it's right there ([desktop#50](https://github.com/LinkSy-mg/linksy-desktop/issues/50)).

## [0.2.9] - 2026-10-25

### Added
- **Wi-Fi Direct between phones**: big files (256 MB or more) between two phones go straight from one to the other over a Wi-Fi Direct group, without the router. One phone makes the group, the other joins it, with no prompt. Both need Linksy 0.2.9 and Android 10 or later; if the link doesn't come up within 45 seconds, files go over the network as before.
- **Wi-Fi Direct switch**: Settings › Connection › Wi-Fi Direct for big files, on by default. Off, files always go through your Wi-Fi. Turning it on asks to let Linksy find nearby devices.
- **Logs**: Settings › Logs shows this phone (model, Android, Wi-Fi band and speed, Wi-Fi Direct support, permissions) and what happened lately (connections, transfers with their speed, each Wi-Fi Direct step with its timing), each with a Copy button for a bug report. Logs stay on the phone; nothing is sent anywhere.
- What's New for this version.

### Fixed
- Wi-Fi Direct: a group left over from an earlier link no longer counts for a new one.

## [0.2.8] - 2026-10-25

### Added
- **Wi-Fi Direct for big transfers**: files of 256 MB or more go over a Wi-Fi network of the phone's own that the computer joins (as AirDrop and Quick Share do), straight between the two, instead of through the router. The first time, Android asks to let Linksy find nearby devices; without it, or if the link doesn't come up within 45 seconds, files go over the network as before. Needs Linksy 0.9.9 on a Linux computer whose Wi-Fi card does Wi-Fi Direct.
- **Which way files go**: a small pill in the middle of the moving files in Transfers says how they go: Wi-Fi Direct, Same Wi-Fi, Away from home or USB cable. While a Wi-Fi Direct link comes up, the card says so and the pill shows each step (finding the computer, connecting, linking up).
- What's New for this version.

## [0.2.7] - 2026-10-24

### Added
- **Transfers in the background**: while files are on their way, a notification shows how many and how far along, with a progress bar. Linksy keeps running, and the phone keeps the CPU and Wi-Fi on, until they're done, so a transfer doesn't drop when you switch apps or the screen turns off.

### Changed
- **Home's island**: one pill at the bottom of home, with Transfers on the left, Send files in the middle and Add a device on the right (before your first device, Add a device takes the middle). Tapping a part grows the pill in place into a card instead of opening a sheet: Transfers shows what's moving with its speed and the next files, or your last transfers, with See more when there's more; Send files lists your devices; Add a device offers the QR code or an address. Tap outside or go back to shrink it. While files move, the Transfers part widens with its ring and percentage; on a device's page, the transfers circle only shows while files move.
- Lighter shadow under the bottom buttons.
- **Recent transfers open**: tap a received file to open it; tap a group ("18 items") to list its files, and tap one to open it.

### Fixed
- **Big files send**: picked files are sent straight from where they are instead of being copied first. A long video (several GB) no longer fails to start, and many files at once start right away instead of after a long wait. Needs nothing new on the receiving side. Each file is read without disturbing anything else reading it (the same file sent to two devices at once), and only while it's still the file you picked.

## [0.2.6] - 2026-10-24

### Added
- **Your computer's volume**: a slider and a mute button under the computer's player, on its page. While that page is open, the phone's volume buttons turn the computer up or down. Needs Linksy 0.9.8 on the computer (not the Flatpak yet).
- **Transfers, always a tap away**: the button at the bottom left of home and of each device's page stays there and opens Transfers any time. While files move, they flow from one device to the other at their real speed, and from 15 MB/s a line says what that speed means (a 1 GB movie every few seconds). Each file has an icon for its type and a ring for its progress; what came and went lately is listed under Recent.

### Fixed
- On the presenter remote, the number pad steps aside while the keyboard is up instead of squeezing the screen; Numbers brings it back.

## [0.2.5] - 2026-10-24

### Added
- **Your computer's music in notifications**: what a computer plays shows as a media notification, with play/pause, previous/next, 10 seconds back and forward, and a seek bar, as KDE Connect does. Settings › Music in notifications turns it off.
- **Seek bar and 10 s skips** on a computer's player on its page, when the player can seek.
- **Numbers on the presenter remote**: Numbers shows 0-9, Backspace and Enter under the slide buttons; type a slide's number, then Enter, to jump to it. Remembered. The Keyboard button works there too.
- **Reverse scrolling**: Settings › Reverse scrolling turns two-finger scrolling on the touchpad the other way.

### Fixed
- Typing a capital on the remote keyboard no longer leaves Shift held on KDE (stuck caps, shifted clicks).
- Find my phone rings on phones that don't let other apps read their alarm sound (Xiaomi): it falls back to the ringtone, then to Linksy's own sound.

## [0.2.4] - 2026-10-24

### Added
- **Private on every network** (`docs/protocol.md` §4.16, core `6282520`): on a café's or an office's Wi-Fi, strangers no longer see this phone's id, name or system. Paired devices recognise it by a tag that changes every 15 minutes. While Add Device, the scanner or Pair by address is open, a computer that isn't paired can still find it. Computers that don't speak this yet keep finding it as before.
- **Update Now**: when a newer Linksy for Android is out, a card on home says so. Update Now downloads the APK for this phone, checks it against the release's `SHA256SUMS`, and hands it to Android's installer, which asks to confirm. Settings › Check for Updates asks right away. The first time, Android asks to allow Linksy to install apps.
- **What's New**: the first time a new version opens, a page shows what it brings, with a link to every change. It's also in Settings.

## [0.2.3] - 2026-10-23

### Added
- **Your own relay**: Settings › Connection › Relay server takes the address of a relay you host (`linksy-server`), like `https://relay.example.com`; empty means Linksy's own. Set the same one on your computers.
- **Your devices in Android's share sheet**: each paired device shows up right in the share sheet of any app, with its picture or initials, the last one used first, like contacts in a messaging app. Picking one sends straight to it, even when Linksy wasn't open. Plain "Linksy" is still there to choose inside the app.
- **Send photos and videos from the gallery**: Send files now offers Photos and videos (Android's photo picker, many at once, no storage permission) or Files. Everything picked goes as one transfer, shown as "12 photos", so the computer asks once.
- **Transfers bubble**: while files are sent or received, a small circle at the bottom left shows how many, ringed by their progress, on home and on each device's page. Tap it for the speed and each file (done, how far, waiting), with Cancel. It shows a check when everything is done.

### Fixed
- **Less memory in the background**: pictures are let go when Linksy is out of sight, and the image cache is capped. Measurements are in `docs/memory.md`.
- The APK no longer carries two unused libraries left by older builds (1.4 MB smaller).
- **Webcam upright when the phone stands**: in Landscape the picture follows how the phone is held. Standing upright, an upright crop fills the frame instead of a sideways picture; turning the phone mid-call keeps it upright.

## [0.2.2] - 2026-10-22

### Added
- **Pair over the USB cable**: when a computer that isn't paired yet is on the cable, Linksy offers to pair with it there. Both screens show a code to compare.
- "Connected to … by USB cable" when the cable connects.

### Fixed
- **USB cable on phones that never show the "open with Linksy" prompt** (realme, ColorOS…): with Linksy open, the cable is found within a second or two, and Linksy asks for permission to use it.
- A cable plugged in while Linksy was starting is no longer missed.
- Text that names something on the computer uses the computer's own words, in every language ("Add Device", Preferences › Terminal, "Allow Everything From Away", "Import Photos From Phones").

## [0.2.1] - 2026-10-22

### Added
- **10 languages**: English, Français, Malagasy, Español, Português, Deutsch, Italiano, Русский, 中文 and 日本語, for the whole app and its notifications. Pick one on a scrolling wheel; it changes as you scroll. Settings › Language changes it later.
- **First-run setup**: after the language, one page with what Linksy may do (notifications, camera, away from home, keep running in the background, let computers locate the phone, a shared folder, the photo folder), each explained. Everything can be turned on or off later in Settings.
- **Appearance**: System, Light or Dark, in Settings.
- **Terminal**: prompt icons from Nerd Fonts show properly (starship, powerline, oh-my-posh…), in JetBrains Mono. Pinch with two fingers to make the text smaller or bigger, for wide output like fastfetch; the size is kept.

### Removed
- The push token row in Settings (news from Linksy still arrives as notifications).

### Fixed
- After a wrong terminal code, the field is ready to type again.
- The share sheet says how each computer is reached ("Same Wi-Fi"), like home.

## [0.2.0] - 2026-10-22

### Added
- **Terminal works**: with Linksy 0.7 on your computer (not its Flatpak), open a shell on it from the phone. Turn on Allow Terminal for this phone and set a terminal code on the computer, then tap Terminal on its page here. Wrong codes say how many tries are left; up to 8 terminals at once; leave and come back to reattach.

### Changed
- On a computer's page, how it's connected is a small line under its kind, without the pill.
- After a wrong terminal code, the field is ready to type again straight away.
- Up to date with Linksy 0.7.0 on the computer.

### Fixed
- Closing a terminal could stop at "Ended" without ending the shell on the computer.

## [0.1.20] - 2026-10-22

### Changed
- **Closing a terminal is obvious**: a Close button at the top and a × on each tab. It asks first, and offers to keep it running instead. Closing ends the shell on the computer and the connection behind it, so nothing is left hanging; a detached terminal is reopened (with the code) to end it.
- **Typing `exit`** (or anything that ends the shell) closes its tab here too, and says so.
- If the connection drops, a terminal shows as detached (still running on the computer) instead of ended.

## [0.1.19] - 2026-10-22

### Added
- **Terminal, ready for Linksy 0.7 on the computer**: a shell on your computer from the phone. It asks for the terminal code set on the computer every time (never kept), says plainly why it can't open (wrong code and tries left, locked, not allowed), shows colours, follows the window title, has a key bar (Esc, Ctrl, Alt, Tab, arrows, `| ~ / -`), several tabs, and detaches when you leave: the shell keeps running on the computer and you reattach later. It appears on computers that offer it, so not before their Linksy 0.7.

### Changed
- Up to date with Linksy 0.6.4 on the computer.

## [0.1.18] - 2026-10-22

### Fixed
- In a computer's activity, the time and the dot on the timeline now line up with each entry's icon.

## [0.1.17] - 2026-10-21

### Changed
- **Clearer computer pages**, in the spirit of the new desktop design:
  - How it's connected sits above the name ("Same Wi-Fi", "Away from home", "USB cable"), with its battery and kind on one line below.
  - **This phone as**: one card shows the webcam, microphone and second display, what's in use (with Controls or Stop) and what's ready.
  - Photo backup, "Get its clipboard" and "Allow everything from away" share one card instead of three.
  - **Activity** has filters (All, Files, Clipboard, Links); files and what's running keep their card, small things (pings, links, copied text) are plain lines.
- **Home**: each computer's battery is a ring around its picture, and the list says how it's connected ("Same Wi-Fi · 82%").

## [0.1.16] - 2026-10-21

### Added
- **Black top bar or notifications on the computer while sharing the screen?** On some phones (realme, for one) Android's screen share protection hides them from every app. While it's on, Linksy now says so under the sharing banner, with a button to Developer options, where "Disable screen share protections" brings them back.

## [0.1.15] - 2026-10-21

### Added
- **Up to date with Linksy 0.6 on the computer** (new core).
- **Away from home**: reach your computers over the internet when you're not on the same Wi-Fi, encrypted end to end through Linksy's relay. A switch in Settings; per computer, "Allow everything from away" (screen, webcam, microphone and files from away too); "Connected away from home" and "Reachable from away until …" on its page.
- **Phone as microphone**: a computer can use this phone as its microphone once you allow it. Keeps going with the screen off; Stop from the banner or the notification.
- **1080p webcam** where the camera does it (Webcam › Stream › Resolution, or from the computer), and lower webcam latency.
- **Picture of this phone** (Settings): your computers show it for this phone. Computers' own pictures now show here too, unless you chose one.
- **Files and images on the clipboard**: a file a computer puts on this phone's clipboard is ready to paste; share one file (up to 10 MB) and choose "Put it on the computer's clipboard".
- **Get its clipboard**: text copied on a computer arrives here automatically while connected, where the computer allows it.
- **Let computers locate this phone** (Settings, off by default): a computer can ask where the phone is, once; nothing is kept.
- **USB cable**: plug the phone into a computer running Linksy to connect over the cable, no Wi-Fi needed ("Connected by USB").
- News and update notices from Linksy on the home screen.

### Changed
- A second display now takes this phone's shape, and the screen stays on while it shows (or while you watch a computer's screen).

## [0.1.14] - 2026-10-21

### Fixed
- **Back to the webcam controls** after leaving them: the computer's page now shows the running webcam (and screen sharing) with its banner, and the live "Your camera" entry in its timeline opens the controls too.
- **Updates install over any earlier Linksy APK.** `linksy.apk` and `linksy-arm64.apk` used to carry different version numbers, so a phone that once had the arm64 one refused later `linksy.apk` updates as a "downgrade". All APKs of a release now share one version number, higher than any before.

### Added
- The installed version at the bottom of Settings.

## [0.1.13] - 2026-10-21

### Fixed
- **Webcam picture stretched and sideways** on real phones since 0.1.11: Android hands the camera's picture over already turned upright for a phone held upright (and mirrored for the front camera), and Linksy turned it once more. It now takes that into account: the picture keeps its true shape, upright in Landscape (phone sideways) and Portrait (phone upright), and the front camera isn't mirrored to the computer.

## [0.1.12] - 2026-10-21

### Added
- **60 fps webcam** on phones whose camera does it (Webcam › Stream › Frame rate), with more bitrate to match.

### Fixed
- **Stretched webcam picture** on phones whose camera doesn't deliver exactly 1280×720 (often the front camera): each camera now uses a size it really offers, fitted into the stream without stretching.
- If Android restarts Linksy's screen while the webcam or screen sharing runs, the app finds the running share again (banner, controls, Stop).

## [0.1.11] - 2026-10-21

### Added
- **Webcam controls**, like a camera app's, with a live preview of what the computer sees:
  - Zoom with lens chips (0.6× / 1× / 2× / 5×… as the phone allows), a fine slider and pinch; every back camera the phone exposes, and front/back.
  - Tap to focus (and meter) on a spot, double-tap for auto, hold to lock exposure and focus; manual focus.
  - Torch, brightness (exposure compensation), exposure and white-balance locks, white-balance presets, stabilization.
  - **Landscape or portrait**: the picture stays upright either way round; portrait gets bars at the sides.
  - Stream quality (2, 4 or 8 Mbps), live.
  - Opens by itself when a computer starts the webcam, and from the banner or notification. The computer can drive the same controls once Linksy on the desktop supports it.

## [0.1.10] - 2026-10-21

### Added
- **Device pictures**: give each of your devices a picture (⋯ › Add a picture). It shows as its avatar, and as a large banner on its page that fades into a soft shadow under the name. Without a picture, the banner is a dark blue grid fading into the same shadow.

### Changed
- A device's page no longer shows the round avatar in its header.

## [0.1.9] - 2026-10-21

### Added
- **See your computer's screen** on the phone, from its page: just watch, or control it with touch (tap to click, drag, two fingers to scroll).
- **Switch between the front and back camera** while the phone is a webcam, from the banner or the notification.
- **Accept or decline incoming files from the notification** when Linksy isn't on screen.

### Changed
- Received files go to **Downloads › Linksy**, where every app finds them (Android 10 and later).

## [0.1.8] - 2026-10-21

### Added
- **Push notifications**: news and updates from Linksy arrive as notifications (Firebase Cloud Messaging; no analytics). Settings › News from Linksy copies this phone's push token for a test message.

### Changed
- **New app ID: `app.linksy.mg`.** Android sees this as a new app, so it doesn't update an earlier Linksy: install it, pair your computers again, then uninstall the old one. Received files now live in `Android/data/app.linksy.mg/files/Received`.

## [0.1.7] - 2026-10-20

### Added
- **Remote**: use the phone as your computer's touchpad and keyboard, or as a presentation remote (big Next/Back buttons, and the volume keys change slides).
- **Media controls**: what plays on your computer shows on its page, with play/pause and skip.
- **Lock when you walk away**: when your computer asks for it, the phone keeps telling it you're near, even with the screen off, so it locks when you leave.
- **Pause music during calls**: your computers pause while a call rings or goes on, and resume after. No phone permission needed.
- **Back up photos**: new photos from the folder you choose go to a computer's Pictures folder, per computer.
- **Browse the phone from your computer**: share one folder you choose; it shows up in the computer's Files app.
- Keep Linksy running in the background (optional), so files, backups and calls keep working with the app closed.

### Fixed
- **Screen sharing shows the whole screen again**, status bar, notifications and quick settings included. Android 14 and later offered to share "a single app" first, which left everything else black.

### Not included
- Texting from the computer and showing the phone's notifications or music there: Android blocks apps installed from outside the Play Store from asking for those permissions.

## [0.1.6] - 2026-10-20

### Added
- **Open on PC**: share a link from any app to Linksy and it opens in your computer's browser. Shared text goes to its clipboard, and shared files are sent.
- Links your computer sends open on the phone with a tap.
- **Find my phone**: your computer can make the phone ring loudly, even on silent, until you tap "Found it" (or for 30 seconds).
- **Find my computer**: a button on each computer's page makes it ring.
- Your computer shows the phone's battery level and warns you when it runs low.

### Fixed
- **Second display stays black** on some phones (realme and others): the phone now decodes whole frames, whatever way the computer slices them.

## [0.1.5] - 2026-10-19

### Fixed
- **Installs again.** Android blocked installing 0.1.3 and 0.1.4 with no way to continue: phones block apps from outside the Play Store that ask to control the phone through Accessibility. Linksy no longer asks for that.
- Linksy no longer asks for access to your photos, videos, music or storage. Sending uses Android's own file picker, and received files open without any extra permission.
- The phone could appear twice to your computer after Android restarted the app's screen.

### Changed
- **Smaller and lighter**: about a third smaller to download (9.6 MB on most phones), with no Google services or background reporting inside. QR codes are read on the phone itself.

### Removed
- Controlling the phone from your computer. Your computer now hears that this phone can't do it.

## [0.1.4] - 2026-10-19

### Fixed
- The permissions guide now shows on first launch as intended (in 0.1.3 it only opened from Settings → Permissions).

## [0.1.3] - 2026-10-19

### Added
- **Control your phone from your computer**: when your computer asks to control this phone, you can let it tap, swipe and type while it shows your screen. Turn on “Linksy remote control” once in Android's Accessibility settings; Linksy takes you there.
- **Use your phone as a second display**: when your computer asks, the phone shows one of its screens full screen in landscape. Touch to click and drag, scroll with two fingers, go back to stop.
- **Permissions, explained up front**: on first launch (and any time in Settings → Permissions), Linksy shows what it needs and why, and brings up Android's own prompt for each. If you said no before, it opens Linksy's app settings so you can still turn it on.

### Changed
- **A flat look**: solid colors, no gradients or shadows.
- Your computer now hears “this phone can't do that yet” instead of “declined” when it asks for something the phone doesn't support.

### Fixed
- **No more black bars** around your shared screen: the video keeps your screen's exact shape, and follows when you turn the phone.

## [0.1.2] - 2026-10-19

### Added
- **Share your screen**: “View Screen” in Linksy on your computer now works. Your phone asks first, then Android asks you to confirm (choose “Entire screen” to show everything). Your screen keeps showing on the computer while you use other apps.
- **Use your phone as a webcam**: “Use as Webcam” on your computer turns this phone's back camera into a camera every app on the computer can use. Hold the phone sideways for a wide picture.
- While sharing, a banner in Linksy and a notification show what's shared and with whom, with a **Stop** button. Stopping on either the phone or the computer ends it for both.
- Each share appears in the device's timeline.

### Known limits
- Controlling your phone from the computer and using it as a second display aren't available yet; those requests are declined.
- The webcam always uses the back camera for now.

## [0.1.1] - 2026-10-19

Linksy for Android **now works with your real devices**: it runs the same engine as Linksy on your computer, so they find each other on your Wi-Fi and share directly.

### Added
- **Pair for real**: scan the QR code from “Add Device” in Linksy on your computer, or open it with your phone's camera app, and the phone pairs straight away. Pairing by address with the 6-digit code works too.
- **Share both ways**: send files, your clipboard and pings to your computer, and receive them from it. Received files are saved in Linksy's folder on the phone (Android/data/app.linksy/files/Received) and open from the timeline.
- Files sent automatically from your devices (“Accept from my devices”) now show up in the timeline too.
- This phone is named after your phone the first time you open Linksy; change it in Settings.

### Fixed
- A forgotten device no longer stays in the list until something else happens.

### Known limits
- Keep Linksy open while sharing: transfers in the background come in a later release.
- Screen sharing and the phone-as-webcam requests from your computer are declined for now.

## [0.1.0] - 2026-10-19

First preview of Linksy for Android. **This preview runs on simulated devices**: it shows the app's design and flows, but it can't reach Linksy on your computer yet. Connecting to real devices comes in a following release.

### Added
- **Your devices** at a glance: which ones are nearby, connected or away, what you last shared with each, and a one-tap send button.
- **Device pages**: send files, send your clipboard or ping, and see everything shared with that device as a timeline, by day.
- **Pairing**: scan the QR code Linksy shows on your computer, pair by address, or confirm a 6-digit code on both screens.
- **Incoming files**: see who's sending what before you accept, follow progress, speed and time left, and open received files from the timeline.
- **Settings**: name this phone, accept files from your devices without asking, and stay connected for faster sharing.
- Light and dark themes, in Linksy's own colors.
