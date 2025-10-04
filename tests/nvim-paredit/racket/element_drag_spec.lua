local paredit = require("nvim-paredit.api")

local prepare_buffer = require("tests.nvim-paredit.utils").prepare_buffer
local expect_all = require("tests.nvim-paredit.utils").expect_all
local expect = require("tests.nvim-paredit.utils").expect

describe("racket element dragging ::", function()
  vim.api.nvim_set_option_value("filetype", "racket", {
    buf = 0,
  })

  local parser = vim.treesitter.get_parser(0)
  if not parser then
    return error("Failed to get parser for language")
  end

  it("should drag the element forwards", function()
    prepare_buffer({
      content = "(a b)",
      cursor = { 1, 1 },
    })

    paredit.drag_element_forwards()
    expect({
      content = "(b a)",
      cursor = { 1, 3 },
    })

    parser:parse()

    paredit.drag_element_forwards()
    expect({
      content = "(b a)",
      cursor = { 1, 3 },
    })
  end)

  it("should drag the element backwards", function()
    prepare_buffer({
      content = "(a b)",
      cursor = { 1, 3 },
    })

    paredit.drag_element_backwards()
    expect({
      content = "(b a)",
      cursor = { 1, 1 },
    })

    parser:parse()

    paredit.drag_element_backwards()
    expect({
      content = "(b a)",
      cursor = { 1, 1 },
    })
  end)

  it("should drag racket specific elements", function()
    expect_all(paredit.drag_element_backwards, {
      {
        "symbol",
        before_content = "(a b)",
        before_cursor = { 1, 3 },
        after_content = "(b a)",
        after_cursor = { 1, 1 },
      },
      {
        "string",
        before_content = '(a "string")',
        before_cursor = { 1, 4 },
        after_content = '("string" a)',
        after_cursor = { 1, 1 },
      },
      {
        "number",
        before_content = "(a 1)",
        before_cursor = { 1, 3 },
        after_content = "(1 a)",
        after_cursor = { 1, 1 },
      },
      {
        "vector",
        before_content = "(a #(1 2))",
        before_cursor = { 1, 3 },
        after_content = "(#(1 2) a)",
        after_cursor = { 1, 1 },
      },
      {
        "hash",
        before_content = "(a #hash((x . 1)))",
        before_cursor = { 1, 3 },
        after_content = "(#hash((x . 1)) a)",
        after_cursor = { 1, 1 },
      },
      {
        "box",
        before_content = "(a #&10)",
        before_cursor = { 1, 3 },
        after_content = "(#&10 a)",
        after_cursor = { 1, 1 },
      },
    })
  end)
end)