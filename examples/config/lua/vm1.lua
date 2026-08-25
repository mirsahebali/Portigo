-- Taken from `QEMU emulated guest on x86_64` https://libvirt.org/drvqemu.html

vm({
	name = "QEMU-fedora-i686",
	from = "image",

	users = {
		{},
	},
	-- id = "", -- leave empty to autogenerate UUID
	template = "debian",

	compute = {
		arch = "i686",
		cpu = {
			vcpus = 2,
		},
		memory = {
			size_mb = 1024,
		},
	},
	os = {
		type = "linux",
	},
	storage = {
		disks = {
			{
				name = "root",
				size_gb = 20,
				image = "tmp/fedora.img",
			},
		},
	},

	network = {
		from = "default",
	},

	display = {
		type = "vnc",
		listen = "0.0.0.0",
		port = 5764,
		password = "weakpassword",
	},

	observability = {
		serial_console = true,
		metrics = true,
		log_level = "warn",
	},
} --[[@as VMConfig]])
