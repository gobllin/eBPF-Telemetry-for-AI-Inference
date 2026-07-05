# Makefile for AI Telemetry Tracker
# Builds the eBPF program, generates the skeleton, and links the userspace app.

APP = telemetry
BPF_OBJ = $(APP).bpf.o
SKEL_H = $(APP).skel.h

# Compiler Flags
CFLAGS = -g -O2 -Wall
BPF_CFLAGS = -g -O2 -target bpf -D__TARGET_ARCH_x86

# Linked Libraries
LIBS = -lbpf -lelf

# Declare non-file targets to prevent conflicts with local files
.PHONY: all clean vmlinux

all: $(APP)


# Compilation Pipeline:

# Step 1: Generate Kernel Data Structures/type header
# Dumps the BTF (BPF Type Format) from the currently running kernel.
# This ensures the eBPF probe's memory layout perfectly matches the host system.
vmlinux.h:
	bpftool btf dump file /sys/kernel/btf/vmlinux format c > vmlinux.h

# Step 2: Compile the eBPF Kernel Probe
# Compiles the restricted C code into BPF bytecode. 
# Explicitly depends on the generated vmlinux.h and our shared memory contract.
$(BPF_OBJ): $(APP).bpf.c telemetry.h vmlinux.h
	clang $(BPF_CFLAGS) -c $(APP).bpf.c -o $@

# Step 3: Generate the BPF Skeleton
# Wraps the compiled BPF bytecode into a standard C header file.
# This allows the userspace daemon to embed and load the kernel code directly.
$(SKEL_H): $(BPF_OBJ)
	bpftool gen skeleton $(BPF_OBJ) > $(SKEL_H)

# Step 4: Compile the Userspace Daemon
# Compiles the standard Ring-3 application, linking the libbpf loader and 
# the generated skeleton to manage the ring buffer.
$(APP): $(APP).c $(SKEL_H) telemetry.h
	clang $(CFLAGS) $(APP).c -o $(APP) $(LIBS)

# clean generated files
clean:
	rm -f $(APP) $(BPF_OBJ) $(SKEL_H) raw_events.csv vmlinux.h