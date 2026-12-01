
# Linux Distribution Comparison

Three Linux distributions were evaluated for the RockyWatch monitoring server.

## 1. Rocky Linux 10

**Advantages:**
- Designed for enterprise and server environments.
- Uses DNF and RPM for package management.
- Provides a long support lifecycle of up to 10 years.
- Uses systemd for service management.
- Compatible with the Red Hat Enterprise Linux ecosystem.

**Disadvantages:**
- Some monitoring software requires manual installation.
- Some packages may not be available in the default repositories.
- Uses a different package management system from Debian-based distributions.

## 2. Debian 13

**Advantages:**
- Known for stability and reliability.
- Provides a large collection of software packages.
- Uses APT and DPKG for package management.
- Offers five years of support, including LTS.
- Has extensive documentation and community support.

**Disadvantages:**
- Stable releases may include older software versions.
- Uses different package management commands from Rocky Linux.
- Some enterprise-specific configurations may require additional work.

## 3. openSUSE Leap 16.0

**Advantages:**
- Suitable for general-purpose and server environments.
- Uses Zypper and RPM for package management.
- Provides Cockpit for web-based system administration.
- Uses systemd for service management.

**Disadvantages:**
- Uses a different administration ecosystem from Rocky Linux.
- YaST is no longer included in Leap 16.0.
- Administrators familiar with DNF may need to learn Zypper.

## Final Evaluation and Choice

Rocky Linux 10 was selected for RockyWatch because of its enterprise-oriented design, long support lifecycle, and compatibility with the Red Hat ecosystem.

Its use of DNF, systemd, Linux permissions, and service accounts also makes it suitable for demonstrating the Linux administration concepts required by the project.

Debian 13 would also be a strong choice because of its stability and extensive software repositories. openSUSE Leap 16.0 offers another server-oriented alternative with its own administration tools.

Rocky Linux was selected as the distribution to configure and implement for this project.

## References

- Rocky Linux: https://docs.rockylinux.org/releases/
- Debian: https://www.debian.org/releases/stable/
- openSUSE Leap 16.0: https://doc.opensuse.org/release-notes/x86_64/openSUSE/Leap/16.0/html/release-notes-leap-160/
