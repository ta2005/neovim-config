vim.opt.makeprg='g++ -std=c++23 -Wall -Wextra -ggdb -fsanitize=address,undefined % -o %:t:r'
vim.keymap.set('n','<leader>r',':mak<CR>')
