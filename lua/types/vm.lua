---@meta

---@alias RebootPolicy
---| "restart" Restart the VM on crash except manual shutdown.
---| "always" Always restart the VM after shutdown or crash.
---| "never" Leave the VM powered off after shutdown or crash. (Default)

---@alias CPUModel
---| "host-passthrough" Best performance by exposing the host CPU. (Default)
---| "host-model" Balanced compatibility and performance.
---| "qemu64" Maximum compatibility across different hosts.

---@alias NetworkModels
---| "virtio" Recommended paravirtualized NIC. (Default)
---| "e1000" Intel PRO/1000 adapter.
---| "e1000e" Intel PRO/1000e adapter.
---| "rtl8139" Legacy Realtek adapter.

---@alias NetworkType
---| "nat" Connect through a libvirt NAT network. (Default)
---| "bridge" Connect directly to a Linux bridge.
---| "macvtap" Connect using a macvtap interface.

---@alias StoragePoolName string
---@alias DiskFormat
---| "qcow2" (Default)
---| "raw"
---| "vmdk"
---@alias DiskBus
---| "virtio" (Default)
---| "sata"
---| "scsi"
---| "ide"

---@alias VMStatus
---| "Running"
---| "Created"
---| "Exited"
---| "Stopped"

---@class VMLifecycle Control VM startup and restart behavior.
---@field autostart? boolean Start VM automatically when the host boots. [Optional, Default: false]
---@field reboot_policy? RebootPolicy VM restart behavior after shutdown or crash. [Optional, Default: "never"]
---@field shutdown_timeout? integer Seconds to wait before forcing power off. Use `-1` to wait forever. [Optional, Default: -1]

---@class CPUConfig Configure virtual CPU resources.
---@field vcpus integer Total number of virtual CPUs. [Required]
---@field sockets? integer Number of CPU sockets. [Required, Default: 1]
---@field cores? integer Number of cores per socket. [Required, Default: 1]
---@field threads? integer Number of threads per core. [Required]
---@field model? CPUModel CPU model exposed to the guest. [Optional, Default: "host-passthrough"]
---@field pinning? integer[] Pin each vCPU to specific host CPU indexes. [Optional]

---@class MemoryConfig Configure guest memory allocation.
---@field size_mb integer Memory allocated to the guest in MB. [Required]
---@field balloon? boolean Enable virtio memory ballooning. [Optional, Default: true]

---@class DiskConfig Define a virtual disk attached to the VM.
---@field name? string Disk name inside the storage pool. [Optional, Default: "root"]
---@field image? string location of image. only provided if from="image" [Required]
---@field size_gb integer Disk capacity in GB. [Required]
---@field format? DiskFormat Disk image format. [Optional, Default: "qcow2"]
---@field bus? DiskBus Disk controller exposed to the guest. [Optional, Default: "virtio"]
---@field boot? boolean Mark this disk as bootable. [Optional, Default: false]

---@class SnapshotConfig Configure VM snapshot support.
---@field enabled? boolean Enable snapshots. [Optional, Default: false]
---@field mode? "external"|"internal" Snapshot storage mode. [Optional, Default: "external"]

---@class StorageConfig Configure VM storage resources.
---@field pool? string Storage pool name. [Optional, Default: "rpool"]
---@field disks DiskConfig[] List of virtual disks. [Required]
---@field snapshot? SnapshotConfig Snapshot configuration. [Optional]

---@class ComputeConfig Configure CPU, memory and storage resources.
---@field arch string Guest CPU architecture. [Required]
---@field cpu CPUConfig CPU configuration. [Required]
---@field memory MemoryConfig Memory configuration. [Required]

---@class IPv4Config Configure IPv4 networking.
---@field mode "dhcp"|"static" IPv4 address assignment mode. [Required]
---@field address? string Static IPv4 address. [Required when mode="static"]
---@field prefix? integer IPv4 prefix length (CIDR). [Required when mode="static"]
---@field gateway? string Default IPv4 gateway. [Optional]

---@class IPv6Config Configure IPv6 networking.
---@field mode "dhcp"|"slaac"|"static" IPv6 address assignment mode. [Required]
---@field address? string Static IPv6 address. [Required when mode="static"]
---@field prefix? integer IPv6 prefix length. [Required when mode="static"]
---@field gateway? string Default IPv6 gateway. [Optional]

---@class InboundRules Define an inbound firewall rule.
---@field port? integer Destination port. [Optional]
---@field proto? "tcp"|"udp" Transport protocol. [Optional]
---@field source? string Source CIDR or IP address. [Optional]
---@field destination? string Destination CIDR or IP address. [Optional]
---@field gateway? string Gateway address. [Optional]

