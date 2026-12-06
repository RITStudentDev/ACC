#pragma once
#include <string>
#include <cstdlib>

inline std::string control_socket_path(){
    const char* env = std::getenv("ACC_SOCKET");
    if (env && *env) return env;
    if (geteuid() == 0) return "/run/acc.sock";
    const char* xdg = std::getenv("XDG_RUNTIME_DIR");
    if (xdg && *xdg) return std::string(xdg) + "/acc.sock";
    return "/tmp/acc-" + std::to_string(geteuid()) + ".sock";
}