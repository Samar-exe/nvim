return {
	"mfussenegger/nvim-jdtls",
	dependencies = {
		"mfussenegger/nvim-dap",
	},
	ft = { "java", "jsp" },
	config = function()
		local function setup_jdtls()
			local jdtls = require("jdtls")
			-- Get the Mason path
			local mason_path = vim.fn.glob(vim.fn.stdpath("data") .. "/mason/")
			local jdtls_path = mason_path .. "packages/jdtls"
			local java_debug_path = mason_path .. "packages/java-debug-adapter"
			local java_test_path = mason_path .. "packages/java-test"
			-- Get system info
			local system = vim.fn.has("mac") == 1 and "mac" or vim.fn.has("unix") == 1 and "linux" or "win"
			local config_path = jdtls_path .. "/config_" .. system
			-- Workspace path
			local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
			local workspace_dir = vim.fn.stdpath("data") .. "/workspace/" .. project_name
			-- Get bundles for debugging and testing
			local bundles = {}
			-- Java Debug bundles
			vim.list_extend(
				bundles,
				vim.split(
					vim.fn.glob(java_debug_path .. "/extension/server/com.microsoft.java.debug.plugin-*.jar"),
					"\n"
				)
			)
			-- Java Test bundles
			vim.list_extend(bundles, vim.split(vim.fn.glob(java_test_path .. "/extension/server/*.jar"), "\n"))
			-- Root directory detection
			local root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" })
			-- Configuration
			local config = {
				cmd = {
					"java",
					"-Declipse.application=org.eclipse.jdt.ls.core.id1",
					"-Dosgi.bundles.defaultStartLevel=4",
					"-Declipse.product=org.eclipse.jdt.ls.core.product",
					"-Dlog.protocol=true",
					"-Dlog.level=ALL",
					"-Xms1g",
					"--add-modules=ALL-SYSTEM",
					"--add-opens",
					"java.base/java.util=ALL-UNNAMED",
					"--add-opens",
					"java.base/java.lang=ALL-UNNAMED",
					"-jar",
					vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"),
					"-configuration",
					config_path,
					"-data",
					workspace_dir,
				},
				root_dir = root_dir,

				-- Java settings
				settings = {
					java = {
						eclipse = {
							downloadSources = true,
						},
						configuration = {
							updateBuildConfiguration = "interactive",
						},
						maven = {
							downloadSources = true,
						},
						implementationsCodeLens = {
							enabled = true,
						},
						referencesCodeLens = {
							enabled = true,
						},
						references = {
							includeDecompiledSources = true,
						},
						inlayHints = {
							parameterNames = {
								enabled = "all", -- literals, all, none
							},
						},
						format = {
							enabled = true,
						},
						web = {
							turnOffJavaValidationForJspFiles = false,
						},
					},
					signatureHelp = { enabled = true },
					completion = {
						favoriteStaticMembers = {
							"org.hamcrest.MatcherAssert.assertThat",
							"org.hamcrest.Matchers.*",
							"org.hamcrest.CoreMatchers.*",
							"org.junit.jupiter.api.Assertions.*",
							"java.util.Objects.requireNonNull",
							"java.util.Objects.requireNonNullElse",
							"org.mockito.Mockito.*",
						},
					},
					contentProvider = { preferred = "fernflower" },
					extendedClientCapabilities = jdtls.extendedClientCapabilities,
					sources = {
						organizeImports = {
							starThreshold = 9999,
							staticStarThreshold = 9999,
						},
					},
					codeGeneration = {
						toString = {
							template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
						},
						useBlocks = true,
					},
				},

				-- Initialization options
				init_options = {
					bundles = bundles,
				},

				-- Capabilities
				capabilities = require("cmp_nvim_lsp").default_capabilities(),

				-- On attach function
				on_attach = function(client, bufnr)
					-- Use your existing on_attach from utils/lsp.lua
					require("utils.lsp").on_attach(client, bufnr)

					-- JDTLS specific commands
					local opts = { buffer = bufnr, noremap = true, silent = true }

					-- Helper function for keymaps
					local function map(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
					end

					-- JDTLS specific keymaps
					map("n", "<leader>jo", "<cmd>lua require'jdtls'.organize_imports()<CR>", "Java: Organize imports")
					map("n", "<leader>jv", "<cmd>lua require'jdtls'.extract_variable()<CR>", "Java: Extract variable")
					map(
						"v",
						"<leader>jv",
						"<ESC><cmd>lua require'jdtls'.extract_variable(true)<CR>",
						"Java: Extract variable"
					)
					map("n", "<leader>jc", "<cmd>lua require'jdtls'.extract_constant()<CR>", "Java: Extract constant")
					map(
						"v",
						"<leader>jc",
						"<ESC><cmd>lua require'jdtls'.extract_constant(true)<CR>",
						"Java: Extract constant"
					)
					map(
						"v",
						"<leader>jm",
						"<ESC><cmd>lua require'jdtls'.extract_method(true)<CR>",
						"Java: Extract method"
					)
					map("n", "<leader>ju", "<cmd>JdtUpdateConfig<CR>", "Java: Update config")

					-- DAP setup for Java
					jdtls.setup_dap({ hotcodereplace = "auto" })
					require("jdtls.dap").setup_dap_main_class_configs()
				end,
			}

			-- Start JDTLS
			jdtls.start_or_attach(config)
		end

		-- Setup autocommand to start JDTLS for Java files
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "java",
			callback = setup_jdtls,
		})
	end,
}
