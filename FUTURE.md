# Future plans

A few of the earlier ideas from here are now implemented in the page.

- You can pick from more than one stream, and only one plays at a time.
- The MagTV live test stream is in the list, along with the public caption test streams.
- WebVTT works, as MagTV and Tears of Steel use it.
- `[params.player.captions]` can show or hide CEA-608, CEA-708, and external subtitle tracks. The current defaults keep the external tracks.
- Changing channels plays a short burst of static with the channel name on it. `channelFont` is that face.
- If a stream fails to load, the page shows an error dialog.
- Chromecast has been tried, and playback works there.
- AirPlay was validated by Rob on 11/2. If autoplay starts muted, a tap for sound turns audio on and restarts playback. AirPlay, Chromecast, and Picture-in-Picture stay blocked until that tap.
- Picture-in-Picture is on the control bar. Desktop Chrome can be checked here. iPhone Safari and Android Chrome still need a device check.
- Auto quality stays near the player size. `defaultBandwidthEstimate` in `hugo.toml` is the startup guess, currently 5 Mbps.
- A days countdown under the player uses the same start time as super.magfest.org.
- Mux Data is wired in. The environment key is `MUX_ENV_KEY` in `.env`, which stays off git. Leave it blank to skip monitoring. Switching channels starts a new view. A view in the Mux dashboard still needs a look.

Casting currently opens Shaka's public receiver, so their logo shows on the TV until the video starts. The page cannot swap that image. A custom Chromecast receiver is planned so that screen can be ours. That means registering a Cast receiver and hosting a copy of the receiver app, then setting `castReceiverAppId` to it. The public receiver stays until that exists.

After that, try captions over AirPlay and Chromecast. Those devices draw the captions themselves.
