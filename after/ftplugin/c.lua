vim.opt.makeprg='gcc -Wall -Wextra -ggdb -fsanitize=address,undefined % -o %:t:r'
vim.keymap.set('n','<leader>r',':mak<CR>')
