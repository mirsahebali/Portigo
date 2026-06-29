# Lua DSL spec for Portigo

## Resources list

- vm
- container
- lxc
- network
- volume
- snapshot
- secret
- node

## Declare resources like

```lua
-- only the syntax
<resource_name>(name, config)

```

### Example
```lua

network("db", {
    driver = "bridge",
    cidr = "10.1.0.0/24"
})

vm({
    id = "debian-postgres-01", -- leave empty to auto generate
    name = "debian-postgres",
    description = "PostgreSQL database VM", -- Optional

    template = "images/debian-14-base", -- Required

    lifecycle = {
        autostart = true, -- default: true
        on_host_boot = true, -- default: true
        reboot_policy = "restart", -- default: "restart"
        shutdown_timeout = 60,
    },

    compute = {
        cpu = {
            vcpus = 2,
            topology = {
                sockets = 1,
                cores = 2,
                threads = 1,
            },
            model = "host-passthrough",
            pinning = nil,
        },

        memory = {
            size_mb = 2048,
            balloon = true,
        }
    },

    storage = {
        pool = "vmpool",

        disks = {
            {
                name = "root",
                size_gb = 50,
                format = "qcow2",
                bus = "virtio",
                boot = true,
                discard = "unmap",
            }
        },

        snapshot = {
            enabled = true,
            mode = "external"
        }
    },

    network = {
        interfaces = {
            {
                name = "eth0",
                network = "db",
                model = "virtio",
                type = "bridge",
                mac = nil,
                ipv4 = {
                    mode = "dhcp"
                    -- or static = "10.0.0.10/24"
                }
            }
        },

        firewall = {
            enabled = true,
            inbound = {
                { port = 5432, proto = "tcp", source = "10.0.0.0/24" }
            }
        }
    },

    os = {
        type = "linux",
        distro = "debian",
        version = "14",
        cloud_init = {
            enabled = true,

            user_data = "./cloud/user-data.yaml",
            meta_data = "./cloud/meta-data.yaml",
            network_config = "./cloud/network.yaml",
        }
    },

    users = {
        {
            username = "user1",
            fullname = "User 1",
            ssh_keys = {
                "ssh-ed25519 AAAAC3..."
            },
            sudo = true
        }
    },

    security = {
        ssh = {
            enabled = true,
            password_auth = false,
            port = 22
        },

        selinux = false,
        secure_boot = false
    },

    display = {
        type = "vnc",
        listen = "0.0.0.0",
        port = "auto",
        password = nil
    },

    observability = {
        serial_console = true,
        metrics = true,
        log_level = "info"
    }
})

storage("<storage-name>", {
    driver = "zfs", -- zfs, ext4
    pool = "tank/vms", -- can ONLY be specified in zfs
    create_if_doesnt_exists = true,
    size = "50GB"
})

container("redis-docker", {
    network = "docker-net",
})

```


