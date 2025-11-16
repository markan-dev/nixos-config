{config, ...}: let
  cfg = config.custom.global;
in {
  custom.global.cmd = let
    terminal = "kitty";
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
      createZip = "${yazi_utils} create_zip";
      decreaseBrightness = "${brightness_utils} change -5";
      decreaseVolume = "${audio_utils} change -5";
      defaultAppOpener = "handlr open";
      diskUsageAnalyzer = "${terminal} dua i /";
      documentViewer = "zathura";
      editor = "${terminal} nvim";
      fileExplorer = "${terminal} yazi";
      gitCli = "${terminal} lazygit -p";
      graphicEditor = "gimp";
      imageViewer = "feh -d -.";
      increaseBrightness = "${brightness_utils} change 5";
      increaseVolume = "${audio_utils} change 5";
      initDevShell = "${home_utils} init_dev_shell";
      killActive = "${home_utils} kill_active";
      lockScreen = "${home_utils} lock_screen";
      matrixCli = "element-desktop";
      networkManager = "${terminal} impala";
      nextTrack = "${player_utils} next";
      playPauseTrack = "${player_utils} play_pause";
      previousTrack = "${player_utils} previous";
      rebuild = "${system_utils} rebuild";
      reload = "${system_utils} reload";
      reveal = "${yazi_utils} reveal";
      screenshotMenu = "${home_utils} screenshot_menu";
      stopTrack = "${player_utils} stop";
      sudoEditor = "sudo ${terminal} nano";
      systemInfo = "${terminal} --hold fastfetch";
      systemMonitor = "${terminal} btm -e";
      takeScreenshot = "${home_utils} screenshot";
      toggleGameMode = "${system_utils} toggle_gamemode";
      toggleMicMute = "${audio_utils} toggle_mic_mute";
      toggleMute = "${audio_utils} toggle_mute";
      toggleNightLight = "${utils} toggle hyprsunset -t 3000";
      upgrade = "${system_utils} upgrade";
      videoPlayer = "mpv";
      webBrowser = "zen";
      workEditor = "zeditor";
    };
}
