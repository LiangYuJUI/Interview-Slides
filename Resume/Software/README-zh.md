# 繁體中文 Software Resume

## Source 與編譯

- `resume-zh.tex`：中文內容及獨立版型，不引用或修改英文版 template。
- `build-zh.sh`：以 latexmk → XeLaTeX → xdvipdfmx 產生 `Yu_Jui_Liang_Resume_zh-TW.pdf`。中間檔放在暫存目錄；missing glyph、overfull box 或非單頁時不覆蓋正式 PDF。
- 內容依據：最新版 `Yu_Jui_Liang_Resume.pdf`；視覺參考：舊版 `梁栯睿_履歷_Software.pdf`。

從 repository root 執行：

```sh
./Resume/Software/build-zh.sh
```

需要 TeX Live（含 fontspec、xeCJK、latexmk）及 Poppler（pdfinfo、pdffonts、pdftotext、pdftoppm）。

## 指定字型

必須安裝 Noto Sans CJK **JP Regular / Black** 與 Liberation Sans **Regular / Bold / Italic / Bold Italic**。不得以 TC 或其他字型替代。fontspec 明確指定六種 face；中文不使用模擬斜體或模擬粗體。

本次環境原有 Liberation Sans，但缺少 Noto JP。已從 Noto 官方 Sans2.004 發行版下載以下兩個 OFL 授權字型至使用者 `~/Library/Fonts/`，未將大型字型檔納入 repository：

- https://raw.githubusercontent.com/notofonts/noto-cjk/Sans2.004/Sans/OTF/Japanese/NotoSansCJKjp-Regular.otf
- https://raw.githubusercontent.com/notofonts/noto-cjk/Sans2.004/Sans/OTF/Japanese/NotoSansCJKjp-Black.otf
- 授權：https://github.com/notofonts/noto-cjk/blob/Sans2.004/LICENSE

在其他環境需先安裝同名字型；缺少字型時編譯應失敗，不做 fallback。

## 版型與驗證（2026-12-02）

延續既有 A4、左右 header、中文 Black 標題、灰色分隔線、英文粗體名稱與斜體副標／日期。正文中文 10pt，英文比例 0.96；左右邊界 0.55in，上方 0.52in，下方 0.45in。日期有保留寬度，正式專案名稱可自然換行。技能改為四行 inline 分類。

- `pdfinfo`：1 page，595.28 × 841.89 pt（A4）。
- `pdffonts`：NotoSansCJKjp-Regular、NotoSansCJKjp-Black、LiberationSans、LiberationSans-Bold、LiberationSans-Italic、LiberationSans-BoldItalic，全部 embedded / subset / Unicode mapping = yes。無字型替代。
- `pdftotext -layout`：姓名「梁栯睿」、專案順序、5／2／2 個研究 bullets、30 arithmetic benchmarks／平均 6% ADP improvement、日期與四行英文技能已核對。文字可擷取，並非圖片式 PDF；不宣稱所有 ATS 解析器都能完全一致解析。
- 使用 `pdftoppm` 渲染完整頁面並目視檢查；無缺字、重疊、日期錯位、截斷，長標題完整。最終編譯無 missing glyph 或 overfull box。
- `pdfinfo -url`：mailto 與 LinkedIn annotation 皆存在，目標與英文版相同。LinkedIn 對自動 HTTP 請求回傳 999，因此未能驗證外部個人頁的可訪問性；未更動 URL。
- 英文 source 及 PDF 的 SHA-256 前後相同；其他履歷與簡報未修改。

可重複檢查：

```sh
pdfinfo Resume/Software/Yu_Jui_Liang_Resume_zh-TW.pdf
pdffonts Resume/Software/Yu_Jui_Liang_Resume_zh-TW.pdf
pdftotext -layout Resume/Software/Yu_Jui_Liang_Resume_zh-TW.pdf -
pdfinfo -url Resume/Software/Yu_Jui_Liang_Resume_zh-TW.pdf
pdftoppm -scale-to 1800 -singlefile -png Resume/Software/Yu_Jui_Liang_Resume_zh-TW.pdf /tmp/software-resume-zh
```

本次變更僅包含中文 PDF、`resume-zh.tex`、`build-zh.sh`、本說明文件。舊版完整中文 source 未出現在 Git history；因此重用現有履歷的版型慣例，再依舊 PDF 重建中文專用字型設定。內容較多，段落分配與技能排列不逐像素複製舊版。
