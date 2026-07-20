package lua

import (
	"path"
	"testing"

	"libvirt.org/go/libvirt"
	"libvirt.org/go/libvirtxml"
)

func TestGenerateLibvirtXMLFromLua(t *testing.T) {
	vm1LuaConfig, err := LoadLuaFileFromPath(path.Join("examples/config/lua/vm1.lua"))
	if err != nil {
		t.Fatal("Error loading lua file", err)
	}

	vm1Config, err := LuaConfigToLibvirtDomain(vm1LuaConfig)

	if err != nil {
		t.Fatal("Error converting lua config to native spec", err)
	}

	//		actualXMLConfig := `<domain type='qemu'>
	//	  <name>QEMU-fedora-i686</name>
	//	  <uuid>c7a5fdbd-cdaf-9455-926a-d65c16db1809</uuid>
	//	  <memory>219200</memory>
	//	  <currentMemory>219200</currentMemory>
	//	  <vcpu>2</vcpu>
	//	  <os>
	//	    <type arch='i686' machine='pc'>hvm</type>
	//	    <boot dev='cdrom'/>
	//	  </os>
	//	  <devices>
	//	    <emulator>/usr/bin/qemu-system-x86_64</emulator>
	//	    <disk type='file' device='cdrom'>
	//	      <source file='/home/user/boot.iso'/>
	//	      <target dev='hdc'/>
	//	      <readonly/>
	//	    </disk>
	//	    <disk type='file' device='disk'>
	//	      <source file='/home/user/fedora.img'/>
	//	      <target dev='hda'/>
	//	    </disk>
	//	    <interface type='network'>
	//	      <source network='default'/>
	//	    </interface>
	//	    <graphics type='vnc' port='-1'/>
	//	  </devices>
	//
	// </domain>`

	domcfg := &libvirtxml.Domain{
		Type: "qemu",
		UUID: "c7a5fdbd-cdaf-9455-926a-d65c16db1809",
		Memory: &libvirtxml.DomainMemory{
			Value: 219200,
		},
		CurrentMemory: &libvirtxml.DomainCurrentMemory{
			Value: 219200,
		},
		VCPU: &libvirtxml.DomainVCPU{Value: 2},
		OS:   &libvirtxml.DomainOS{},
		Devices: &libvirtxml.DomainDeviceList{
			Disks: []libvirtxml.DomainDisk{
				libvirtxml.DomainDisk{
					Device:          "",
					RawIO:           "",
					SGIO:            "",
					Snapshot:        "",
					Model:           "",
					Driver:          &libvirtxml.DomainDiskDriver{},
					Auth:            &libvirtxml.DomainDiskAuth{},
					Source:          &libvirtxml.DomainDiskSource{},
					BackingStore:    &libvirtxml.DomainDiskBackingStore{},
					BackendDomain:   &libvirtxml.DomainBackendDomain{},
					Geometry:        &libvirtxml.DomainDiskGeometry{},
					BlockIO:         &libvirtxml.DomainDiskBlockIO{},
					Mirror:          &libvirtxml.DomainDiskMirror{},
					Target:          &libvirtxml.DomainDiskTarget{},
					IOTune:          &libvirtxml.DomainDiskIOTune{},
					ThrottleFilters: &libvirtxml.ThrottleFilters{},
					ReadOnly:        &libvirtxml.DomainDiskReadOnly{},
					Shareable:       &libvirtxml.DomainDiskShareable{},
					Transient:       &libvirtxml.DomainDiskTransient{},
					Serial:          "",
					WWN:             "",
					Vendor:          "",
					Product:         "",
					Encryption:      &libvirtxml.DomainDiskEncryption{},
					Boot:            &libvirtxml.DomainDeviceBoot{},
					ACPI:            &libvirtxml.DomainDeviceACPI{},
					Alias:           &libvirtxml.DomainAlias{},
					Address:         &libvirtxml.DomainAddress{},
				},
			},
		},
	}
}
