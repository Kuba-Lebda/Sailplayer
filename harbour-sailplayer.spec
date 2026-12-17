Name:       harbour-sailplayer
Version:    0.1.0
Release:    1
Summary:    Simple video player for Sailfish OS
License:    MIT
Group:      Multimedia/Video
URL:        https://github.com/Kuba-Lebda/Sailplayer

Source0:    %{name}-%{version}.tar.bz2
Source1:    harbour-sailplayer.png

BuildRequires:  cargo
BuildRequires:  qt5-qtdeclarative-devel
BuildRequires:  gstreamer1.0-devel

Requires:       qt5-qtdeclarative-import-multimedia

%description
Simple video player for Sailfish OS using GStreamer with VLC fallback.

%prep
%setup -q

%build
cargo build --release

%install
mkdir -p %{buildroot}/usr/bin
mkdir -p %{buildroot}/usr/share/applications
mkdir -p %{buildroot}/usr/share/icons/harbour-sailplayer
mkdir -p %{buildroot}/usr/share/harbour-sailplayer/qml

cp target/release/libsailplayer.so %{buildroot}/usr/bin/
cp %{SOURCE1} %{buildroot}/usr/share/icons/harbour-sailplayer/

%files
/usr/bin/libsailplayer.so
/usr/share/applications/harbour-sailplayer.desktop
/usr/share/icons/harbour-sailplayer/harbour-sailplayer.png
/usr/share/harbour-sailplayer/qml/