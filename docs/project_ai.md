# AI    

??? note "Quick access and Contact"   
    **Icon links** to my platforms are available at the bottom of this page.     

## Technical Blog  


- :fontawesome-brands-blogger:  [My Technical Blog](https://ahyuo79.blogspot.com?m=0)    
    **Tag-based Categories, only PC (not Mobile)**   

| Information   | Tags |  
| ------------- | -----| 
| AI |  [AI-Tensorflow](https://ahyuo79.blogspot.com/search/label/AI-Tensorflow) /  [AI-Machine Deep Learning](https://ahyuo79.blogspot.com/search/label/AI-Machine%2FDeep%20Learning) / [AI-TinyML](https://ahyuo79.blogspot.com/search/label/AI-TinyML)  |      


??? tip "How to use these links"
    Click each **Tag link** to view all related posts at once.  
    All links redirect to my technical blog (Blogger), organized using **tag-based categories**   
    The blog is primarily written in Korean, with **English support available via Google Translate**.

 Go Back **[Technical-Skills->AI and Edge AI](project_technical_skills.md#ai-edge-ai)**   

<br/>

## AI-Agent with MCP   

<br>

* **Purpose**
    * **AI Agent workflow based on MCP**: AI Agents (Claude, Codex, Ollama) call local TEST tools through a **Local MCP Server**
    * Start the same tools from **VS Code (AI Agent)** or a **GitHub Issue**
    * Two CT paths for a GitHub Issue: **GitHub Actions with a Self-hosted runner**, or **Jenkins**
    * Report every Issue-based result back to the **GitHub Issue** as a comment

<br>

```mermaid
---
config:
  flowchart:
    curve: step
---
flowchart TB
    subgraph ENTRY["Test Request"]
        direction LR
        AGENT["AI Agent <br/> VS Code MCP Gateway"]
        ISSUE["GitHub Issue <br/> TEST Request, Label"]
    end

    subgraph CT["Continuous Testing"]
        direction LR
        RUNNER["GitHub Actions <br/> Self-hosted runner"]
        JENKINS["Jenkins <br/> Webhook"]
    end

    BRIDGE["Python Bridge <br/> Issue to MCP request"]

    subgraph LOCAL["Local MCP Server"]
        direction LR
        ENTRYPOINT["Entrypoint <br/> direct / runner"]
        TOOLS(["Shared TEST Tools <br/> Setup, Test, Log"])
        ENTRYPOINT --> TOOLS
    end

    RESULT["Result JSON / Log"]
    REPORT(["GitHub Issue Comment <br/> TEST Report"])

    ISSUE -->|runner| RUNNER
    ISSUE -->|direct| JENKINS
    RUNNER & JENKINS --> BRIDGE --> LOCAL
    AGENT <-->|direct / tool result| LOCAL
    LOCAL --> RESULT --> REPORT

    classDef entry fill:#1c7ed633,stroke:#1c7ed6,stroke-width:2px
    classDef result fill:#2f9e4433,stroke:#2f9e44,stroke-width:2px
    classDef focus fill:#f08c0033,stroke:#f08c00,stroke-width:3px,font-weight:bold
    class AGENT,ISSUE entry
    class RUNNER,JENKINS,BRIDGE,ENTRYPOINT,RESULT result
    class TOOLS,REPORT focus
    style ENTRY fill:#1c7ed611,stroke:#1c7ed6,stroke-dasharray:5 5
    style CT fill:#2f9e4411,stroke:#2f9e44,stroke-dasharray:5 5
    style LOCAL fill:#f08c0011,stroke:#f08c00,stroke-dasharray:5 5
```

<br>

* **Links**
    * :fontawesome-brands-git-alt: GIT: https://github.com/JeonghunLee/local-ai-agent-mcp
    * Supported Documentation: **GithubPages** Hosting only    
        * :fontawesome-solid-book: DOC: [Documentation](https://jeonghunlee.github.io/local-ai-agent-mcp/index.html)
        * :fontawesome-solid-book: DOC: [System Design](https://jeonghunlee.github.io/local-ai-agent-mcp/architecture/system-design.html)
        * :fontawesome-solid-book: DOC: [Automation Design (CI/CD/CT)](https://jeonghunlee.github.io/local-ai-agent-mcp/architecture/automation-design.html)
        * :fontawesome-solid-book: DOC: [MCP Gateway](https://jeonghunlee.github.io/local-ai-agent-mcp/mcp/mcp_gateway.html)
        * :fontawesome-solid-book: DOC: [Local MCP Server](https://jeonghunlee.github.io/local-ai-agent-mcp/mcp/mcp_server_local.html)
    * Supported Github Issues: **Github Issues and REPORTS/RESULTS (Automation)**  
        * :material-alert-circle-outline: [Github Issues (Automation)](https://github.com/JeonghunLee/local-ai-agent-mcp/issues)  

* **Scope**
    * **Local MCP Server** in Python (STDIO) with two entrypoints, **direct** and **runner**, that share one runtime and one tool catalog
    * TEST tools in three groups, **Setup, Test, and Log** (ping smoke tests now, real build, flash, and serial log tools planned)
    * **Issue-based CT**: the Issue label selects a Self-hosted runner or Jenkins
    * **CI/CD**: documentation build, deploy, and release with GitHub Actions on a GitHub-hosted runner
    * **One rule file for all AI Agents**: `AGENTS.md`, which `CLAUDE.md` only imports
    * VS Code Tasks for the documentation on **Windows and Linux**, based on a Python venv

<br>

!!! success "Technical Summary"
    - AI Agent and MCP based test automation using **Python, MCP, VS Code, GitHub Issues, GitHub Actions, Self-hosted runner, Jenkins, and MkDocs**.

<br>

## AI-driven Embedded Continuous Testing

<br>

* **Purpose**
    * **AI-driven Continuous Testing** for embedded software: unit tests, integration tests, and hardware validation in one project
    * Start the same tests from **VS Code**, an **AI Agent (local MCP)**, or **GitHub Issues / Actions**
    * Validate firmware step by step: **Mock → QEMU → HIL**, and flash only the image that passed the earlier tests
    * Review results with a **Local LLM (Ollama)**, and keep every run as a **Markdown** report and history
    * Store the results of GitHub requests in a **DB Branch**, separate from the source code
    * The next step is the [AI-driven Embedded Development Platform](#ai-driven-embedded-development-platform): build, flash, and debug on a Linux server

<br>

```mermaid
---
config:
  flowchart:
    curve: step
---
flowchart TB
    subgraph ENTRY["Test Request"]
        direction LR
        VS["VS Code / CLI <br/> Testing, Tasks"]
        MCP["AI Agent <br/> Local MCP (STDIO)"]
        GH["GitHub <br/> Issue / Actions"]
    end

    RUN["pytest CT / unittest <br/> Fixture: Interfaces + Equipment"]
    MDUT["DUT (Mock) <br/> Simulated in software"]
    EQUIP(["Test Equipment (HIL) <br/> Analog Discovery 2, FT2232H"])

    subgraph TIER["Tiered Firmware Validation"]
        direction LR
        T1["Tier 1: Host <br/> unittest, Mock HAL"]
        QEMU["Tier 1: QEMU <br/> Firmware boot"]
        HIL(["Tier 2: HIL <br/> Flash, Measure"])
        T1 -->|pass| QEMU
        QEMU -->|pass| HIL
    end

    BOARD["DUT (HIL) <br/> Real target board"]

    RES["Result JSON / Log <br/> Execution ID"]
    LLM["Local LLM (Ollama) <br/> pytest CT analysis"]
    REPORT(["Markdown Report <br/> MkDocs, Pandoc, GitHub Issue"])
    DB[("DB Branch <br/> ct-result_NNNN")]
    SITE(["GitHub Pages <br/> Test Results"])
    EVID(["Tiered Report <br/> Evidence for each stage"])

    VS & MCP & GH --> RUN
    VS --> T1
    RUN --> RES
    RUN -->|mock| MDUT
    RUN -->|hil| EQUIP
    HIL -.- BOARD
    RES --> LLM --> REPORT
    RES --> REPORT
    REPORT -->|GitHub request| DB --> SITE
    TIER --> EVID

    classDef entry fill:#1c7ed633,stroke:#1c7ed6,stroke-width:2px
    classDef result fill:#2f9e4433,stroke:#2f9e44,stroke-width:2px
    classDef focus fill:#f08c0033,stroke:#f08c00,stroke-width:3px,font-weight:bold
    class VS,MCP,GH entry
    class RUN,T1,QEMU,RES,LLM,MDUT,DB result
    class HIL,REPORT,EVID,BOARD,EQUIP,SITE focus
    style ENTRY fill:#1c7ed611,stroke:#1c7ed6,stroke-dasharray:5 5
    style TIER fill:#2f9e4411,stroke:#2f9e44,stroke-dasharray:5 5
```

<br>

* **Links**
    * :fontawesome-brands-git-alt: GIT: https://github.com/JeonghunLee/AI-driven-CI-CT
    * Supported Documentation: **GithubPages** Hosting only  
        * :fontawesome-solid-book: DOC: [Documentation](https://jeonghunlee.github.io/AI-driven-CI-CT/index.html)
        * :fontawesome-solid-book: DOC: [System Architecture](https://jeonghunlee.github.io/AI-driven-CI-CT/architecture/system-architecture.html)
        * :fontawesome-solid-book: DOC: [Architecture by Area](https://jeonghunlee.github.io/AI-driven-CI-CT/architecture/system-architecture.html#architecture-by-area)
        * :fontawesome-solid-book: DOC: [Fixtures](https://jeonghunlee.github.io/AI-driven-CI-CT/test-framework/fixtures.html)
        * :fontawesome-solid-book: DOC: [Test Equipment](https://jeonghunlee.github.io/AI-driven-CI-CT/test-framework/test-equipment.html)
        * :fontawesome-solid-book: DOC: [AI Agent and MCP](https://jeonghunlee.github.io/AI-driven-CI-CT/architecture/ai-agent-mcp.html)
        * :fontawesome-solid-book: DOC: [Mock / QEMU / HIL](https://jeonghunlee.github.io/AI-driven-CI-CT/architecture/mock-qemu-hil.html)
    * Supported Github Issues: **Github Issues and REPORTS/RESULTS (Automation)**   
        * :material-alert-circle-outline: [Github Issues (Automation)](https://github.com/JeonghunLee/AI-driven-CI-CT/issues)         
    * **TEST REPORTS/RESULTS (Automation)**   
        * :material-test-tube: [Test Results Overview (DB Branch)](https://jeonghunlee.github.io/AI-driven-CI-CT/test-results/overview.html)
        * :material-test-tube: [Group TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/groups/index.html)
        * :material-test-tube: [Pytest TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/pytest/index.html)
        * :material-test-tube: [Unittest TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/unittest/index.html)

* **Scope**
    * **pytest CT** managed by TEST ID (UART, USB, Network, FPGA, Digilent, FTDI), and function-level **unittest**
    * **Fixtures** that combine one or more TEST Interfaces and Equipment into one test set (**Mock** for all, **HIL** for the test equipment)
    * **HIL equipment check** on real devices without a target board: **Digilent Analog Discovery 2** (oscilloscope, logic analyzer, pattern and waveform generator, voltmeter, spectrum) and **FTDI FT2232H** on an ESP-Prog board (MPSSE loopback, GPIO, SPI, I2C, JTAG)
    * **Tiered firmware validation**: Host tests, QEMU boot, then optional Flash and measurement on a real board
    * HIL bench support in Tier 2: **PyVISA, Saleae Logic 2, Digilent WaveForms**, with a Device Lock, SHA-256 image check, and recovery
    * **HIL permission**: hardware tests are blocked by default for every entry point
    * **Local MCP Server** that runs only registered tests for the AI Agent
    * GitHub Actions on GitHub-hosted and **Self-hosted runners** (Mock on both, **HIL on the Self-hosted runner**)
    * Test requests by **GitHub Issue**: the result comment shows **SVG waveforms** and links to the result page
    * **Group request**: one Issue runs all checks of one equipment, such as `CT-DIGILENT-*` or `CT-FTDI-*`
    * **DB Branch** (`ct-result_NNNN`): keeps the results of GitHub requests, and the site shows them by DB Branch
    * Failure analysis with Ollama, and reports with MkDocs and Pandoc

<br>

!!! success "Technical Summary"
    - AI-driven Embedded Continuous Testing using **Python, pytest, unittest, Mock/QEMU/HIL, MCP, Ollama, VS Code, GitHub Actions, MkDocs, and Pandoc**.

!!! info "License"
    GPL-3.0.

<br>

<a id="mcp-based-linux-development-server"></a>

## AI-driven Embedded Development Platform

<br>

* **Purpose**
    * **AI Agents (Claude Code, Codex) build, flash, debug, and test real boards** on a Linux server through **MCP**
    * The next step after [AI-driven Embedded Continuous Testing](#ai-driven-embedded-continuous-testing): do what a Self-hosted runner cannot, with **Linux tools** such as perf, strace, GDB, and QEMU
    * **Work is divided**: the AI Agents command and analyze, and a **Sub Agent (Local LLM, Ollama)** does the easy work, such as CI/CD/CT, repeated tests, Git, and logs
    * **Find rare failures**: repeat a test or a pipeline, and measure how likely it fails
    * **Several boards at the same time**: every test and pipeline has a `BOARD_ID`, and the Main MCP gives each board to one job at a time
    * **Protect the hardware**: nothing is flashed without the approval of the user

<br>

```mermaid
---
config:
  flowchart:
    curve: step
---
flowchart TB
    subgraph ENTRY["Request"]
        direction LR
        AI["AI Agent <br/> Claude Code, Codex"]
        CLI["Terminal, cron"]
        GH["GitHub Issue"]
    end

    MAIN(["Main MCP <br/> Device Lock, Queue, Status"])

    subgraph WORK["Workers"]
        direction LR
        PIPE["Pipeline Runner <br/> CI / CD / CT, step by step"]
        SUBM["Sub MCPs <br/> one single job"]
        LLM["Sub Agent <br/> Local LLM (Ollama)"]
    end

    subgraph TEST["Test Framework (pytest, CT_ID, DV_ID)"]
        direction LR
        IF["Test Interface <br/> USB-UART, USB-JTAG"]
        EQ["Test Equipment <br/> AD2, FT2232H, Wi-Fi Sniffer"]
        TOOL["Test Tools, Profiler <br/> Linux, FPGA, PCB"]
        IF ~~~ EQ ~~~ TOOL
    end

    MOCK["Mock, QEMU <br/> no hardware"]
    BOARD(["HIL <br/> real ESP32, ESP32-S3"])
    REPORT["Report <br/> Failure rate, Waveforms, Logs"]
    DB[("DB Branch <br/> db_result_NN")]
    SITE(["GitHub Pages <br/> Test Results"])

    AI & CLI & GH --> MAIN
    MAIN --> PIPE & SUBM & LLM
    PIPE & SUBM & LLM --> TEST
    TEST -->|mock| MOCK
    TEST -->|hil| BOARD
    MOCK & BOARD --> REPORT
    REPORT --> DB --> SITE

    classDef entry fill:#1c7ed633,stroke:#1c7ed6,stroke-width:2px
    classDef result fill:#2f9e4433,stroke:#2f9e44,stroke-width:2px
    classDef focus fill:#f08c0033,stroke:#f08c00,stroke-width:3px,font-weight:bold
    classDef target fill:#7048e833,stroke:#7048e8,stroke-width:2px
    class AI,CLI,GH entry
    class PIPE,SUBM,LLM,REPORT,DB result
    class IF,EQ,TOOL,MOCK target
    class MAIN,BOARD,SITE focus
    style ENTRY fill:#1c7ed611,stroke:#1c7ed6,stroke-dasharray:5 5
    style WORK fill:#2f9e4411,stroke:#2f9e44,stroke-dasharray:5 5
    style TEST fill:#7048e811,stroke:#7048e8,stroke-dasharray:5 5
```

The AI Agents analyze the report and decide the next command.

<br>

* **Links**
    * :fontawesome-brands-git-alt: GIT: https://github.com/JeonghunLee/AI-driven-Embedded-Development-Platform
    * Supported Documentation: **GithubPages** Hosting only  
        * :fontawesome-solid-book: DOC: [System Architecture](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/index.html)
        * :fontawesome-solid-book: DOC: [Getting Started: Linux Server Setup](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/linux-server-setup.html)
        * :fontawesome-solid-book: DOC: [Why Linux](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/why-linux.html)
        * :fontawesome-solid-book: DOC: [Main MCP](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tools/main-mcp.html)
        * :fontawesome-solid-book: DOC: [Pipeline Runner](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tools/pipeline-runner.html)
        * :fontawesome-solid-book: DOC: [Test Equipment](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/test-framework/test-equipment.html)
        * :fontawesome-solid-book: DOC: [Test Tools](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/test-framework/test-tools.html)
        * :fontawesome-solid-book: DOC: [Profiler](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/test-framework/profilers.html)
        * :fontawesome-solid-book: DOC: [Fixtures](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/test-framework/fixtures.html)
        * :fontawesome-solid-book: DOC: [ESP32 with ESP-IDF](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tools/esp32.html)
        * :fontawesome-solid-book: DOC: [ID Structure](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/id-structure.html)
        * :fontawesome-solid-book: DOC: [Toolchains and Docker](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/toolchains.html)
        * :fontawesome-solid-book: DOC: [Code Modification](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/code-modification.html)
        * :fontawesome-solid-book: DOC: [Hardware Verification](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/hardware/overview.html)
        * :fontawesome-solid-book: DOC: [Source Structure](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/source-structure.html)
    * Supported Github Issues: **Github Issues and REPORTS/RESULTS (Automation)**   
        * :material-alert-circle-outline: [Github Issues (Automation)](https://github.com/JeonghunLee/AI-driven-Embedded-Development-Platform/issues)
    * **TEST REPORTS/RESULTS (Automation)**   
        * :material-test-tube: [Test Results Overview (DB Branch)](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/index.html)
        * :material-test-tube: [Pipeline Results](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/pipeline-results.html)
        * :material-test-tube: [CI/CD Results](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/ci-cd-results.html)
        * :material-test-tube: [Hardware Results](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/hardware-results.html)
        * :material-test-tube: [CT Results](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/ct-results.html)
        * :material-test-tube: [AI Logs (Local LLM, Codex)](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/ai-logs.html)
        * :material-test-tube: [Remote Server: Server-JH](https://jeonghunlee.github.io/AI-driven-Embedded-Development-Platform/tests/Server-JH/server.html)

* **Scope**
    * **Main MCP** through **SSH + STDIO**: one entry point with a Device Lock, a queue, and the status of every **Sub MCP**
    * **Pipeline Runner**: Build, Flash, and Test in a fixed order, also repeated, with the **failure rate** in the report
    * **One ID for each work**: `CI_ID` (build), `CD_ID` (flash), `CT_ID` (board test), `DV_ID` (design test), `PIPELINE_ID` (all together), and `RUN_ID` for each start
    * **Names that explain themselves**: `PL-ESP32_S3-CI-CD-CT-MULTI-Full-001` names the board, the stages, the kind of tests, and the purpose
    * **Builds in Docker**: one image for ARM, one for the ESP32 series, and one with the host tools
    * **From a failure to its fix**: `BUG_ID` with the analysis, `PATCH_ID` with the change, approval of the user, then the same test again
    * **Hardware design**: each version of a board has an `HW_ID`, and its schematic, layout, and simulation are checked
    * **Test Interface**: USB-UART and USB-JTAG of a real **ESP32** and a real **ESP32-S3**
    * **Test Equipment**: **Digilent Analog Discovery 2**, **FTDI FT2232H**, and an own [WIFI Sniffer (ESP32-S3)](project_esp_series.md#wifi-sniffer-esp32-s3)
    * **Test Tools**: GDB, strace, ltrace, Valgrind, tcpdump, FPGA simulation (Icarus Verilog, cocotb), and PCB checks (**KiCad, ngspice, Gerbv**)
    * **Profiler**: perf, callgrind, gprof, uftrace, iperf3, systemd-analyze, and the FreeRTOS task statistics
    * **Virtual boards** with QEMU: Cortex-M3, ESP32, and ARM64 Linux, with Crash Dump analysis
    * **Fixtures** for custom tests that combine two or more functions, such as a wave generator and an oscilloscope
    * Test requests by **GitHub Issue**, and results with **explained waveforms**, test logs, and **AI Logs** in a **DB Branch**
    * GitHub Actions CI, Release, and documentation

<br>

!!! success "Technical Summary"
    - AI Agent based embedded development and test on a Linux server using **Python, MCP, SSH, pytest, Mock/QEMU/HIL, ESP-IDF, Docker, OpenOCD, GDB, perf, Ollama, GitHub Actions, and MkDocs**.

!!! info "License"
    GPL-3.0. The WIFI Sniffer has its own license, Apache-2.0.

<br>
