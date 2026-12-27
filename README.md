# project uhf

A small static page for playing video over HLS. The page is a player: it loads a stream, starts it (with autoplay enabled), and can turn on captions, use AirPlay, Chromecast, and Picture-in-Picture. Auto quality stays near the player size, so a small window does not pull 1080p. If the browser starts the stream muted, the page asks for a tap to turn sound on. AirPlay, Chromecast, and Picture-in-Picture wait until that tap.

Right now the list has Apple’s public test stream with embedded captions, Big Buck Bunny without captions, Tears of Steel with custom webVTT captions, and a broken stream that opens the error dialog. You pick one at a time. Shaka Player UI 5.4.0 is vendored in `static/vendor/shaka/`. The point of the page is to prove that the same player can later play our own files from S3. Captions for that will be CEA-608 or CEA-708 carried in the video, declared on the playlist, or whatever else we want them to be.

## Config

Everything is intended to be configured in one place, so all stream and page settings live in `hugo.toml`, under `[params.player]`: a list of streams (each with an id, a label, a playlist URL, `streamType` of `live` or `on-demand`, and `enabled`), the app id for casting, autoplay, `channelFont`, `statsForNerds`, and `[params.player.captions]`. Mux Data uses `streamType` so live and VOD views stay separate. Set a stream's `enabled` to `false` to leave it off the page. The first enabled stream plays on load. The broken stream is there so a failed load can be checked. `channelFont` is the channel name on the static while you tune. That file lives in `static/fonts`, named without the extension. Leave it blank to use the page font. `statsForNerds` adds Statistics to the player overflow menu. Set it to `false` to hide that.

`[params.player.captions]` chooses which caption tracks the player lists. `cea608` and `cea708` are the embedded closed captions. `external` covers WebVTT, TTML, and other subtitle files. The current defaults hide the embedded tracks and keep the external ones. The page title is the Hugo `title` above that, and the sentence under the heading is `description`. Change those there. The layout and player script only read them.

The Mux Data key is `MUX_ENV_KEY` in `.env`. Copy `.env.example` to `.env` and fill it in. That file stays off git. Leave the value blank to skip monitoring. The page still sends the key to the browser, which is how Mux Data uses it.

`hugo server` serves it locally.

## Credit

The channel change font comes from https://www.dafont.com/vcr-osd-mono.font.
