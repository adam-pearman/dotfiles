local ls = require('luasnip')
local s = ls.snippet
local t = ls.text_node
local f = ls.function_node
local i = ls.insert_node

local function filename_without_extension()
    return function(_, snip)
        return snip.env.TM_FILENAME:gsub('%..*$', '')
    end
end

ls.add_snippets('typescriptreact', {
    s('rc', {
        t('export default function '),
        i(1, 'ComponentName'),
        t('(): React.JSX.Element {'),
        t({'', '  return ('}),
        i(0),
        t({')', '}'}),
    }),
    s('rcc', {
        t({'\'use client\'', '', ''}),
        t('export default function '),
        i(1, 'ComponentName'),
        t('(): React.JSX.Element {'),
        t({'', '  return ('}),
        i(0),
        t({')', '}'}),
    }),
})
