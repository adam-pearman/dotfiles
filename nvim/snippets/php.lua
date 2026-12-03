local ls = require('luasnip')
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets('php', {
    s('pubf', {
        t('public function '),
        i(1),
        t('('),
        i(2),
        t('): '),
        i(3),
        t({'', '{'}),
        t({'', '    '}),
        i(0),
        t({'', '}'}),
    }),
    s('prof', {
        t('protected function '),
        i(1),
        t('('),
        i(2),
        t('): '),
        i(3),
        t({'', '{'}),
        t({'', '    '}),
        i(0),
        t({'', '}'}),
    }),
    s('prif', {
        t('private function '),
        i(1),
        t('('),
        i(2),
        t('): '),
        i(3),
        t({'', '{'}),
        t({'', '    '}),
        i(0),
        t({'', '}'}),
    }),
    s('it', {
        t('it(\''),
        i(1),
        t('\', function () {'),
        t({'', ''}),
        t({'', '    '}),
        i(0),
        t({'', '});'}),
    })
})
