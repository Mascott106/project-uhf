# MAG TV

A small static page for playing video over HLS. The page is a player: it loads a stream, starts it (with autoplay enabled), and can turn on captions, use AirPlay, and Chromecast. This branch themes it for Super MAGFest 2027.

Right now the list has Apple’s public test stream with embedded captions, Big Buck Bunny without captions, and Tears of Steel with custom webVTT captions. You pick one at a time. The point of the page is to prove that the same player can later play our own files from S3. Captions for that will be CEA-608 or CEA-708 carried in the video, declared on the playlist, or whatever else we want them to be.

## Config

Everything is intended to be configured in one place, so all stream and page settings live in `hugo.toml`, under `[params.player]`: a list of streams (each with an id, a label, and a playlist URL), the app id for casting, autoplay, `captionFont`, `channelFont`, and `statsForNerds`. Both fonts are files in `static/fonts`, named without the extension. `captionFont` is the WebVTT face. `channelFont` is the channel name on the static while you tune. Leave either blank to skip that custom font. `statsForNerds` adds Statistics to the player overflow menu. Set it to `false` to hide that. The browser tab title is the Hugo `title` above that. The page itself shows the MAG TV logo and the event name. Change those there. The layout and player script only read them.

`testing` under `[params]` shows a construction banner and signs beside the logo. Set it to `false` to hide them.

The Mux Data key is `MUX_ENV_KEY` in `.env`. Copy `.env.example` to `.env` and fill it in. That file stays off git. Leave the value blank to skip monitoring. The page still sends the key to the browser, which is how Mux Data uses it.

The art library lives in `art/` and stays off git. When a file is used on the page, copy it into the project, for example under `static/`, so that copy can be committed.

`hugo server` serves it locally.

## Credit 

Custom WebVTT captioning fonts come from https://zeldauniverse.net/media/fonts/.

The channel change font comes from https://www.dafont.com/vcr-osd-mono.font.
