vim.opt_local.makeprg = 'g++ -std=c++23 -Wall -Wextra -ggdb -fsanitize=address,undefined % -o %:t:r'

local function run_in_tmux(flags)
	vim.cmd('update')
	local dir = vim.fn.expand('%:p:h')
	local file = vim.fn.expand('%:t')
	local bin = vim.fn.expand('%:t:r')

	if not vim.env.TMUX then
		vim.cmd('make')
		return
	end

	-- Find an inactive pane in the current window, or create a detached split
	local panes = vim.fn.systemlist({ 'tmux', 'list-panes', '-F', '#{pane_id} #{pane_active}' })
	local target_pane = nil
	for _, line in ipairs(panes) do
		local id, active = line:match('^(%S+)%s+(%S+)$')
		if id and active == '0' then
			target_pane = id
			break
		end
	end

	if not target_pane then
		target_pane = vim.fn.trim(vim.fn.system({
			'tmux', 'split-window', '-d', '-h', '-l', '35%', '-P', '-F', '#{pane_id}', '-c', dir,
		}))
	end

	local cmd = string.format(
		'cd %s && g++ -std=c++23 -Wall -Wextra %s %s -o %s && ./%s',
		vim.fn.shellescape(dir),
		flags,
		vim.fn.shellescape(file),
		vim.fn.shellescape(bin),
		vim.fn.shellescape(bin)
	)
	vim.fn.system({ 'tmux', 'send-keys', '-t', target_pane, '-l', '--', cmd })
	vim.fn.system({ 'tmux', 'send-keys', '-t', target_pane, 'Enter' })
end

-- the tmux script is broek so i need to fix later
vim.keymap.set('n', '<leader>r', ':make<CR>', { buffer = true, desc = 'Compile (ASan/UBSan) & run in tmux' })


vim.keymap.set('n', '<leader>m', '<cmd>update<CR><cmd>make<CR>', { buffer = true, desc = 'Compile with :make (quickfix)' })
vim.keymap.set('n', '<leader>i', '<cmd>vsplit %:p:h/%<.txt<CR>', { buffer = true, silent = true, desc = 'Open input.txt' })
