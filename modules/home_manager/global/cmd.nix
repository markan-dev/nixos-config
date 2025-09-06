{config, ...}: let
  cfg = config.custom.global;
in {
  custom.global.cmd = let
    terminal = "kitty";
    toggle = program: "pkill ${program} || ${program}";
  in
    with cfg.scripts; {
      inherit terminal;
      appLauncher = "${toggle "wofi"}";
      audioController = "${terminal} wiremix -m 100 --enforce-max-volume -v output";
      musicPlayer = "${terminal} rmpc";
      bluetoothCli = "${terminal} bluetui";
      calculator = "${terminal} qalc -s autocalc";
      collectGarbage = "${system_utils} collect_garbage";
      colorPicker = "${toggle "hyprpicker"} -a";
      createDevShell = "cp -rT ${cfg.flakeDir}/files/dev_shell_flake/ .";
      createZip = "${yazi_utils} create_zip";
      decreaseBrightness = "${system_utils} change_brightness -5";
      decreaseVolume = "${system_utils} change_volume -5";
      defaultAppOpener = "handlr open";
      diskUsageAnalyzer = "${terminal} dua i /";
      documentViewer = "zathura";
      editor = "zeditor -n";
      fileExplorer = "${terminal} yazi";
      gitCli = "${terminal} lazygit";
      graphicEditor = "gimp";
      imageViewer = "feh -d -.";
      increaseBrightness = "${system_utils} change_brightness 5";
      increaseVolume = "${system_utils} change_volume 5";
      killActive = "${system_utils} kill_active";
      lockScreen = "pidof hyprlock || hyprlock";
      matrixCli = "element-desktop";
      networkManager = "${terminal} impala";
      nextTrack = "${system_utils} next_track";
      playPauseTrack = "${system_utils} play_pause_track";
      previousTrack = "${system_utils} previous_track";
      rebuild = "${system_utils} rebuild";
      reload = "${system_utils} reload";
      reveal = "${yazi_utils} reveal";
      screenshotMenu = "${screenshot_utils} menu";
      stopTrack = "${system_utils} stop_track";
      sudoEditor = "sudo ${terminal} nano";
      systemInfo = "${terminal} --hold fastfetch";
      systemMonitor = "${terminal} btm -e";
      takeScreenshot = "${screenshot_utils} screenshot";
      toggleGameMode = "${system_utils} toggle_gamemode";
      toggleMicMute = "${system_utils} toggle_mic_mute";
      toggleMute = "${system_utils} toggle_mute";
      toggleNightLight = "${toggle "hyprsunset"} -t 3000";
      upgrade = "${system_utils} upgrade";
      videoPlayer = "mpv";
      webBrowser = "zen";
      workEditor = "zeditor";
    };
}
