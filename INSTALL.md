# Installing XR Store on a Rokid Station 2

XR Store lets a Rokid Station 2 run OpenXR apps and WebXR games in Rokid glasses. It's free
and open source. It doesn't root or modify the Station: everything is ordinary apps you can
uninstall.

**You need:** a Rokid Station 2 with Rokid glasses (tested with the Max 2), on Wi-Fi.

## 1. Get XR Store onto the Station

**Without a computer**

1. With the glasses on, open **Chrome** from the Station's app grid.
2. Go to **github.com/wbrooks88/RokidXRStore/releases/latest** and download **XRStore-1.0.apk**.
3. Open the downloaded file. When Android asks, allow Chrome to install apps, then tap
   **Install**.

**With a computer (adb)**

1. On the Station, turn on Developer options and **USB debugging**.
2. Connect the Station by USB, accept the debugging prompt, and run:
   `adb install XRStore-1.0.apk`

## 2. Set it up (once, about 2 minutes)

Open **XR Store** from the app grid. The **Setup** tab lists five steps. Do them in order;
each turns into a check mark when it's done:

1. **Allow XR Store to install apps.** Turn the switch on, then go back.
2. **Install the Khronos OpenXR runtime broker.** This is the official app that lets OpenXR
   apps find a runtime. Confirm the install.
3. **Build and install the OpenXR bridge.** XR Store builds it from your Station's own Rokid
   runtime in a few seconds. Confirm the install.
4. **Open the broker and tick "XR Store OpenXR bridge"** (only that one), then come back.
5. **Install Wolvic,** the XR web browser that runs WebXR games. Confirm the install.

Android asks you to confirm every install. That's normal, and XR Store can't skip it.

## 3. Use it

- **Store tab:** scroll the rows and tap a card. Web games open in Wolvic. On itch.io pages,
  press **Run game**, then the game's **Enter VR** button. **Your XR apps** at the top
  launches what you've installed.
- **Install an APK tab:** install any OpenXR app file. XR Store adapts it for the Station.
- **Controls in XR apps:** point the Station like a laser pointer. **Tap** the touchpad to
  click, **long-press** for menu, and **swipe** to re-center the pointer.
- **Wolvic's first launch** shows a license notice and a Mozilla account prompt. Tap **Agree**,
  then **Start browsing**.

## Troubleshooting

- **Taps go to the Rokid home screen instead of the app:** start the app from XR Store
  (Store tab or Your XR apps), not from the Rokid app grid.
- **"Already installed with a different signature":** an older copy of that app is installed.
  Use the button XR Store shows to uninstall it, then try again.
- **"Install blocked" by Play Protect:** Google Play Protect sometimes refuses adapted copies
  of apps it knows. Some apps can't be installed this way.
- **After a Rokid system update:** if the Setup tab says Rokid updated its runtime, tap
  **Rebuild**.
- **An app won't start:** older Quest apps built on Meta's VrApi, and apps that need hand
  tracking, 6DoF controllers or Google's Android XR system, can't run on the Station.

## Uninstalling

Uninstall **XR Store**, **XR Store OpenXR bridge**, **OpenXR Runtime Broker** and, if you
like, **Wolvic**. Nothing else on the Station was changed.

*XR Store isn't affiliated with Rokid. Source and details:
github.com/wbrooks88/RokidXRStore*
