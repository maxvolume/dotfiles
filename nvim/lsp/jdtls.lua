-- Uses the `jdtls` wrapper script (brew install jdtls).
-- jdtls itself needs Java 21+, so it runs on a private JDK (Homebrew's
-- keg-only openjdk on macOS, /usr/lib/jvm on Arch). Your projects still build/run against the
-- SDKMAN JDKs declared in `runtimes` below.
-- JDK (21+) used only to run jdtls itself.
local jdtls_jdk = "/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home" -- macOS (brew)
if not vim.uv.fs_stat(jdtls_jdk) then
  -- Linux/Arch: newest /usr/lib/jvm/java-NN-openjdk with NN >= 21
  local best = 0
  jdtls_jdk = nil
  for _, dir in ipairs(vim.fn.glob("/usr/lib/jvm/java-*-openjdk", false, true)) do
    local v = tonumber(dir:match("java%-(%d+)%-openjdk"))
    if v and v >= 21 and v > best then best, jdtls_jdk = v, dir end
  end
end
local sdkman = vim.env.SDKMAN_DIR or (vim.env.HOME .. "/.sdkman")

-- Register each installed SDKMAN JDK, e.g. 11.0.32.1+1-tem -> JavaSE-11
local runtimes = {}
for _, dir in ipairs(vim.fn.glob(sdkman .. "/candidates/java/*", false, true)) do
  local name = vim.fn.fnamemodify(dir, ":t")
  local major = name:match("^1%.(%d+)") or name:match("^(%d+)")
  if name ~= "current" and major then
    table.insert(runtimes, { name = "JavaSE-" .. (major == "8" and "1.8" or major), path = dir })
  end
end

return {
  cmd = function(dispatchers, config)
    local root = config.root_dir or vim.fn.getcwd()
    local data = vim.fn.stdpath("cache") .. "/jdtls/" .. vim.fn.fnamemodify(root, ":t")
    return vim.lsp.rpc.start({ "jdtls", "-data", data }, dispatchers, {
      cwd = root,
      env = jdtls_jdk and { JAVA_HOME = jdtls_jdk } or nil,
    })
  end,
  filetypes = { "java" },
  root_markers = { "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", "gradlew", "mvnw", ".git" },
  settings = {
    java = {
      configuration = { runtimes = runtimes },
      completion = {postfix = {enabled = false}},
    },
  },
}
