# Mini interview presentation: bilingual speaker notes

Use either language, not both. The main introduction ends at M03; B01–B09 are for Q&A only. Scripts work with or without screen sharing. Timing includes pauses and transitions and requires rehearsal.

| Section | Target | Cumulative |
| --- | --- | --- |
| M01 | 45 seconds | 0:45 |
| M02 | 65 seconds | 1:50 |
| M03, including closing | 70 seconds | 3:00 |

## English script

### [M01] Education & Professional Experience — approximately 45 seconds

Hello, I’m Yu-Jui Liang, and you can call me Stanley. I’m a master’s student in the Data Science Master’s Degree Program in the College of Electrical Engineering and Computer Science at National Taiwan University.

At National Chengchi University, I studied Computer Science with a double major in Electronic Physics. This gave me a foundation in both software and hardware. Starting during my undergraduate studies, I also gained part-time contract software engineering experience at NeoPower and AIMobile, part of Inventec Group.

### [M02] Master's Research & GPU Systems — approximately 65 seconds

My ongoing master’s research is “Heterogeneous GPU LLM Serving with Multi-Tier KV Cache Management.” I’m studying how system software can use different GPUs and memory resources effectively for language model serving.

This work is developing my understanding of GPU architecture, memory hierarchy, and hardware–software co-design. I’m learning to connect hardware characteristics with resource scheduling decisions and their performance and energy trade-offs.

I’m also developing a system-level simulator for GPU and memory systems to explore these decisions. The research and simulator are still in progress; integration, model validation, and optimization experiments remain future work.

### [M03] Software Engineering Expertise — approximately 70 seconds, including closing

At NeoPower, I contributed to an electric vehicle charging management platform. My work included backend development, API and database integration, system integration, debugging, and maintenance.

My individual contribution was independently developing a custom system simulator. It made software testing and failure reproduction repeatable, and supported test automation. I also participated in production validation using logs, operating data, and customer feedback.

I can discuss the implementation and testing procedures during Q&A. I hope to bring this combination of software engineering experience, hardware knowledge, and system-level simulation to your team. Thank you for your time.

## 繁體中文講稿

### [M01] Education & Professional Experience — 約 45 秒

各位好，我是 Yu-Jui Liang，也可以叫我 Stanley。我目前就讀國立臺灣大學電機資訊學院的資料科學碩士學位學程。

大學就讀國立政治大學資訊科學系，雙主修電子物理，因此同時具備軟體與硬體的基礎。從大學期間開始，我也累積了兼職約聘軟體工程師的實務經驗，曾在 NeoPower，以及英業達集團的 AIMobile 工作。接下來，我會介紹目前研究培養的系統能力，以及過去的軟體工程經驗。

### [M02] Master's Research & GPU Systems — 約 65 秒

我的碩士研究題目是「異質 GPU LLM Serving 與多層 KV Cache 管理」，目前仍在進行中。我關心的是，系統軟體如何有效運用不同 GPU 與記憶體資源，支援大型語言模型的推論服務。

這項研究讓我持續深入理解 GPU 架構、記憶體階層，以及硬體與軟體協同設計。我學習從硬體特性出發，思考資源排程的選擇，以及這些選擇對效能和能源效率的影響。

目前我也正在開發 GPU 與記憶體系統的系統級模擬器，希望用來分析這些取捨。研究與模擬器都還在進行中，整合、模型驗證與最佳化實驗是後續工作，尚未有完成驗證的最佳化結果。

### [M03] Software Engineering Expertise — 約 70 秒，含結語

在 NeoPower，我參與電動車充電管理平台的開發，工作包含後端開發、API 與資料庫整合、系統整合，以及除錯和維護。這些經驗讓我更熟悉如何處理軟體在實際系統中的互動與問題。

其中，我個人的主要貢獻是獨立開發一套自訂系統模擬器，讓軟體測試與故障重現可以重複執行，也支援測試自動化。我另外參與上線後的驗證，透過系統日誌、營運數據和客戶回饋，確認正式環境的行為。

關於實作細節與測試程序，我可以在問答時進一步分享。我希望將軟體工程經驗、硬體知識，以及系統級模擬的能力帶到團隊。以上是我的介紹，謝謝各位。

## Backup Q&A cues / 備用問答提示

Outside the timed script. / 以下不計入三分鐘主講時間。

- **B01 — Master's Research: Heterogeneous GPU LLM Serving.** Explain GPU differences, scheduling, continuous batching, and KV cache tiers within one server. Links show logical movement, not a specific interconnect or direct GPU-to-SSD access. / 說明異質 GPU、排程、連續批次處理與單一伺服器的快取階層；連線表示邏輯資料搬移。
- **B02 — Research Methodology: System-Level Simulation.** Walk through the proposed model inputs, simulator components, and evaluation outputs. Integration, profiling, calibration, and experiments remain planned work. / 說明規劃中的輸入、模擬元件與評估輸出；整合、量測、校準與實驗尚待完成。
- **B03 — NeoPower: Software Development.** Explain backend APIs, vendor/database integration, and container-based service isolation. Distinguish team platform work from individual simulator ownership. / 說明後端、廠商與資料庫介接，以及容器服務隔離；區分團隊平台開發與個人模擬器貢獻。
- **B04 — NeoPower: System Simulation & Software Testing.** Explain scenario selection, external-system simulation, automated functional/regression testing, and failure reproduction. Separate pre-deployment testing from production validation. / 說明情境選擇、外部系統模擬、自動化功能與回歸測試、故障重現，以及部署前後驗證的差異。
- **B05 — NeoPower: Testing & Production Reliability.** Discuss the test gate and observational cross-site comparison of charging-power allocation algorithms. Do not claim randomized testing, causal improvement, or an improvement percentage. / 說明測試關卡與跨站點觀察性比較，不宣稱隨機實驗、因果改善或改善比例。
- **B06 — Research Objectives & Future Work.** Discuss modeling assumptions, matched workloads, and future profiling/calibration. Operational carbon depends on energy and electricity carbon intensity; allocated embodied carbon is accounting, not avoided manufacturing emissions. Avoid energy double counting. Distributed clusters are a possible extension only. / 說明建模假設與後續量測校準；區分營運碳排與分攤製造碳排，避免能耗重複計算。跨資料中心僅是可能的延伸。
- **B07 — SAT-LEX.** Explain how LLM-extracted rules and facts become SMT constraints and variables. Solver consistency does not guarantee correct extraction. / 說明規則與事實如何轉為 SMT 約束與變數；一致性不保證抽取正確。
- **B08 — ABC Mapper.** Explain the project's single-output mapping baseline and mapped-cell figure. / 說明專案的單輸出映射基準與元件圖。
- **B09 — Single-Output vs Multi-Output Cell Mapping.** Compare separate output implementations with a shared full-adder cell matching both outputs. / 比較分開實作與共享全加器元件同時匹配兩個輸出。
