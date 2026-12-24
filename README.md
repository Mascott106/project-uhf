# MAG TV

A small static page for playing video over HLS. The page is a player: it loads a stream, starts it (with autoplay enabled), and can turn on captions, use AirPlay, Chromecast, and Picture-in-Picture. Auto quality stays near the player size, so a small window does not pull 1080p. If the browser starts the stream muted, the page asks for a tap to turn sound on. AirPlay, Chromecast, and Picture-in-Picture wait until that tap. This branch themes it for Super MAGFest 2027.

The list starts with the MagTV live test stream. After that are Apple's Bipbop stream, which carries CEA-608 and WebVTT, Big Buck Bunny without captions, Tears of Steel with WebVTT and TTML, and a broken stream that opens the error dialog. You pick one at a time. Shaka Player UI 5.4.0 is vendored in `static/vendor/shaka/`.

## Config

Everything is intended to be configured in one place, so all stream and page settings live in `hugo.toml`, under `[params.player]`: a list of streams (each with an id, a label, a playlist URL, `streamType` of `live` or `on-demand`, and `enabled`), the app id for casting, autoplay, `channelFont`, `statsForNerds`, `defaultBandwidthEstimate`, and `[params.player.captions]`. Mux Data uses `streamType` so live and VOD views stay separate. Set a stream's `enabled` to `false` to leave it off the page. The first enabled stream plays on load. The broken stream is there so a failed load can be checked. `channelFont` is the channel name on the static while you tune. That file lives in `static/fonts`, named without the extension. Leave it blank to use the page font. `statsForNerds` adds Statistics to the player overflow menu. Set it to `false` to hide that. `defaultBandwidthEstimate` is the startup bandwidth guess in bits per second. The current value is `5000000`, which is 5 Mbps.

`[params.player.captions]` chooses which caption tracks the player lists. `cea608` and `cea708` are the embedded closed captions. `external` covers WebVTT, TTML, and other subtitle files. The current defaults hide the embedded tracks and keep the external ones. The browser tab title is the Hugo `title` above that. The page itself shows the MAG TV logo and the event name. Change those there. The layout and player script only read them.

`testing` under `[params]` shows a construction banner and signs beside the logo. Set it to `false` to hide them.

`countdownStart` and `countdownEnd` under `[params]` drive the days-until line under the player. Those times match the countdown on super.magfest.org, currently noon on January 7, 2027 through 3 PM on January 10.

The Mux Data key is `MUX_ENV_KEY` in `.env`. Copy `.env.example` to `.env` and fill it in. That file stays off git. Leave the value blank to skip monitoring. The page still sends the key to the browser, which is how Mux Data uses it.

The art library lives in `art/` and stays off git. When a file is used on the page, copy it into the project, for example under `static/`, so that copy can be committed.

`hugo server` serves it locally. On the test box, `./update.sh` pulls `magTV` and rebuilds `public/`.

## Credit

The channel change font comes from https://www.dafont.com/vcr-osd-mono.font.
