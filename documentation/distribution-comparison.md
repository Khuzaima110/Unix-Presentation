# Linux Distribution Comparison
Three Linux distributions were considered for RockyWatch.

## 1. Rocky Linux 10
Advantages:
- Designed for enterprise and server environments.
- Uses DNF for package management.
- Uses systemd for service management.
- Long support lifecycle.

Disadvantages:
- Some monitoring packages are not available
  in the default repositories.
- Some software may require manual installation.

## 2. Debian 13
Advantages:
- Known for stability.
- Large software repositories.
- Uses APT for package management.
- Extensive documentation.

Disadvantages:
- Some software versions may be older.
- Some enterprise-specific tools may require
  additional configuration.

## 3. openSUSE Leap 16.0
Advantages:
- Suitable for server environments.
- Uses Zypper for package management.
- Includes YaST administration tools.
- Uses systemd.

Disadvantages:
- Smaller community compared with Debian.
- Its administration tools may require learning.

## Final Choice: Rocky Linux 10
Rocky Linux 10 was selected because it provides
an enterprise-oriented environment suitable for
a system monitoring server.
Its use of DNF and systemd also allows us to
demonstrate important Linux administration concepts.
