-- Status string
return {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require('lualine').setup({
                options = { 
                    theme = 'tokyonight',
                    component_separators =  { left = '|', right = '|'},
                    sectionn_separators = { lest = '', right = ''},
                    icons_enabled = true, -- require "nvim-web-devicons"
                    disabled_fyletypes = {
                        statusline = {},
                        winbar = {}
                    },
                    ignore_focus = {},
                    always_divide_middle = true,
                    global_status = false,
                    refresh = {
                        statusline = 1000,
                        tabline = 1000,
                        winbar = 1000,
                    }
                },
                sections = {
                    lualine_a = {'mode'},
                    lualine_b = {'branch', 'diff', 'diagnostics'}, -- Ветка git, diff, диагностика
                    lualine_c = {'filename'}, -- Имя файла
                    lualine_x = {'encoding', 'fileformat', 'filetype'}, -- Кодировка, формат файла, тип файла
                    lualine_y = {'progress'}, -- Прогресс в файле (процент)
                    lualine_z = {'location'} -- Местоположение (строка:столбец)
                },
                inactive_sections = {
                    lualine_a = {},
                    lualine_b = {},
                    lualine_c = {'filename'},
                    lualine_x = {'location'},
                    lualine_y = {},
                    lualine_z = {}
                },
                tabline = {},
                winbar = {},
                inactive_winbar = {},
                extensions = {}
            })
        end,
}
