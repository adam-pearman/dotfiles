local ls = require('luasnip')
local s = ls.snippet
local t = ls.text_node

ls.add_snippets('vue', {
    s('setup', {
        t('<script setup>'),
        t({'', '    '}),
        t({'', '</script>'}),
        t({'', ''}),
        t({'', '<template>'}),
        t({'', '    '}),
        t({'', '</template>'}),
    }),
    s('ts', {
        t('<script setup lang="ts">'),
        t({'', '    '}),
        t({'', '</script>'}),
        t({'', ''}),
        t({'', '<template>'}),
        t({'', '    '}),
        t({'', '</template>'}),
    }),
})
