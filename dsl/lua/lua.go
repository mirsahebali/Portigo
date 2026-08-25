package lua

import (
	golua "github.com/yuin/gopher-lua"
	"libvirt.org/go/libvirtxml"
)

type LuaTable any

func LoadLuaFileFromPath(filepath string) (LuaTable, error) {
	L := golua.NewState()
	defer L.Close()

	err := L.DoFile(filepath)
	if err != nil {
		return nil, err
	}

	return nil, nil
}

func LuaConfigToLibvirtDomain(table LuaTable) (libvirtxml.Domain, error) {
	return libvirtxml.Domain{}, nil
}
