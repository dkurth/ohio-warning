# Ohio AWS Region Warning

This is a tiny Firefox extension, vibe-coded for my personal use and amusement. The rest of this readme comes from AI...

Minimal browser extension that shows a warning banner on the AWS Management Console when the console region is **not** `us-east-1` (US East, N. Virginia).

On URLs like `https://{region}.console.aws.amazon.com/...`, if `{region}` is anything other than `us-east-1`, a fixed red banner appears: **WARNING! You may be in Ohio!** You can dismiss it with the × control. All other sites are untouched.

## Package for Firefox (permanent install)

Release Firefox only keeps **signed** add-ons after restart. For a personal extension, build an unsigned `.xpi`, have Mozilla sign it as **unlisted** (not on the public store), then install the signed file.

### 1. Build the XPI

From this folder in PowerShell:

```powershell
.\package.ps1
```

This writes `dist/ohio-aws-region-warning.xpi` (manifest and assets at the archive root, ready to upload).

### 2. Sign on Mozilla (one-time per version)

1. Create a free account at [Firefox Add-on Developer Hub](https://addons.mozilla.org/developers/).
2. **Submit a New Add-on** → upload `dist/ohio-aws-region-warning.xpi`.
3. Choose distribution **On your own** (unlisted). Complete the submission; automated review usually finishes quickly for simple extensions.
4. Download the **signed** `.xpi` from the developer hub. Keep that file (e.g. next to this repo or in your password manager’s notes)—it is your permanent installer.

Add-on ID (must stay stable): `ohio-aws-region-warning@local` (see `manifest.json`).

### 3. Install the signed XPI

1. Open `about:addons`.
2. Gear menu → **Install Add-on From File…**
3. Select the **signed** `.xpi` from Mozilla (not the unsigned `dist/` build).

The add-on remains installed across Firefox restarts. Bump `version` in `manifest.json`, run `package.ps1`, and submit a new build when you change the extension.

*NOTE*: I got it signed on 7/1/26.

- The add-on page is [here](https://addons.mozilla.org/en-US/developers/addon/332a36dbd67c4dd9b411/versions/6333284).
- The signed xpi is under the `signed-xpi` folder, or at [this link](https://addons.mozilla.org/firefox/downloads/file/4877483/332a36dbd67c4dd9b411-1.0.1.xpi).
