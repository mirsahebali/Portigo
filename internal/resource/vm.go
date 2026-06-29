package resource

import "libvirt.org/go/libvirt"

func InitLibvirt() (*libvirt.Connect, error) {
	conn, err := libvirt.NewConnect("qemu:///system")
	return conn, err
}
