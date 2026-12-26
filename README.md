# ▶️ TizenTube

> **This fork makes TizenTube work on Tizen 10 (2026 Samsung TVs).** Developed and tested on a TQ65S92H.
> On these TVs the original shows "A network error has occurred", or opens the stock YouTube with ads.
>
> - One app, `TizenTube-Tizen10.wgt`. It starts the proxy service itself, since Tizen 10 ignores on-boot services.
> - The proxy address is the TV's current IP, read at each launch. Nothing to configure, no fixed IP needed.
> - It runs in its own player slot, so it never opens Samsung's YouTube. You sign in once.
> - The userscript is built from this repository and loaded before YouTube's code, not fetched from a CDN.
>
> **Build:** `./build-tizen10.sh`, which writes `release/TizenTube-Tizen10.wgt`.
>
> **Install:** `apps2samsung-cli install release/TizenTube-Tizen10.wgt --tv <TV IP> --partner --samsung-cert`
> ([Apps2Samsung](https://github.com/Apps2Samsung/Apps2Samsung), TV in Developer Mode).
>
> **After an update, unplug the TV for 30 seconds.** The old service keeps running until then, even if the app is uninstalled.
>
> **Something wrong?** `http://<TV IP>:8101/__tizentube/log` shows what the proxy is doing.
>
> Based on upstream pull requests #767, #770, #775, #790, #726 and #760, and on the fixes shared in their comments.
<p align="center">
    <img width="600px" src=".github/assets/TizenTube Standalone Banner.png">
    <br>
    <sub> TizenTube logo, banner and README by <a href="https://github.com/Zyborg777">@Zyborg777</a> </sub>
</p>

**TizenTube** is a TizenBrew module that enhances your favourite streaming websites viewing experience by removing ads and adding support for Sponsorblock. **Now works as a standalone app!**

** **
🤖 **Looking for an app for Android TVs?** Check out [TizenTube Cobalt](https://github.com/reisxd/TizenTubeCobalt). It offers everything TizenTube has for Android TVs.


<p align="left">
    <a href="https://github.com/reisxd/TizenTubeCobalt/releases/latest">
        <picture>
            <img width="250px"
                src=".github/assets/TizenTube_Cobalt_dl-button.png" />
        </picture>
    </a>
</p>

## ❓ How to install

Follow the guide in the [Installation Guide](./docs/README.md).

## ✨ Features
- 📺 **Picture-in-Picture Mode**
- 🛑 **Ad Blocker**: Enjoy your favourite streaming website without interruptions from ads.
- ❗ **SponsorBlock Support**: Automatically skip sponsored segments in videos.
- ⏭️ **Video Speed Control**: Adjust playback speed to your preference.
- 🔺 **[DeArrow](https://dearrow.ajay.app/) Support**: Remove clickbait and misleading video titles.
- ➕ **More to come!** Request features via [issues](https://github.com/reisxd/TizenTube/issues/new).

## 🌐 Community and Support 
| Links |
| ------------- |
| [r/TizenTube Subreddit](https://www.reddit.com/r/TizenTube/)  |
| [Discord Server](https://discord.gg/m2P7v8Y2qR)  | 
| [Telegram](https://t.me/tizentubeofficial)  |
| [Matrix Space](https://matrix.to/#/!BLE5ubNYktI30e8K0j:matrix.6513006.xyz)  |
| [Report Issues / Request Features](https://github.com/reisxd/TizenTube/issues)  |
