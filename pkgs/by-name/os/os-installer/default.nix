{
  lib,
  python3Packages,
  fetchFromGitLab,
  blueprint-compiler,
  meson,
  ninja,
  pkg-config,
  wrapGAppsHook4,
  appstream,
  cryptsetup,
  desktop-file-utils,
  e2fsprogs,
  epiphany,
  glib,
  gnome-control-center,
  gnome-desktop,
  gnome-disk-utility,
  gtk4,
  libadwaita,
  libgweather,
  libxml2,
  udisks,
  vte-gtk4,
  gptfdisk,
  pciutils,
  os-installer-config ? null,
}:

python3Packages.buildPythonApplication rec {
  pname = "os-installer";
  version = "0.5.1";
  pyproject = false;

  src = fetchFromGitLab {
    domain = "gitlab.gnome.org";
    owner = "p3732";
    repo = "os-installer";
    rev = version;
    hash = "sha256-u4TU1b/qUH2G95ASdS0cDKhOOzl4n7F4NxxsJOkswdc=";
  };

  build-system = [
    meson
    python3Packages.meson-python
  ];

  nativeBuildInputs = [
    blueprint-compiler
    meson
    ninja
    pkg-config
    wrapGAppsHook4
  ];

  buildInputs = [
    appstream
    cryptsetup
    desktop-file-utils
    e2fsprogs
    epiphany
    glib
    gnome-control-center
    gnome-desktop
    gnome-disk-utility
    gtk4
    libadwaita
    libgweather
    libxml2
    udisks
    vte-gtk4
    os-installer-config
  ];

  propagatedBuildInputs = with python3Packages; [
    pygobject3
    pyyaml
  ];

  strictDeps = false;

  postPatch = ''
    substituteInPlace meson.build \
      --replace "meson.add_install_script('misc-build-files/postinstall.py')" ""
  '';

  postInstall = ''
    wrapProgram $out/bin/os-installer --prefix PATH : '${
      lib.makeBinPath [
        gptfdisk
        pciutils
      ]
    }'
  '';
}
