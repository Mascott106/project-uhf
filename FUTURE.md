# Future plans

A few of the earlier ideas from here are now implemented in the page.

- You can pick from more than one stream, and only one plays at a time.
- WebVTT works, as Tears of Steel uses it.
- `[params.player.captions]` can show or hide CEA-608, CEA-708, and external subtitle tracks. The current defaults keep the external tracks.
- Changing channels plays a short burst of static with the channel name on it. `channelFont` is that face.
- If a stream fails to load, the page shows an error dialog.
- Chromecast has been tried, and playback works there.
- AirPlay was validated by Rob on 11/2. If autoplay starts muted, a tap for sound turns audio on and restarts playback. AirPlay, Chromecast, and Picture-in-Picture stay blocked until that tap.
- Picture-in-Picture is on the control bar. Desktop Chrome can be checked here. iPhone Safari and Android Chrome still need a device check.
- Auto quality stays near the player size.
- Mux Data is wired in. The environment key is `MUX_ENV_KEY` in `.env`, which stays off git. Leave it blank to skip monitoring. Switching channels starts a new view. A view in the Mux dashboard still needs a look.

Casting currently opens Shaka's public receiver, so their logo shows on the TV until the video starts. The page cannot swap that image. A custom Chromecast receiver is planned so that screen can be ours. That means registering a Cast receiver and hosting a copy of the receiver app, then setting `castReceiverAppId` to it. The public receiver stays until that exists.

Next up is a stream we actually host. One short video, packaged as HLS, in a public S3 folder. The page already plays whatever playlist you give it, so this is just another row in the list.

Captions on that file should be CEA-608 or CEA-708 inside the video, named on the playlist, or alternately, WebVTT.

After that, try it in a browser and over AirPlay. AirPlay and Chromecast draw the captions on the device.
