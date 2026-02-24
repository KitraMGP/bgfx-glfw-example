# CLAUDE.md - 项目上下文

## 项目概述

BGFX 图形渲染教程项目 - 使用 GLFW + Vulkan 渲染彩色四边形。

**技术栈**:
- 渲染引擎: BGFX
- 渲染后端: Vulkan
- 窗口系统: GLFW (自动检测 Wayland/X11)
- 语言: C++23
- 构建: Makefile

## 项目结构

```
bgfx-test/
├── src/           # 源代码
│   └── main.cpp
├── shaders/       # Shader 文件 (.sc 源码, .bin 编译后)
├── build/         # 构建输出
├── Makefile       # 构建脚本
├── bgfx/          # BGFX 库 (submodule)
├── bx/            # BX 基础库 (submodule)
└── bimg/          # BIMG 图像库 (submodule)
```

## 关键技术点

### 渲染器类型
- 当前: `bgfx::RendererType::Vulkan` (src/main.cpp:88)
- Shader profile: `spirv` (Makefile:31,35)

### 窗口后端检测 (src/main.cpp:94-108)
```cpp
// Wayland 优先
if (glfwGetWaylandDisplay() != nullptr) {
    init.platformData.type = bgfx::NativeWindowHandleType::Wayland;
    ...
}
// X11 回退
else if (glfwGetX11Display() != nullptr) {
    init.platformData.type = bgfx::NativeWindowHandleType::Default;
    ...
}
```

### 顶点格式
```cpp
struct PosColorVertex {
  float m_x, m_y, m_z;      // 位置
  uint32_t m_abgr;          // 颜色 (ABGR)
  static bgfx::VertexLayout ms_decl;
};
```

## 构建命令

```bash
make          # 构建
make clean    # 清理
make run      # 构建并运行
make help     # 帮助
```

## 常见问题

| 问题 | 解决方案 |
|------|---------|
| `VertexDecl` 未定义 | 改用 `VertexLayout` |
| `BX_CONFIG_DEBUG` 未定义 | 添加 `-DNDEBUG -DBX_CONFIG_DEBUG=0` |
| 链接错误 `bx::*` | 链接 `libbgfxRelease.a libbimgRelease.a libbxRelease.a` |
| EGL surface 失败 | 检查 `platformData.type` 设置 |

## 切换渲染器

1. 修改 `src/main.cpp:88` - `init.type`
2. 修改 `Makefile:31,35` - shader profile
   - Vulkan: `spirv`
   - OpenGL: `120` 或 `330`
3. `make clean && make`
