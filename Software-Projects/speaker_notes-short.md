# Short interview presentation: bilingual speaker notes

Use either language version, not both. Six main slides total **265 seconds (4 minutes 25 seconds)**; B01–B05 are for Q&A only. Times are rehearsal targets, including pauses and slide transitions, not a measured delivery time. The English script is deliberately concise for a non-native speaker. Stop after any section for questions, then resume at the next section.

| Section | Time | Cumulative |
| --- | --- | --- |
| S01 | 30 seconds | 0:30 |
| S02 | 65 seconds | 1:35 |
| S03 | 55 seconds | 2:30 |
| S04 | 40 seconds | 3:10 |
| S05 | 65 seconds | 4:15 |
| S06 | 10 seconds | 4:25 |

## English script

### [S01] Introduction — 30 seconds

Hello, I’m Yu-Jui Liang, and you can call me Stanley. I’m a master’s student in Data Science at National Taiwan University. I studied Computer Science and Electronic Physics at National Chengchi University, and worked as a contract software engineer at NeoPower and AIMobile, part of Inventec Group. I’ll introduce my GPU research first, followed by my engineering experience.

### [S02] Master's Research — 65 seconds

My ongoing master’s research is titled “Heterogeneous GPU LLM Serving with Multi-Tier KV Cache Management.” It focuses on different GPUs within a single server.

The GPUs differ in compute performance, memory bandwidth, memory capacity, and power characteristics. I’m exploring how to place incoming requests and schedule work according to those differences, together with continuous batching.

Another focus is the KV cache, which stores information reused during language model inference. I’m studying how to allocate, retain, and move it across GPU HBM, host DRAM, and SSD storage.

These choices involve performance and energy trade-offs. The goal is to improve energy efficiency while meeting serving performance requirements. These are research questions, with no final optimization results yet.

### [S03] Research Methodology — 55 seconds

To study these questions, I’m designing a system-level discrete-event simulation framework.

The planned inputs describe GPU performance and energy, memory and storage behavior, and request workloads. The simulator would model how scheduling, continuous batching, GPU execution, and KV cache management interact with memory and storage I/O.

I plan to compare configurations using latency, throughput, power, energy consumption, and carbon emissions. The aim is to understand system-level trade-offs under comparable workloads and performance requirements.

This research is ongoing. Simulator integration, hardware profiling, model calibration, and optimization experiments remain future steps. My previous engineering work gave me practical experience with a different kind of simulator.

### [S04] NeoPower Software Development — 40 seconds

At NeoPower, I contributed to an electric-bus charging management platform. Its backend connected the web frontend with external vehicle and charging vendors, databases, and background services.

My responsibilities included backend development, API and database integration, system integration, log analysis, debugging, deployment, and maintenance. I worked on the platform as part of the team.

We used containers to isolate services on shared servers. This helped with deployment and troubleshooting. A key part of my work was making system behavior repeatable for testing.

### [S05] NeoPower System Simulation & Testing — 65 seconds

I independently developed a custom system simulator to reproduce operational and failure scenarios.

We used historical logs and customer feedback to define test scenarios. The simulator then emulated external vendors acting as clients or servers, interacted with the system under test, and supported behavior validation.

Two examples were simultaneous charging requests under high load, and network failures where multiple chargers or stations disconnected together.

Before deployment, automated test scripts and simulator-based tests supported functional testing, regression testing, and failure reproduction. This made selected scenarios repeatable without depending on live vendor systems.

After deployment, we checked actual production behavior through system logs, operating data, and customer feedback. These production checks complemented the controlled tests before release.

### [S06] Closing — 10 seconds

I hope to bring this experience in system modeling, software development, and validation to your team. Thank you. I welcome your questions.

## 繁體中文講稿

### [S01] Introduction — 30 seconds

各位好，我是 Yu-Jui Liang，也可以叫我 Stanley。我目前就讀臺大資料科學碩士學位學程，大學在政大主修資訊科學，雙主修電子物理。我也曾在 NeoPower 和英業達集團的 AIMobile 擔任約聘軟體工程師。今天先介紹目前的 GPU 研究，再分享過去的軟體開發與系統測試經驗。

### [S02] Master's Research — 65 seconds

我的碩士研究題目是「異質 GPU LLM Serving 與多層 KV Cache 管理」，目前仍在進行中。研究範圍是單一伺服器內，由不同特性的 GPU 提供大型語言模型推論服務。

這些 GPU 在運算效能、記憶體頻寬、記憶體容量和功率特性上都有差異。我想研究如何根據這些差異，安排請求與工作負載，並配合連續批次處理來使用運算資源。

另一個重點是 KV Cache，也就是推論過程中可重複使用的資訊。我正在探討如何在 GPU HBM、主機 DRAM 和 SSD 之間，動態配置、保留與搬移快取。

