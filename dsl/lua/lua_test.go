package lua

import (
	"path"
	"testing"

	"libvirt.org/go/libvirtxml"
)

func TestGenerateLibvirtXMLFromLua(t *testing.T) {
	vm1LuaTable, err := LoadLuaFileFromPath(path.Join("examples/config/lua/vm1.lua"))
	if err != nil {
		t.Fatal("Error loading lua file: ", err)
	}
	vm1Config, err := LuaConfigToLibvirtDomain(vm1LuaTable)
	if err != nil {
		t.Fatal("Error converting lua config to native spec", err)
	}

	expectedConfig := &libvirtxml.Domain{
		Type: "qemu",
		Name: "QEMU-fedora-i686",
		UUID: "c7a5fdbd-cdaf-9455-926a-d65c16db1809",
		Memory: &libvirtxml.DomainMemory{
			Value: 219200,
		},
		CurrentMemory: &libvirtxml.DomainCurrentMemory{
			Value: 219200,
		},
		VCPU: &libvirtxml.DomainVCPU{Value: 2},
		OS: &libvirtxml.DomainOS{
			Type: &libvirtxml.DomainOSType{
				Arch:    "i686",
				Machine: "pc",
				Type:    "hvm",
			},
			BootDevices: []libvirtxml.DomainBootDevice{
				{Dev: "cdrom"},
			},
		},
		Devices: &libvirtxml.DomainDeviceList{
			Emulator: "/usr/bin/qemu-system-x86_64",
			Disks: []libvirtxml.DomainDisk{
				{
					Device: "cdrom",
					Source: &libvirtxml.DomainDiskSource{
						File: &libvirtxml.DomainDiskSourceFile{
							File: "/home/user/boot.iso",
						},
					},
					Target: &libvirtxml.DomainDiskTarget{
						Dev: "hdc",
					},
					ReadOnly: &libvirtxml.DomainDiskReadOnly{},
				},
				{
					Device: "disk",
					Source: &libvirtxml.DomainDiskSource{
						File: &libvirtxml.DomainDiskSourceFile{
							File: "/home/user/fedora.img",
						},
					},
					Target: &libvirtxml.DomainDiskTarget{
						Dev: "hda",
					},
				},
			},
			Interfaces: []libvirtxml.DomainInterface{
				{
					Source: &libvirtxml.DomainInterfaceSource{
						Network: &libvirtxml.DomainInterfaceSourceNetwork{
							Network: "default",
						},
					},
				},
			},
			Graphics: []libvirtxml.DomainGraphic{
				{
					VNC: &libvirtxml.DomainGraphicVNC{
						Port: -1,
					},
				},
			},
		},
	}

	expectedXML, err := expectedConfig.Marshal()
	if err != nil {
		t.Fatal("Error marshaling expected config to XML", err)
	}

	actualXML, err := vm1Config.Marshal()
	if err != nil {
		t.Fatal("Error marshaling actual config to XML", err)
	}

	if actualXML != expectedXML {
		t.Errorf("Generated XML does not match expected.\n--- expected ---\n%s\n--- actual ---\n%s", expectedXML, actualXML)
	}
}
