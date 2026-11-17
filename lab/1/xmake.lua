set_project("lab1")
set_languages("cxx17")
add_rules("mode.debug", "mode.release")
add_rules("plugin.compile_commands.autoupdate", { outputdir = "." })

add_requires("eigen 3", { system = false })

target("PointLocation")
set_kind("binary")
set_rundir(os.projectdir())
add_files("src/main.cpp")
add_packages("eigen")

for _, name in ipairs({ "basic", "clockwise", "vertex_ray" }) do
	add_tests(name, {
		runargs = { "test/" .. name .. ".in" },
		pass_output_files = "test/" .. name .. ".out",
		plain = true,
		trim_output = true,
	})
end
for _, name in ipairs({ "collinear", "repeated" }) do
	add_tests(name, { runargs = { "test/" .. name .. ".in" }, should_fail = true })
end
target_end()
