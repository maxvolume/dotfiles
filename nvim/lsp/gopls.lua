return {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  root_markers = { "go.work", "go.mod", ".git" },
  settings = {
    gopls = {
      gofumpt = false,
      staticcheck = true,
      analyses = { unusedparams = true },
      hints = { parameterNames = true, assignVariableTypes = true },
    },
  },
}
