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
        * **Github-based CI/CD/CT: GitHub Actions with Github Issue, Self-hosted runners.**    
        * Jenkins-based CI/CD/CT: automation within a documentation-first project workflow.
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
    * AI-driven Continuous Testing workflow for embedded systems
    * Support **pytest-based CT** and **unittest-based Unit Test**
    * Support **Mock / HIL test environments**
    * Support hardware test automation with TEST Interface and Equipment separation
    * Support **Local LLM Test Review using Ollama**
    * Support VS Code **Testing / Run and Debug**
    * Generate TEST execution history and reports using **Markdown**
    * Support documentation and document conversion using **MkDocs / Pandoc**

<br>

* **Links**
    * :fontawesome-brands-git-alt: GIT: https://github.com/JeonghunLee/AI-driven-CI-CT
    * Supported Documentation: **GithubPages** Hosting only  
        * :fontawesome-solid-book: DOC: [Documentation](https://jeonghunlee.github.io/AI-driven-CI-CT/index.html)
    * Supported Github Issues: **Github Issues and REPORTS/RESULTS (Automation)**:   
        * :material-alert-circle-outline: [Github Issues (Automation)](https://github.com/JeonghunLee/AI-driven-CI-CT/issues)         
    * **TEST REPORTS/RESULTS (Automation)**:   
        * :material-test-tube: [Pytest TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/pytest/index.html)
        * :material-test-tube: [Unittest TEST Results](https://jeonghunlee.github.io/AI-driven-CI-CT/tests/unittest/index.html)

* **Scope**
    * Embedded Continuous Testing
    * Pytest TEST Case / TEST ID management
    * Unittest function-based testing
    * Fixture-based Mock / HIL environment
    * TEST Interface / Equipment automation
    * VS Code Testing Adapter / Discovery
    * Local LLM Test Analysis and Review
    * Execution ID / TEST Result history
    * MkDocs / Pandoc TEST documentation

<br>

!!! success "Technical Summary"
    - AI-driven Embedded Continuous Testing using **pytest, unittest, Mock/HIL, hardware test automation, VS Code Testing, Ollama, MkDocs, and Pandoc**.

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
