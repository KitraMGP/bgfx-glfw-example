# 项目目录结构
SRC_DIR = src
SHADER_DIR = shaders
BUILD_DIR = build
BGFX_DIR = bgfx
BX_DIR = bx
BIMG_DIR = bimg

# 编译器
CXX = g++
CXXFLAGS = -w -std=c++23 -DNDEBUG -DBX_CONFIG_DEBUG=0

# 头文件路径
INCLUDE_FLAGS = -I./$(BGFX_DIR)/include -I./$(BX_DIR)/include -I./$(BIMG_DIR)/include

# 链接库
LDFLAGS = -L./$(BGFX_DIR)/.build/linux64_gcc/bin -lglfw -lX11 -ldl -lpthread -lrt
LDLIBS = ./$(BGFX_DIR)/.build/linux64_gcc/bin/libbgfxRelease.a \
         ./$(BGFX_DIR)/.build/linux64_gcc/bin/libbimgRelease.a \
         ./$(BGFX_DIR)/.build/linux64_gcc/bin/libbxRelease.a

# 着色器编译器
SHADERC = ./$(BGFX_DIR)/.build/linux64_gcc/bin/shadercRelease

# 目标文件
TARGET = $(BUILD_DIR)/main
SHADER_SRC = $(SHADER_DIR)/v_simple.sc $(SHADER_DIR)/f_simple.sc $(SHADER_DIR)/varying.def.sc
SHADER_BIN = $(SHADER_DIR)/v_simple.bin $(SHADER_DIR)/f_simple.bin

# 默认目标
all: $(TARGET)

# 创建构建目录
$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

# 编译主程序
$(TARGET): $(SRC_DIR)/main.cpp $(SHADER_BIN) | $(BUILD_DIR)
	@echo "Linking $@..."
	$(CXX) $< -o $@ $(CXXFLAGS) $(INCLUDE_FLAGS) $(LDFLAGS) $(LDLIBS)
	@echo "Build complete: $@"

# 编译着色器 (Vulkan SPIR-V)
$(SHADER_DIR)/v_simple.bin: $(SHADER_DIR)/v_simple.sc $(SHADER_DIR)/varying.def.sc
	@echo "Compiling vertex shader..."
	$(SHADERC) -f $(SHADER_DIR)/v_simple.sc \
	           -o $(SHADER_DIR)/v_simple.bin \
	           --platform linux \
	           --type vertex \
	           -p spirv \
	           -i ./$(BGFX_DIR)/src \
	           -i ./$(BGFX_DIR)/examples/common \
	           --varyingdef $(SHADER_DIR)/varying.def.sc

$(SHADER_DIR)/f_simple.bin: $(SHADER_DIR)/f_simple.sc $(SHADER_DIR)/varying.def.sc
	@echo "Compiling fragment shader..."
	$(SHADERC) -f $(SHADER_DIR)/f_simple.sc \
	           -o $(SHADER_DIR)/f_simple.bin \
	           --platform linux \
	           --type fragment \
	           -p spirv \
	           -i ./$(BGFX_DIR)/src \
	           -i ./$(BGFX_DIR)/examples/common \
	           --varyingdef $(SHADER_DIR)/varying.def.sc

# 清理构建产物
clean:
	@echo "Cleaning build artifacts..."
	rm -rf $(BUILD_DIR)
	rm -f $(SHADER_DIR)/*.bin
	@echo "Clean complete"

# 清理所有（包括依赖库的构建）
distclean: clean
	@echo "Cleaning all build artifacts..."
	rm -rf $(BGFX_DIR)/.build
	@echo "Distclean complete"

# 运行程序
run: $(TARGET)
	@echo "Running $(TARGET)..."
	$(TARGET)

# 帮助信息
help:
	@echo "BGFX Tutorial Makefile"
	@echo ""
	@echo "Available targets:"
	@echo "  all        - Build the project (default)"
	@echo "  clean      - Remove build artifacts"
	@echo "  distclean  - Remove all build files including dependencies"
	@echo "  run        - Build and run the program"
	@echo "  help       - Show this help message"
	@echo ""
	@echo "Project structure:"
	@echo "  src/       - Source code"
	@echo "  shaders/   - Shader files (.sc source, .bin compiled)"
	@echo "  build/     - Build output directory"

.PHONY: all clean distclean run help
