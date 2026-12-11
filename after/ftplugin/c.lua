vim.opt_local.makeprg = 'gcc -Wall -Wextra -ggdb -fsanitize=address,undefined % -o %:t:r'
vim.keymap.set('n', '<leader>r', '<cmd>update<CR><cmd>make<CR>', { buffer = true, desc = 'Compile C file' })
