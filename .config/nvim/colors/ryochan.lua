do
    vim.cmd("highlight clear")
    if vim.fn.exists("syntax_on") then
        vim.cmd("syntax reset")
    end
end

vim.g.colors_name = "ryochan"
vim.o.termguicolors = true

local palette = {
    p  = "#ffffff",    -- plain, white
    n  = "#aaaaaa",    -- noise, grey

    f0 = "#a18dff",    -- fg primary, melrose (purple)
    f1 = "#e8aded",    -- fg secondary, french lilac (pink)
    f2 = "#72c7e0",    -- fg alternative, aquamarine blue

    b0 = "#06050f",    -- bf primary, ebony

    nt0 = "#3c2e42",    -- non-text primary
    nt1 = "#0c0b1e",    -- non-text secondary
}

-- note that some syntaxes require special cases for a consistent look
local mappings = {
    [{ bg = palette.b0 }] = {
        "Normal",
    },

    [{ fg = palette.p }] = {
        "Normal", "Identifier", "Function",
    },

    [{ fg = palette.f0,
       bold = true
    }] = {
        "Keyword", "Statement", "PreProc",

        "cStructure",

        "cssIdentifier", "cssClassName",

        "javaScopeDecl", "javaClassDecl", "javaEnumDecl", "javaStorageClass",

        "dartTypedef", "dartClassDecl", "dartStorageClass",

        "zigVarDecl",
    },

    [{ fg = palette.f1 }] = {
        "Number", "Constant", "String",
    },

    [{ fg = palette.f2 }] = {
        "Type",
    },

    [{ fg = palette.n }] = {
        "Delimiter", "Block", "Paren", "Noise", "Operator",
        "cssBraces", "cssUnitDecorators",
        "Special", "Constructor",
    },

    [{ fg = palette.nt0 }] = {
        "NonText",
    },

    [{ bg = palette.nt1 }] = {
        "CursorLine", "CursorColumn", "ColorColumn",
    },
}

for opts, groups in pairs(mappings) do
    for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, opts)
    end
end
