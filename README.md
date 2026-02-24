# BGFX Example - GLFW + Vulkan

简单的 BGFX 图形渲染示例，使用 GLFW 窗口和 Vulkan 渲染彩色四边形。

[![License](https://img.shields.io/badge/license-BSD%202--Clause-blue.svg)](LICENSE)

本示例的代码实际上参照了一篇现有的较为过时的教程，并对教程中的代码进行了很多修改以适配最新版本。[教程原文](https://www.sandeepnambiar.com/getting-started-with-bgfx/)

## 特性

- BGFX 跨平台渲染引擎
- Vulkan 渲染后端
- GLFW (支持 Wayland/X11)
- 清晰的项目结构

## 快速开始

### 安装依赖

**Arch Linux:**

```bash
sudo pacman -S glfw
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

2. 编辑 `Makefile`中"编译着色器"部分的命令参数:
   ```makefile
   -p 120  # 替换 -p spirv
   ```

3. 重新构建:
   ```bash
   make clean && make
   ```

## 资源

- [BGFX 文档](https://bkaradzic.github.io/bgfx/)
- [BGFX GitHub](https://github.com/bkaradzic/bgfx)

## 许可证

BSD 2-Clause License

## 贡献

若你发现该示例有可以改进的地方，请随时发送 Issue 或者 Pull Request！
