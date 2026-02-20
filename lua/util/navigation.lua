local M = {}

-- Comprehensive list of treesitter node types to jump to
-- Ordered by priority: most specific (functions) to less specific (blocks)
local JUMP_TARGETS = {
  -- Functions and methods
  "function_declaration",
  "function_definition",
  "method_declaration",
  "method_definition",
  "arrow_function",
  "function_expression",
  "generator_function",
  "async_function",

  -- Classes and types
  "class_declaration",
  "class_definition",
  "interface_declaration",
  "type_alias_declaration",
  "enum_declaration",
  "struct_declaration",

  -- Swift specific
  "protocol_declaration",
  "class_body",
  "function_body",
  "init_declaration",
  "deinit_declaration",
  "extension_declaration",

  -- Rust specific
  "function_item",
  "impl_item",
  "struct_item",
  "enum_item",
  "trait_item",
  "mod_item",

  -- Python specific
  "class_definition",
  "function_definition",
  "decorated_definition",

  -- JavaScript/TypeScript
  "export_statement",
  "lexical_declaration",

  -- Control flow (broader targets)
  "for_statement",
  "while_statement",
  "if_statement",
  "switch_statement",
  "try_statement",

  -- Blocks
  "block",
  "statement_block",
}

--- Smart jump that tries multiple treesitter node types,
--- falls back to paragraph motion when no targets exist
--- @param direction "next" | "prev"
M.smart_jump = function(direction)
  -- Check if treesitter is available
  local ts_ok, _ = pcall(require, "nvim-treesitter.parsers")
  if not ts_ok then
    M.fallback_jump(direction)
    return
  end

  local bufnr = vim.api.nvim_get_current_buf()
  local parser = vim.treesitter.get_parser(bufnr)
  if not parser then
    M.fallback_jump(direction)
    return
  end

  -- Store current position
  local cursor = vim.api.nvim_win_get_cursor(0)
  local current_line = cursor[1] - 1 -- 0-indexed

  local tree = parser:parse()[1]
  local root = tree:root()

  -- Build a query that matches any of our jump targets
  local query_parts = {}
  for _, target in ipairs(JUMP_TARGETS) do
    table.insert(query_parts, "(" .. target .. ") @target")
  end
  local query_string = table.concat(query_parts, " ")

  local ok, query = pcall(vim.treesitter.query.parse, parser:lang(), query_string)
  if not ok then
    M.fallback_jump(direction)
    return
  end

  -- Collect all matching nodes
  local candidates = {}
  for _, node in query:iter_captures(root, bufnr, 0, -1) do
    local start_line, _, _, _ = node:range()
    -- Avoid duplicates at the same line
    if not vim.tbl_contains(candidates, start_line) then
      table.insert(candidates, start_line)
    end
  end

  -- Sort candidates
  table.sort(candidates)

  -- Find the appropriate jump target
  local target_line = nil
  if direction == "next" then
    for _, line in ipairs(candidates) do
      if line > current_line then
        target_line = line
        break
      end
    end
  else
    for i = #candidates, 1, -1 do
      if candidates[i] < current_line then
        target_line = candidates[i]
        break
      end
    end
  end

  -- Jump to target or fallback to paragraph motion
  if target_line then
    vim.api.nvim_win_set_cursor(0, { target_line + 1, 0 })
    vim.cmd("normal! ^") -- Move to first non-blank character
  else
    M.fallback_jump(direction)
  end
end

--- Fallback jump using paragraph motion
--- @param direction "next" | "prev"
M.fallback_jump = function(direction)
  if direction == "next" then
    vim.cmd("normal! }")
  else
    vim.cmd("normal! {")
  end
end

return M
