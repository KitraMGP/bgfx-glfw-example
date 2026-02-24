# BGFX Tutorial - GLFW + Vulkan

简单的 BGFX 图形渲染教程，使用 GLFW 窗口和 Vulkan 渲染彩色四边形。

[![License](https://img.shields.io/badge/license-BSD%202--Clause-blue.svg)](LICENSE)

## 特性

- 🎨 BGFX 跨平台渲染引擎
- 🚀 Vulkan 渲染后端
- 🪟 GLFW (支持 Wayland/X11)
- 📦 清晰的项目结构

## 快速开始

### 安装依赖

**Arch Linux:**

```bash
sudo pacman -S glfw vulkan-headers gcc make
```

**Ubuntu/Debian:**

```bash
sudo apt install libglfw3-dev vulkan-sdk build-essential
```

### 构建

```bash
# 初始化子模块
git submodule update --init --recursive

# 编译依赖库 (需先执行)
cd bgfx
make -j$(nproc) linux-gcc-release64

# 构建项目
make

# 运行
make run
```

## 项目结构

```
src/       - 源代码
shaders/   - Shader 文件
build/     - 构建输出
Makefile   - 构建脚本
```

## 构建命令

| 命令 | 说明 |
|------|------|
| `make` | 构建项目 |
| `make clean` | 清理产物 |
| `make run` | 构建并运行 |

## 切换渲染器

**切换到 OpenGL:**

1. 编辑 `src/main.cpp:88`:
   ```cpp
   init.type = bgfx::RendererType::OpenGL;
   ```

2. 编辑 `Makefile:31,35`:
   ```makefile
   -p 120  # 替换 -p spirv
   ```

3. 重新构建:
   ```bash
   make clean && make
   ```

## 渲染后端支持

| 后端 | Shader Profile |
|------|----------------|
| Vulkan | `spirv` |
| OpenGL | `120` / `330` |
| OpenGL ES | `300_es` |

## 故障排除

**找不到 GLFW 头文件**

```bash
sudo pacman -S glfw  # Arch
sudo apt install libglfw3-dev  # Ubuntu
```

**Vulkan 初始化失败**

检查 Vulkan 支持: `vulkaninfo`

**Shader 编译失败**

确保 Makefile 中的 shader profile 与渲染器匹配

## 资源

- [BGFX 文档](https://bkaradzic.github.io/bgfx/)
- [BGFX GitHub](https://github.com/bkaradzic/bgfx)
- [Vulkan 教程](https://vulkan-tutorial.com/)

## 许可证

BSD 2-Clause License
