return {
    cmd = {
        "clangd",
        "--header-insertion=iwyu",
        "--clang-tidy",
        "--enable-config",
        "--log=error",
    }
}
