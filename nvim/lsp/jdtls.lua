-- Uses the `jdtls` wrapper script (brew install jdtls).
-- jdtls itself needs Java 21+, so it runs on Homebrew's keg-only openjdk
-- (private to this process). Your projects still build/run against the
-- SDKMAN JDKs declared in `runtimes` below.
local brew_jdk = "/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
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
      env = { JAVA_HOME = brew_jdk },
    })
  end,
  filetypes = { "java" },
  root_markers = { "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", "gradlew", "mvnw", ".git" },
  settings = {
    java = {
      configuration = { runtimes = runtimes },
    },
  },
}
