Name:       harbour-sailplayer
Version:    0.1.0
Release:    2
Summary:    Simple video player for Sailfish OS
License:    MIT
Group:      Qt/Qt
URL:        https://github.com/Kuba-Lebda/Sailplayer
Source0:    %{name}-%{version}.tar.bz2
BuildRequires:  qt5-qtdeclarative-devel
Requires:       qt5-qtdeclarative-import-multimedia

%description
Simple video player for Sailfish OS using GStreamer.

%prep
%setup -q -n %{name}-%{version}

%build
qmake %{name}.pro
make %{?_smp_mflags}

%install
rm -rf %{buildroot}
install -D -m 755 %{name} %{buildroot}%{_bindir}/%{name}
install -d %{buildroot}%{_datadir}/%{name}
cp -r qml %{buildroot}%{_datadir}/%{name}/
install -D -m 644 %{name}.desktop %{buildroot}%{_datadir}/applications/%{name}.desktop
install -D -m 644 icons/%{name}.png %{buildroot}%{_datadir}/icons/hicolor/86x86/apps/%{name}.png

%files
%defattr(-,root,root,-)
%{_bindir}/%{name}
%{_datadir}/%{name}/qml
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/86x86/apps/%{name}.png
