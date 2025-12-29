# 変数定義
CROSS_COMPILE = aarch64-linux-gnu-
CC            = $(CROSS_COMPILE)gcc
QEMU          = qemu-aarch64-static
SYSROOT       = /usr/aarch64-linux-gnu

# ターゲット名
TARGET = hello-arm
SRCS   = src/hello.c

# コンパイルフラグ
CFLAGS = -Wall -O2

# デフォルトのターゲット
all: $(TARGET)

# リンクとコンパイル
$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $@ $^

# 実行
run: $(TARGET)
	$(QEMU) -L $(SYSROOT) ./$(TARGET)

# 掃除
clean:
	rm -f $(TARGET)

.PHONY: all run clean