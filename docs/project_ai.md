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
    * AI Agent workflow based on MCP   
    * Connect Claude, Codex, Ollama, and GitHub operations through MCP   
    * Support MCP-based local execution 
    * Support [Devops CI/CD/CT automation](https://jeonghunlee.github.io/local-ai-agent-mcp/architecture/automation-design.html)   
        * **Github-based CT: Github Issue, GitHub Actions, and Self-hosted runner.**    
        * Jenkins-based CT: Github Issue webhook and direct Local MCP execution.
        * Github-based CI/CD: GitHub Actions on a GitHub-hosted runner for documentation build, deploy, and release.
<br>

* **Links**
    * :fontawesome-brands-git-alt: GIT: https://github.com/JeonghunLee/local-ai-agent-mcp
    * Supported Documentation: **GithubPages** Hosting only    
        * :fontawesome-solid-book: DOC: [Documentation](project_documentation.md#github-pages-projects) 
    * Supported Github Issues: **Github Issues and REPORTS/RESULTS (Automation)**  
        * :material-alert-circle-outline: [Github Issues (Automation)](https://github.com/JeonghunLee/local-ai-agent-mcp/issues)  
 



* **Scope**
    * AI Agent usage
    * MCP Tool integration
    * GitHub automation
    * Local TEST execution
    * CI/CD/CT workflow

<br>


!!! success "Technical Summary"
    - AI-based CI/CD/CT automation for code generation, review, testing, and deployment..


<br>

## AI-driven Embedded Continuous Testing

<br>

* **Purpose**
    * **AI-driven Continuous Testing** for embedded software: unit tests, integration tests, and hardware validation in one project
    * Start the same tests from **VS Code**, an **AI Agent (local MCP)**, or **GitHub Issues / Actions**
    * Validate firmware step by step: **Mock → QEMU → HIL**, and flash only the image that passed the earlier tests
    * Review results with a **Local LLM (Ollama)**, and keep every run as a **Markdown** report and history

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
    EVID(["Tiered Report <br/> Evidence for each stage"])

    VS & MCP & GH --> RUN
    VS --> T1
    RUN --> RES
    RUN -->|mock| MDUT
    HIL -.- BOARD
    RES --> LLM --> REPORT
    RES --> REPORT
    TIER --> EVID

    classDef entry fill:#1c7ed633,stroke:#1c7ed6,stroke-width:2px
    classDef result fill:#2f9e4433,stroke:#2f9e44,stroke-width:2px
    classDef focus fill:#f08c0033,stroke:#f08c00,stroke-width:3px,font-weight:bold
    class VS,MCP,GH entry
    class RUN,T1,QEMU,RES,LLM,MDUT result
    class HIL,REPORT,EVID,BOARD focus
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
        * :fontawesome-solid-book: DOC: [AI Agent and MCP](https://jeonghunlee.github.io/AI-driven-CI-CT/architecture/ai-agent-mcp.html)
        * :fontawesome-solid-book: DOC: [Mock / QEMU / HIL](https://jeonghunlee.github.io/AI-driven-CI-CT/architecture/mock-qemu-hil.html)
    * Supported Github Issues: **Github Issues and REPORTS/RESULTS (Automation)**   
        * :material-alert-circle-outline: [Github Issues (Automation)](https://github.com/JeonghunLee/AI-driven-CI-CT/issues)         
    * **TEST REPORTS/RESULTS (Automation)**   
        * :material-test-tube: [Pytest TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/pytest/index.html)
        * :material-test-tube: [Unittest TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/unittest/index.html)

* **Scope**
    * **pytest CT** managed by TEST ID (UART, USB, Network), and function-level **unittest**
    * **Fixtures** that combine one or more TEST Interfaces and Equipment into one test set (**Mock** now, HIL fixtures planned)
    * **Tiered firmware validation**: Host tests, QEMU boot, then optional Flash and measurement on a real board
    * HIL bench support in Tier 2: **PyVISA, Saleae Logic 2, Digilent WaveForms**, with a Device Lock, SHA-256 image check, and recovery
    * **HIL permission**: hardware tests are blocked by default for every entry point
    * **Local MCP Server** that runs only registered tests for the AI Agent
    * GitHub Actions on GitHub-hosted and **Self-hosted runners** (Mock now, HIL on Self-hosted runners planned)
    * Failure analysis with Ollama, and reports with MkDocs and Pandoc

<br>

!!! success "Technical Summary"
    - AI-driven Embedded Continuous Testing using **Python, pytest, unittest, Mock/QEMU/HIL, MCP, Ollama, VS Code, GitHub Actions, MkDocs, and Pandoc**.

<br>

## MCP-based Linux Development Server

<br>

* **Purpose**
    * **Parallel AI Agent development** for embedded systems on one Linux server
    * Several AI Agents (Claude Code, Codex) work at the same time, on different tasks or as independent reviewers
    * Agents do not disturb each other: **Git Worktree** for the source, and the Sub Agent uses a **Device Lock** for each board
    * Agents do not wait for easy work: a **Sub Agent (Local LLM, Ollama)** runs CI/CD/CT, repeated tests, Git, and logs from a shared **Queue (FIFO / Priority)**

<br>

```mermaid
flowchart TB
    subgraph AGENTS["AI Agents in parallel"]
        direction LR
        A1["Claude Code <br/> own Worktree"]
        A2["Codex <br/> own Worktree"]
    end

    MCP(["MCP Server <br/> SSH + STDIO"])

    subgraph SUB["Sub Agent: Local LLM (Ollama)"]
        QUEUE["Queue <br/> FIFO / Priority"]
        LOCK(["Device Lock <br/> one job per board"])
        CICD["CI / CD / CT <br/> Build, Flash, Test"]
        GIT["Git <br/> Commit, Push, PR"]
        LOG["Logs <br/> UART, /proc, /sys"]
        QUEUE --> LOCK & GIT & LOG
        LOCK --> CICD
    end

    TARGET["Embedded Target <br/> Board / QEMU"]
    REPORT(["Report <br/> Results, Failure Rate"])

    A1 & A2 -->|command| MCP
    MCP --> SUB
    CICD <--> TARGET
    CICD & GIT & LOG --> REPORT

    classDef entry fill:#1c7ed633,stroke:#1c7ed6,stroke-width:2px
    classDef result fill:#2f9e4433,stroke:#2f9e44,stroke-width:2px
    classDef focus fill:#f08c0033,stroke:#f08c00,stroke-width:3px,font-weight:bold
    classDef target fill:#7048e833,stroke:#7048e8,stroke-width:2px
    class A1,A2 entry
    class QUEUE,CICD,GIT,LOG result
    class MCP,LOCK,REPORT focus
    class TARGET target
    style AGENTS fill:#1c7ed611,stroke:#1c7ed6,stroke-dasharray:5 5
    style SUB fill:#2f9e4411,stroke:#2f9e44,stroke-dasharray:5 5
```

The AI Agents analyze the report and decide the next command.

<br>

* **Links**
    * :fontawesome-brands-git-alt: GIT: https://github.com/JeonghunLee/MCP-based-Linux-Development-Server
    * Supported Documentation: **GithubPages** Hosting only  
        * :fontawesome-solid-book: DOC: [Documentation](https://jeonghunlee.github.io/MCP-based-Linux-Development-Server/index.html)
        * :fontawesome-solid-book: DOC: [System Architecture](https://jeonghunlee.github.io/MCP-based-Linux-Development-Server/architecture.html)
        * :fontawesome-solid-book: DOC: [Agents and Queue](https://jeonghunlee.github.io/MCP-based-Linux-Development-Server/agents.html)
        * :fontawesome-solid-book: DOC: [Source Structure](https://jeonghunlee.github.io/MCP-based-Linux-Development-Server/source-structure.html)

* **Scope**
    * MCP Server / Tool development through **SSH + STDIO**
    * CI/CD/CT Pipeline: Build, Deploy, Flash, and parallel Tests
    * Repeated tests to find the **failure rate**, also from Github Issue labels
    * Serial (UART), GDB, and Profiler
    * Firmware execution and Crash Dump analysis on a **QEMU virtual board (Cortex-M3)**
    * GitHub Actions CI, Release, and documentation

<br>

!!! success "Technical Summary"
    - Parallel AI Agent development on a Linux server using **Python, MCP, SSH, Git Worktree, Ollama, QEMU, GDB, pytest, GitHub Actions, and MkDocs**.

<br>
