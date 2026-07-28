vim.g.colors_name = "gruvium"

-- load / reload the colorscheme
package.loaded["gruvium.context"] = false
package.loaded["gruvium.palette"] = false
require("gruvium.context")
