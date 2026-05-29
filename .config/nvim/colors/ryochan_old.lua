do
    vim.cmd("highlight clear")
    if vim.fn.exists("syntax_on") then
        vim.cmd("syntax reset")
    end
end

vim.g.colors_name = "ryochan"
vim.o.termguicolors = true

local b = "#06050f"
local m = "#a18dff"
local a = "#72c7e0"
local n = "#e8aded"

local entries = {
    [{  "Normal",
        "Identifier",
        "Function",  }]
    = {
        fg = "#ffffff",
        bg = b,
    },

    [{  "Keyword",
        "Statement",
        "PreProc",
        "Structure",

        "cssIdentifier",
        "cssClassName",

        -- handle some java nvim grammar weirdness
        -- these were all initially bound to Type...
        "javaScopeDecl",
        "javaClassDecl",
        "javaEnumDecl",
        "javaStorageClass",

        "dartTypedef",
        "dartClassDecl",
        "dartStorageClass",

        "zigVarDecl",

        "@keyword"  }]
    = {
        fg = m,
        bold = true,
    },

    [{  "Number",
        "Constant",
        "String",
        "@string",
        "@number"  }]
    =
        n,

    [{  "Delimiter",
        "Block",
        "Paren",
        "Noise",
        "cssBraces",
        "cssUnitDecorators",
        "Special",
        "Constructor",
        "Operator",
        "@operator",
        "@punctuation"  }]
    =
        "#aaaaaa",

    [{  "Type",  }]
    =
        a,

    [{ "NonText", }]
    =
        "#312636"
}

local i = 0
for group, opts in pairs(entries) do
    i = i + 1

    if type(opts) == "string" then
        opts = { fg = opts } -- rebind ref
    end

    if type(opts) ~= "table" then
        error("type error in opts, entry " .. tostring(i))
        return
    end

    if type(group) == "table" then
        for _, subgroup in ipairs(group) do
            vim.api.nvim_set_hl(0, subgroup, opts)
        end
    elseif type(group) == "string" then
        vim.api.nvim_set_hl(0, group, opts)
    else
        error("type error in subgroup, entry " .. tostring(i))
    end
end
