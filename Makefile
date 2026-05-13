# Makefile for building edlink on macOS (and other Unix-like systems)
# 
# The original .csproj is designed for MSBuild on Windows/Mono.
# On macOS with Apple Silicon, Mono's msbuild hangs because it tries to
# execute Windows PE compiler binaries (csc.exe) directly without going
# through the mono runtime. This Makefile works around that by using the
# Mono C# compiler (mcs) directly.
#
# Prerequisites:
#   - Mono runtime (includes mcs): https://www.mono-project.com/download/stable/
#
# Usage:
#   make          - Build release version
#   make debug    - Build debug version
#   make clean    - Remove build artifacts

SHELL := /bin/bash
SRCDIR := edlink
OUTDIR := build

# All C# source files from the original .csproj
SOURCES := \
	$(SRCDIR)/Cli/Cli.cs \
	$(SRCDIR)/Cli/CmdException.cs \
	$(SRCDIR)/Cli/CmdLine.cs \
	$(SRCDIR)/Cli/CliHandler.cs \
	$(SRCDIR)/Device/DeviceCmd.cs \
	$(SRCDIR)/Device/DeviceIO.cs \
	$(SRCDIR)/Device/DeviceIO_V1.cs \
	$(SRCDIR)/Device/DeviceIO_V2.cs \
	$(SRCDIR)/Device/Diagnostics.cs \
	$(SRCDIR)/Device/RtcTime.cs \
	$(SRCDIR)/DEV_ED64/DeviceCmd.cs \
	$(SRCDIR)/Cli/CliHandlerCmd.cs \
	$(SRCDIR)/Device/DeviceCmdFacotoy.cs \
	$(SRCDIR)/DEV_ED64/MenuCmd.cs \
	$(SRCDIR)/DEV_ED64/DeviceIO.cs \
	$(SRCDIR)/Device/Link.cs \
	$(SRCDIR)/DEV_ED64/MenuImage.cs \
	$(SRCDIR)/DEV_EDN8/Diagnostics.cs \
	$(SRCDIR)/DEV_GBA/DeviceCmd.cs \
	$(SRCDIR)/DEV_GBA/DeviceIO.cs \
	$(SRCDIR)/DEV_GBA/Diagnostics.cs \
	$(SRCDIR)/DEV_GBA/MenuCmd.cs \
	$(SRCDIR)/DEV_GBA/MenuImage.cs \
	$(SRCDIR)/DEV_MEGA/DeviceCmd.cs \
	$(SRCDIR)/DEV_MEGA/DeviceIO.cs \
	$(SRCDIR)/DEV_MEGA/Diagnostics.cs \
	$(SRCDIR)/DEV_MEGA/MenuCmd.cs \
	$(SRCDIR)/DEV_MEGA/MenuImage.cs \
	$(SRCDIR)/DEV_MEGA/Sprite.cs \
	$(SRCDIR)/DEV_EDN8/DeviceCmd.cs \
	$(SRCDIR)/DEV_EDN8/DeviceIO.cs \
	$(SRCDIR)/DEV_EDN8/MenuCmd.cs \
	$(SRCDIR)/DEV_EDN8/MenuImage.cs \
	$(SRCDIR)/DEV_EDN8/TestMapper.cs \
	$(SRCDIR)/DEV_TED/DeviceCmd.cs \
	$(SRCDIR)/DEV_TED/DeviceIO.cs \
	$(SRCDIR)/DEV_TED/Diagnostics.cs \
	$(SRCDIR)/DEV_TED/MenuCmd.cs \
	$(SRCDIR)/DEV_TED/MenuImage.cs \
	$(SRCDIR)/Image.cs \
	$(SRCDIR)/Stdio.cs \
	$(SRCDIR)/Help.cs \
	$(SRCDIR)/NetGate.cs \
	$(SRCDIR)/NtpTime.cs \
	$(SRCDIR)/Program.cs \
	$(SRCDIR)/Properties/AssemblyInfo.cs \
	$(SRCDIR)/Tools.cs

# Assembly references matching the original .csproj
REFERENCES := \
	-r:System.dll \
	-r:System.Core.dll \
	-r:System.Drawing.dll \
	-r:System.Data.dll \
	-r:System.Net.Http.dll \
	-r:System.Xml.dll \
	-r:System.Xml.Linq.dll \
	-r:Microsoft.CSharp.dll

# Compiler
CSC := mcs

# Release build flags
RELEASE_FLAGS := -target:exe -optimize+ -warn:4 $(REFERENCES)

# Debug build flags
DEBUG_FLAGS := -target:exe -debug+ -optimize- -define:DEBUG -define:TRACE -warn:4 $(REFERENCES)

# Default target
.PHONY: all release debug clean help

all: release

release: $(OUTDIR)/edlink.exe

debug: $(OUTDIR)/edlink-debug.exe

$(OUTDIR):
	@mkdir -p $(OUTDIR)

$(OUTDIR)/edlink.exe: $(SOURCES) | $(OUTDIR)
	@echo "Building release: $@"
	$(CSC) $(RELEASE_FLAGS) -out:$@ $(SOURCES)
	@echo "Build complete. Run with: mono $@"

$(OUTDIR)/edlink-debug.exe: $(SOURCES) | $(OUTDIR)
	@echo "Building debug: $@"
	$(CSC) $(DEBUG_FLAGS) -out:$@ $(SOURCES)
	@echo "Build complete. Run with: mono $@"

clean:
	@rm -rf $(OUTDIR)
	@echo "Build artifacts removed."

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  make        - Build release version (default)"
	@echo "  make debug  - Build debug version"
	@echo "  make clean  - Remove build artifacts"
	@echo "  make help   - Show this help message"
	@echo ""
	@echo "Run the built binary:"
	@echo "  mono $(OUTDIR)/edlink.exe"
