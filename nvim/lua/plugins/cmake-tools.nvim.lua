return {
	"Civitasv/cmake-tools.nvim",
	keys = {
		{ "<leader>cmb", "<cmd>CMakeBuild<CR>" },
		{ "<leader>cmg", "<cmd>CMakeGenerate<CR>" },
		{ "<leader>cmsbty", "<cmd>CMakeSelectBuildType<CR>" },
		{ "<leader>cmsbta", "<cmd>CMakeSelectBuildTarget<CR>" },
		{ "<leader>cmsbp", "<cmd>CMakeSelectBuildPreset<CR>" },
		{ "<leader>cmslt", "<cmd>CMakeSelectLaunchTarget<CR>" },
		{ "<leader>cmr", "<cmd>CMakeRun<CR>" },
		{ "<leader>cmd", "<cmd>CMakeDebug<CR>" },
	},
	opts = {
		cmake_use_preset = true,
		cmake_regenerate_on_save = true,
		cmake_generate_options = { "-G Ninja", "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON" },
		cmake_build_options = { "-j", "--parallel" },
		cmake_build_directory = "build/${variant:buildType}",
		cmake_dap_configuration = {
			name = "cpp",
			type = "cppdbg",
			request = "launch",
			stopOnEntry = false,
			runInTerminal = true,
			console = "integratedTerminal"
		},
		cmake_runner = {
			name = "toggleterm",
			opts = {
				prefix = { "mangohud" }
			}
		}
	}
}
