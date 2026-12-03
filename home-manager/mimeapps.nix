{ lib, ... }:
let
  vlcTypes = [
    "video/3gp"
    "video/3gpp"
    "video/3gpp2"
    "video/avi"
    "video/divx"
    "video/dv"
    "video/fli"
    "video/flv"
    "video/mp2t"
    "video/mp4"
    "video/mp4v-es"
    "video/mpeg"
    "video/mpeg-system"
    "video/msvideo"
    "video/ogg"
    "video/quicktime"
    "video/vnd.divx"
    "video/vnd.mpegurl"
    "video/vnd.rn-realvideo"
    "video/webm"
    "video/x-anim"
    "video/x-avi"
    "video/x-flc"
    "video/x-fli"
    "video/x-flv"
    "video/x-m4v"
    "video/x-matroska"
    "video/x-mpeg"
    "video/x-mpeg-system"
    "video/x-mpeg2"
    "video/x-ms-asf"
    "video/x-ms-asf-plugin"
    "video/x-ms-asx"
    "video/x-ms-wm"
    "video/x-ms-wmv"
    "video/x-ms-wmx"
    "video/x-ms-wvx"
    "video/x-msvideo"
    "video/x-nsv"
    "video/x-ogm"
    "video/x-ogm+ogg"
    "video/x-theora"
    "video/x-theora+ogg"
    "video/vivo"
    "video/x-flic"
    "video/x-mng"
    "video/x-ms-afs"
    "video/x-ms-wvxvideo"
  ];

  firefoxTypes = [
    "application/pdf"
    "audio/mp4"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "x-scheme-handler/chrome"
    "text/html"
    "application/x-extension-htm"
    "application/x-extension-html"
    "application/x-extension-shtml"
    "application/xhtml+xml"
    "application/x-extension-xhtml"
    "application/x-extension-xht"
  ];

  vlc = lib.genAttrs vlcTypes (_: "vlc.desktop");
  firefox = lib.genAttrs firefoxTypes (_: "firefox.desktop");
in
{
  xdg.mimeApps = {
    enable = true;

    defaultApplications =
      vlc
      // firefox
      // {
        "image/jpeg" = "org.gnome.eog.desktop";
        "image/jpg" = "eog.desktop";
        "image/png" = "org.gnome.eog.desktop";
        "x-scheme-handler/terminal" = "foot.desktop";
        "inode/directory" = "nemo.desktop";
        "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      };

    associations.added =
      vlc
      // firefox
      // {
        "text/plain" = "vim.desktop";
      };
  };
}
