---@meta

---@param config VMConfig
---@return VMStatus
function vm(config) end

---get secrets from vault
---@param key string
---@return string
function secrets(key)
	return key
end
