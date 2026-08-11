vim.g.colors_name = "gruvium"

-- load / reload the colorscheme
package.loaded["gruvium.mappings"] = false
package.loaded["gruvium.features"] = false
package.loaded["gruvium.framework.highlight"] = false

require("gruvium.mappings")
require("gruvium.features")

-- apply the highlights.
require("gruvium.framework.highlight").Apply()
