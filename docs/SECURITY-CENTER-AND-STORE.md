# NOVA Security Center and NOVA Store

## Security Center
The Tkinter application reads local firewall, AppArmor, update-count and antivirus-service status. It can display firewall status, AppArmor status, active network sockets and recent warning logs. It can launch Lynis and Tor Browser when installed. It does not claim that a system is secure, and it does not run intrusive scans automatically.

## NOVA Store
The initial curated catalogue checks Debian package installation state with dpkg-query. Install/remove actions use pkexec and apt-get against the system's configured Debian repositories. Administrator approval is required. This is a first functional catalogue, not yet a full app marketplace with ratings, screenshots, Flatpak support or compatibility metadata.

## Tor
Tor Browser is provided by Debian's torbrowser-launcher package. On first launch it downloads the browser from the Tor Project and can update it; therefore an internet connection is needed for its first setup. Tor Browser is not pre-downloaded into the ISO. Tor does not guarantee complete anonymity.

## Current limitations
The ISO has not yet been built or tested. Validate package availability and run desktop smoke tests in a Debian 13 amd64 VM before release. Use network diagnostic tools only on networks you own or are explicitly authorized to assess.
