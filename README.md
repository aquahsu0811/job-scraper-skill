<div align="center">

# Job Scraper - Claude Code Skill

**Taiwan Job Search Automation for Claude Code**

[![Claude Code Skill](https://img.shields.io/badge/Claude%20Code-Skill-purple.svg)](https://github.com/anthropics/claude-code)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Taiwan-red.svg)](https://www.104.com.tw)

> 使用 Claude Code 自動搜尋台灣求職平台（104、CakeResume、Yourator），抓取職缺資料並整理成結構化文件。

[English](#english) | [中文說明](#中文說明)

</div>

---

## 中文說明

### 功能特色

- **多平台支援**：同時搜尋 104 人力銀行、CakeResume、Yourator
- **自動化抓取**：使用瀏覽器自動化技術抓取職缺資料
- **結構化輸出**：將結果整理成 JSON 格式，方便後續分析
- **智慧篩選**：支援關鍵字、地點、薪資等篩選條件

### 安裝方式

```bash
# 1. 建立 skills 目錄（如果不存在）
mkdir -p ~/.claude/skills

# 2. 克隆此專案
cd ~/.claude/skills
git clone https://github.com/aquahsu/job-scraper-skill.git job-scraper

# 3. 完成！開啟 Claude Code 即可使用
```

### 前置需求

此 skill 依賴 `agent-browser` skill 來執行瀏覽器自動化。請確保你已安裝：

1. **Claude Code** - [安裝指南](https://github.com/anthropics/claude-code)
2. **agent-browser skill** - 用於瀏覽器自動化

### 使用方式

在 Claude Code 中輸入：

```
搜尋前端工程師職缺
```

```
幫我找 React 開發職位，地點在台北
```

```
搜尋資深後端工程師，薪資 80K 以上
```

### 支援平台

| 平台 | 網址 | 說明 |
|------|------|------|
| 104 人力銀行 | [104.com.tw](https://www.104.com.tw) | 台灣最大求職網站 |
| CakeResume | [cakeresume.com](https://www.cakeresume.com) | 科技業熱門平台 |
| Yourator | [yourator.co](https://www.yourator.co) | 新創公司為主 |

### 輸出格式

搜尋結果會儲存為 JSON 檔案：

```json
{
  "searchDate": "2026-01-15",
  "keywords": ["前端工程師"],
  "results": {
    "104": [
      {
        "title": "前端工程師",
        "company": "某科技公司",
        "location": "台北市",
        "salary": "50,000 ~ 70,000",
        "url": "https://www.104.com.tw/job/xxxxx"
      }
    ],
    "cakeresume": [...],
    "yourator": [...]
  },
  "totalCount": 30
}
```

### 注意事項

- 每個平台依序搜尋，避免同時開啟多個瀏覽器
- 預設抓取第一頁結果（約 10-20 筆）
- 如需更多結果，可指定翻頁數量

---

## English

### Features

- **Multi-platform Support**: Search across 104, CakeResume, and Yourator simultaneously
- **Automated Scraping**: Uses browser automation to collect job listings
- **Structured Output**: Saves results in JSON format for easy analysis
- **Smart Filtering**: Supports keywords, location, and salary filters

### Installation

```bash
# 1. Create skills directory (if it doesn't exist)
mkdir -p ~/.claude/skills

# 2. Clone this repository
cd ~/.claude/skills
git clone https://github.com/aquahsu/job-scraper-skill.git job-scraper

# 3. Done! Open Claude Code to start using
```

### Prerequisites

This skill depends on the `agent-browser` skill for browser automation. Make sure you have:

1. **Claude Code** - [Installation Guide](https://github.com/anthropics/claude-code)
2. **agent-browser skill** - For browser automation

### Usage

In Claude Code, type:

```
Search for frontend developer jobs
```

```
Find React developer positions in Taipei
```

```
Search for senior backend engineer with salary above 80K
```

### Supported Platforms

| Platform | URL | Description |
|----------|-----|-------------|
| 104 Job Bank | [104.com.tw](https://www.104.com.tw) | Taiwan's largest job site |
| CakeResume | [cakeresume.com](https://www.cakeresume.com) | Popular in tech industry |
| Yourator | [yourator.co](https://www.yourator.co) | Startup focused |

---

## Project Structure

```
job-scraper/
├── README.md          # This file
├── SKILL.md           # Skill instructions for Claude
├── LICENSE            # MIT License
└── install.sh         # Quick installation script
```

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Made for Taiwan Job Seekers**

[Report Bug](https://github.com/aquahsu/job-scraper-skill/issues) · [Request Feature](https://github.com/aquahsu/job-scraper-skill/issues)

</div>
