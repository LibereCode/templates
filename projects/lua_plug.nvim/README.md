# README _pluginName_

_Explain shiit?_

> [!NOTE]
> See `lua/luaPlug.lua` for a **TODO**

## USE

First add it to you favorite plugin-manager

### lazy.nvim

```lua init.lua
-- Together with other files --
return {
    -- ... other plugins
    { 'LibereCode/<PLUGIN_NAME>.nvim' }, -- TODO: change name
    -- ... other plugins
}

-------------------------------------

-- Standalone file --
return { 'LibereCode/<PLUGIN_NAME>.nvim' }, -- TODO: change name
```

### vim.pack

```lua init.lua
-- This is the builtin package manager for nvim. see `:h vim.pack`
vim.pack.add({
    -- ... other plugins
    'https://github.com/LibereCode/<PLUGIN_NAME>.nvim', -- TODO: change name
    -- ... other plugins
})

-- No `require('<PLUGIN_NAME>').setup()` is needed... yet
-- (because this plugin is in its infantcy, and hasen't come to that yet...)
```

## LICENSE

This project is licensed under [the MIT LICENSE](https://en.wikipedia.org/wiki/MIT_License).
See a [copy of the license here](./LICENSE)
