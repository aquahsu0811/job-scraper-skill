# Job Scraper Skill

搜尋台灣求職平台的職缺，使用 agent-browser 抓取資料並整理成文件。

## 觸發條件

當用戶提到以下關鍵字時啟用此 skill：
- 搜尋職缺、找工作、求職
- 104、CakeResume、Yourator
- 職位搜尋、工作機會

## 支援平台

| 平台 | 搜尋 URL |
|------|----------|
| 104 人力銀行 | `https://www.104.com.tw/jobs/search/?keyword={關鍵字}` |
| CakeResume | `https://www.cakeresume.com/jobs?q={關鍵字}` |
| Yourator | `https://www.yourator.co/jobs?q={關鍵字}` |

## 工作流程

```
1. 理解需求 → 2. 使用 agent-browser 抓取 → 3. 整理成文件 → 4. 呈現結果
```

### 步驟 1: 理解需求

從用戶輸入提取：
- **關鍵字**（必要）：職位名稱、技能
- **平台**（選填）：104 / CakeResume / Yourator / 全部（預設全部）
- **地點**（選填）：台北、新竹等
- **薪資**（選填）：期望最低薪資

### 步驟 2: 使用 agent-browser 抓取各平台

依序對每個平台執行：

```
呼叫 /agent-browser，指令如下：

1. 前往 {平台搜尋URL}
2. 等待頁面載入完成
3. 提取職缺列表，每個職缺需要：
   - 職稱 (title)
   - 公司名稱 (company)
   - 地點 (location)
   - 薪資 (salary)
   - 職缺連結 (url)
4. 截圖保存搜尋結果頁面
```

#### 各平台搜尋 URL 範例

**104 人力銀行**
```
https://www.104.com.tw/jobs/search/?keyword=前端工程師
https://www.104.com.tw/jobs/search/?keyword=前端工程師&area=6001001000  (台北市)
```

**CakeResume**
```
https://www.cakeresume.com/jobs?q=frontend
https://www.cakeresume.com/jobs?q=前端工程師&location=taipei
```

**Yourator**
```
https://www.yourator.co/jobs?q=前端工程師
https://www.yourator.co/jobs?q=前端工程師&area[]=taipei
```

### 步驟 3: 整理成文件

將抓取的資料儲存至專案目錄下的 `data/` 資料夾：

```json
// data/jobs-{YYYY-MM-DD}.json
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

### 步驟 4: 呈現結果

格式化輸出給用戶：

```markdown
## 搜尋結果

關鍵字: {keywords} | 日期: {date}

### 104 人力銀行 ({count} 筆)
1. **{title}** - {company}
   - 地點: {location}
   - 薪資: {salary}
   - [查看詳情]({url})

### CakeResume ({count} 筆)
...

### Yourator ({count} 筆)
...

---
結果已儲存至: data/jobs-{date}.json
```

## 使用範例

```
用戶: 搜尋前端工程師職缺

助手:
1. 呼叫 /agent-browser 搜尋 104
2. 呼叫 /agent-browser 搜尋 CakeResume
3. 呼叫 /agent-browser 搜尋 Yourator
4. 整理結果並儲存
5. 呈現給用戶
```

## 注意事項

- 每個平台依序搜尋，避免同時開啟多個瀏覽器
- 搜尋結果預設抓取第一頁（約 10-20 筆）
- 如需更多結果，可請用戶指定翻頁
- 此 skill 依賴 agent-browser skill，請確保已安裝
