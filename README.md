eBPF Profiler for AI Inference Workloads

This is an eBPF-based profiling framework built in C to study how AI inference workloads (like LLMs) behave at the OS level on Linux. The project focuses on kernel-space telemetry collection, runtime phase detection, and low-overhead instrumentation, with the goal of feeding this data into a reinforcement learning based CPU scheduler.

Implemented Features:

Telemetry Collection

•	eBPF program setup and build pipeline

•	Makefile-based build system for kernel-space and userspace components

Kernel-Space Instrumentation (in progress)

•	Attaching probes to scheduler tracepoints

•	Collecting CPU cycle and scheduling event data

•	Hooking into hardware performance counters (cache, memory bandwidth)

Userspace Aggregation (planned)
•	BPF ring buffer based data transfer to userspace

•	Structuring collected telemetry into a usable stream


Tech Stack:

•	C Programming Language

•	eBPF (BPF/libbpf)

•	Linux Kernel Tracepoints and perf_events

•	Makefile-based build system

•	Python


•	Command-Line Interface (CLI)

This project was built to understand:

•	Internal workings of eBPF and kernel-space instrumentation

•	How AI inference workloads behave at the OS/scheduler level

•	Low-overhead telemetry collection techniques

Planned Features:

•	Full kernel-space probe set (CPU cycles, memory bandwidth, cache events)
•	Userspace collector and data aggregation pipeline
•	Structured telemetry output for downstream RL training

