return
{
	"Civitasv/cmake-tools.nvim",
	keys =
	{
		{ "<leader>cb", "<cmd>CMakeBuild<CR>" },
		{ "<leader>cg", "<cmd>CMakeGenerate<CR>" },
		{ "<leader>csbty", "<cmd>CMakeSelectBuildType<CR>" },
		{ "<leader>csbta", "<cmd>CMakeSelectBuildTarget<CR>" },
		{ "<leader>csbp", "<cmd>CMakeSelectBuildPreset<CR>" },
		{ "<leader>cslt", "<cmd>CMakeSelectLaunchTarget<CR>" },
		{ "<leader>cr", "<cmd>CMakeRun<CR>" },
		{ "<leader>cd", "<cmd>CMakeDebug<CR>" }
	},
	opts =
	{
		cmake_use_preset = true,
		cmake_regenerate_on_save = true,
		cmake_generate_options = { "-G Ninja", "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON" },
		cmake_build_options = { "-j", "--parallel" },
		cmake_build_directory = "build/${variant:buildType}",
		cmake_dap_configuration =
		{
			name = "cpp",
			type = "codelldb",
			request = "launch",
			stopOnEntry = false,
			runInTerminal = true,
			console = "integratedTerminal"
		}
	}
}