---@class OutboundRules Define an outbound firewall rule.
---@field port? integer Destination port. [Optional]
---@field proto? "tcp"|"udp" Transport protocol. [Optional]
---@field source? string Source CIDR or IP address. [Optional]
---@field destination? string Destination CIDR or IP address. [Optional]
---@field gateway? string Gateway address. [Optional]

---@class FirewallConfig Configure interface firewall rules.
---@field enabled boolean Enable firewall management. [Required]
---@field inbound? InboundRules[] List of inbound firewall rules. [Optional]
---@field outbound? OutboundRules[] List of outbound firewall rules. [Optional]

---@class InterfaceConfig Configure a virtual network interface.
---@field name string Interface name. [Required]
---@field network string Target libvirt network. [Required for type="nat"]
---@field model? NetworkModels Virtual NIC model. [Optional, Default: "virtio"]
---@field type NetworkType Network connection type. [Required]
---@field device_name? string Host bridge or macvtap device. [Required for type="bridge" or "macvtap"]
---@field mac? string Static MAC address. Auto-generated if omitted. [Optional]
---@field ipv4? IPv4Config IPv4 configuration. [Optional]
---@field ipv6? IPv6Config IPv6 configuration. [Optional]
---@field firewall? FirewallConfig Firewall configuration. [Optional]

---@class NetworkConfig Configure a virtual network interface.
---@field from string list of default libvirt network. [Required, Default: "default"]
---@field interface InterfaceConfig[] list of interfaces(Empty means no network access) [Optional]

---@class CloudInitConfig Configure Cloud-Init provisioning.
---@field enabled boolean Enable Cloud-Init. [Required]
---@field user_data? string Cloud-Init user-data YAML. [Optional]
---@field meta_data? string Cloud-Init meta-data YAML. [Optional]
---@field network_config? string Cloud-Init network-config YAML. [Optional]

---@class OSConfig Describe the guest operating system.
---@field type "linux"|"windows"|"bsd"|"other" Operating system family. [Required]
---@field distro string Distribution or operating system name. [Required]
---@field version? string Operating system version. [Optional]
---@field cloudinit? CloudInitConfig Cloud-Init configuration. [Optional]

---@class UserConfig Create a user inside the guest.
---@field username string Login username. [Required]
---@field fullname? string User's full name. [Optional]
---@field password string Password or secret reference. [Required]
---@field ssh_keys? string[] Authorized SSH public keys. [Optional]
---@field sudo? boolean Grant passwordless sudo privileges. [Optional, Default: false]

---@class SSHConfig Configure the guest SSH server.
---@field enabled boolean Enable SSH access. [Required]
---@field password_auth? boolean Allow password authentication. [Optional, Default: false]
---@field port? integer SSH listening port. [Optional, Default: 22]

---@class SecurityConfig Configure guest security features.
---@field ssh? SSHConfig SSH server configuration. [Optional]
---@field selinux? boolean Enable SELinux. [Optional, Default: false]
---@field secure_boot? boolean Enable UEFI Secure Boot. [Optional, Default: false]

---@class DisplayConfig Configure remote graphical access.
---@field type "vnc" | "spice" | "egl-headless" Display backend. [Required]
---@field listen string IP address to bind the display server. [Required]
---@field port "auto" | integer Display server port. Use `"auto"` to auto-assign. [Required]
---@field password? string Display password or secret reference. [Optional]

---@class Observability Configure logging and monitoring.
---@field serial_console boolean Enable serial console output. [Required]
---@field metrics boolean Export VM metrics. [Required]
---@field log_level "info" | "warn" | "error" Logging verbosity. [Required]

--------------------------------------------------------------------------------
-- Root
--------------------------------------------------------------------------------

---@class VMConfig Top-level virtual machine configuration.
---@field id? string VM UUID. Auto-generated if omitted. [Optional]
---@field name string Unique VM name. [Required]
---@field from "base" | "template" | "image" "base" from a prebuilt base image, "template" from a user built custom template and "image" to load from image
---@field machine? string Motherboard and Chipset model to used in the VM. (Recommended for long lived virtual machines to have consistent behavior accross different hosts). Default "pc" uses the hosts motherboard and emulated the vm based on it. [Optional, Default: "pc"]
---@field kvm_enabled? boolean Use KVM. [Required, Default: false]
---@field description? string VM Resource description. [Optional]
---@field template string Base image or VM template. [Required]
---@field lifecycle? VMLifecycle VM lifecycle configuration. [Optional]
---@field network NetworkConfig Network interface configuration. [Required]
---@field compute ComputeConfig Compute resource configuration. [Required]
---@field storage StorageConfig | StoragePoolName Storage configuration or existing pool name. [Required]
---@field os OSConfig Guest operating system configuration. [Required]
---@field users UserConfig[] Users to provision inside the guest. [Required]
---@field security? SecurityConfig Guest security configuration. [Optional]
---@field display? DisplayConfig Remote display configuration. [Optional]
---@field observability? Observability Logging and monitoring configuration. [Optional]
