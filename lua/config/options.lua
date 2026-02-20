vim.opt.number = true         -- line numbers
vim.opt.relativenumber = true --relative line numbers.. I don't know
vim.opt.numberwidth = 5       -- number of side-columns
vim.wo.numberwidth = 5
vim.opt.textwidth = 0         -- do not wrap words (insert)
vim.opt.wrap = false          -- do not wrap words (view)
vim.opt.showcmd = true        -- show partial command
vim.opt.ruler = true          -- line and column number of the cursor position
vim.opt.wildmenu = true       -- enhanced command completion
vim.opt.visualbell = true     -- use visual bell instead of beeping
vim.opt.number = true         -- line numbers
vim.opt.relativenumber = true --relative line numbers.. I don't know
vim.opt.numberwidth = 5       -- number of side-columns
vim.wo.numberwidth = 5
vim.opt.textwidth = 0         -- do not wrap words (insert)
vim.opt.wrap = false          -- do not wrap words (view)
vim.opt.showcmd = true        -- show partial command
vim.opt.ruler = true          -- line and column number of the cursor position
vim.opt.wildmenu = true       -- enhanced command completion
vim.opt.visualbell = true     -- use visual bell instead of beeping
vim.opt.laststatus = 2        -- always show the status line
vim.opt.scrolloff = 8 	      -- keep 8 lines above and below
vim.opt.autoread = true       -- automatically read file that has been changed on disk and doesn't have changes in vim

vim.opt.ts = 2           -- number of spaces in a tab
vim.opt.sw = 2           -- number of spaces for indent
vim.opt.et = true        -- expand tabs into spaces

vim.opt.shell = '/bin/zsh'    -- use zsh for shell commands

-- directory settings
local prefix = vim.fn.expand("~/.vim")
os.execute('mkdir -vp ~/.vim/.undo/ > /dev/null 2>&1')
os.execute('mkdir -vp ~/.vim/.backup/ > /dev/null 2>&1')
os.execute('mkdir -vp ~/.vim/.swap/ > /dev/null 2>&1')
vim.opt.backupdir = { prefix .. "/.backup//" }       -- list of directories for the backup file
vim.opt.directory = { prefix .. "/.swap//" }         -- list of directory names for the swap file
vim.opt.backup = false                               -- do not write backup files
vim.cmd [[ set backupskip+=~/tmp/*,/private/tmp/* ]] -- skip backups on OSX temp dir, for crontab -e to properly work
vim.opt.swapfile = false                             -- do not write .swp files
vim.opt.undofile = true
vim.opt.undodir = { prefix .. "/.undo//" }


-- search settings
vim.opt.incsearch = true  -- Incremental search
vim.opt.hlsearch = true   -- Highlight search match
vim.opt.ignorecase = true -- Do case insensitive matching
vim.opt.smartcase = true  -- do not ignore if search pattern has CAPS


-- q recording things is annoying now that LUA stuff likes
-- to assign q to everything
-- Disable default q macro recording
vim.keymap.set('n', 'q', '<Nop>')
-- Remap macro recording to <leader>Q
vim.keymap.set('n', 'Q', 'q')