這些決策會影響效能與能耗。目標是在符合推論服務效能要求的前提下，提高能源效率。目前這些都是研究問題，還沒有最終的最佳化實驗結果。

### [S03] Research Methodology — 55 seconds

為了研究這些問題，我正在設計系統級的離散事件模擬框架。

規劃中的輸入包含 GPU 效能與能耗模型、記憶體和儲存模型，以及請求工作負載。模擬器預計描述請求排程、連續批次處理、GPU 執行與 KV Cache 管理，如何和記憶體、儲存 I/O 互相影響。

之後會用延遲、吞吐量、功率、能源消耗和碳排放，評估不同配置。重點是在可比較的工作負載與效能要求下，分析系統層級的取捨。

這項研究仍在進行。模擬器整合、硬體量測、模型校準與最佳化實驗，都是後續步驟。接下來介紹我過去在另一種系統模擬上的實務經驗。

### [S04] NeoPower Software Development — 40 seconds

在 NeoPower，我參與電動巴士充電管理平台的開發。後端需要串接網頁前端、外部車輛與充電設備廠商，也會和資料庫及背景服務互動。

我的工作包含後端軟體開發、API 與資料庫整合、系統整合、日誌分析與除錯，也參與部署和維護。我是團隊的一員，並不是獨自設計整套平台。

我們使用容器，在共用伺服器上隔離不同服務，協助部署與問題排查。其中一項重要工作，就是讓系統行為可以重複測試。

### [S05] NeoPower System Simulation & Testing — 65 seconds

我獨立開發了一套自訂系統模擬器，用來重現營運流程與故障情境。

我們先從歷史日誌和客戶回饋整理測試情境，再由模擬器重現外部廠商的行為。依介接方式，廠商可能是客戶端，也可能是伺服器。模擬器會和被測系統互動，讓我們檢查系統行為。

兩個代表案例是大量充電請求同時進來，以及網路故障造成多個充電樁或充電站同時斷線。

部署前，我們透過自動化測試腳本和模擬器，進行功能測試、回歸測試與錯誤重現。這讓選定的情境可以反覆執行，不必依賴廠商的正式系統。

部署後，我們另外分析正式系統日誌、營運數據和客戶回饋，確認實際運作是否符合預期。這些上線後的驗證，補足部署前受控環境中的測試。

### [S06] Closing — 10 seconds

我希望將系統建模、軟體開發與驗證的經驗帶到團隊。以上是我的介紹，謝謝各位，歡迎提問。

## Backup Q&A cues / 備用問答提示

These cues are outside the timed scripts. / 以下不計入主講時間。

- **B01 — NeoPower: Testing & Production Reliability.** Explain the pre-deployment test gate, then the observational cross-site comparison of charging-power allocation algorithms. Similar operating conditions do not establish random assignment or causal improvement; no improvement percentage is claimed. / 先說明部署前測試，再介紹不同站點的新舊充電功率分配演算法比較。這是觀察性驗證，不是隨機對照實驗，不宣稱因果或改善比例。
- **B02 — Research Objectives & Future Work.** Discuss workload arrivals, token lengths, KV reuse, retention/TTL, I/O, and contention as modeling assumptions to evaluate. Diagram links represent logical data movement, not a physical interconnect or direct GPU-to-SSD access. Operational carbon uses energy and electricity carbon intensity. Allocated embodied carbon is accounting, not avoided manufacturing emissions. Avoid energy double counting. Profiling, calibration, integration, and experiments are planned steps. Geographically distributed clusters are only a possible future extension. / 可討論請求到達、token 長度、快取重用與保留時間、I/O 和資源競爭等建模假設。圖中連線表示邏輯資料搬移，不假設特定實體互連。營運碳排依能耗與電力碳排係數估算；分攤製造碳排屬於會計估算，不等於減少製造排放。跨資料中心僅是未來可能方向。
- **B03 — SAT-LEX.** Explain how LLM-extracted rules and evidence become SMT constraints and variables. The solver checks consistency of that representation; it does not guarantee that extraction is correct. / 說明 LLM 如何把規則和證據轉成 SMT 約束及變數。求解器驗證表示方式的一致性，不保證文件抽取本身完全正確。
- **B04 — ABC Mapper: SO Technology Mapper Baseline.** Explain the single-output baseline used in the project and the mapped-cell diagram. / 以專案使用的單輸出基準流程解釋技術映射圖。
- **B05 — Single-Output vs Multi-Output Cell Mapping.** Contrast separate output implementations with a shared full-adder cell matching both outputs. / 說明分別實作兩個輸出，與用共享全加器元件同時匹配兩個輸出的差異。
