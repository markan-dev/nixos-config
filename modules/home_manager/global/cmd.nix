{config, ...}: let
  cfg = config.custom.global;
in {
  custom.global.cmd = let
    terminal = "kitty";
    editor = "nvim";
  in
    with cfg.scripts; {
      inherit terminal;
      appLauncher = "${utils} toggle wofi";
      audioController = "${terminal} wiremix -m 100 --enforce-max-volume -v output";
      audioPlayer = "${terminal} mpv";
      bluetoothCli = "${terminal} bluetui";
      calculator = "${terminal} qalc";
      closeAllNotifications = "dunstctl close-all";
      collectGarbage = "${system_utils} collect_garbage";
      colorPicker = "${home_utils} pick_color";
      createProject = "${home_utils} create_project";
      createZip = "${home_utils} create_zip";
      decreaseBrightness = "${brightness_utils} change -5";
      decreaseVolume = "${audio_utils} change -5";
      diskUsageAnalyzer = "${terminal} dua i /";
      documentViewer = "zathura";
      editor = "${terminal} ${editor}";
      fileExplorer = "${terminal} yazi";
      gitCli = "${terminal} lazygit -p";
      graphicEditor = "gimp";
      imageViewer = "feh -d -.";
      increaseBrightness = "${brightness_utils} change 5";
      increaseVolume = "${audio_utils} change 5";
      killActive = "${home_utils} kill_active";
      lockScreen = "${home_utils} lock_screen";
      matrixCli = "element-desktop";
      networkManager = "${terminal} impala";
      nextTrack = "${player_utils} next";
      openWith = "${home_utils} open_with";
      playPauseTrack = "${player_utils} play_pause";
      previousTrack = "${player_utils} previous";
      rawEditor = editor;
      rebuild = "${system_utils} rebuild";
      reload = "${system_utils} reload";
      reveal = "${yazi_utils} reveal";
      screenshotMenu = "${home_utils} screenshot_menu";
      stopTrack = "${player_utils} stop";
      systemInfo = "${terminal} --hold fastfetch";
      systemMonitor = "${terminal} btm -e";
      takeScreenshot = "${home_utils} screenshot";
      toggleMicMute = "${audio_utils} toggle_mic_mute";
      toggleMute = "${audio_utils} toggle_mute";
      upgrade = "${system_utils} upgrade";
      videoPlayer = "mpv";
      webBrowser = "zen";
    };
}
