# SITE CAM V3｜工程現場管理 APP

網站： https://asz50707z-ctrl.github.io/JAY/

SITE CAM 是可安裝到 iPhone／iPad 主畫面的工程現場管理 PWA。加入主畫面後會以獨立視窗啟動，不需要 App Store。

## V3 功能
- 工程案件選單與案件分類
- 施工階段、施工區域、施工工項及常用現場敘述選單
- 現場照片多張匯入
- 照片畫線、箭頭及文字標註
- 讀取照片 EXIF 拍攝時間與可取得的 EXIF GPS；也可使用裝置定位
- 按日期與工程篩選施工紀錄
- 列印／另存 PDF 施工日報
- 本機 JSON 備份及匯入
- Supabase Email 登入、私人雲端備份及跨裝置同步
- 照片存放於 Supabase 私有 Storage bucket，不使用公開圖片網址

## iPhone／iPad 安裝方式
1. 使用 Safari 開啟網站。
2. 點選「分享」。
3. 選「加入主畫面」。
4. 將名稱保留為 SITE CAM，按「加入」。
5. 從主畫面圖示啟動，即以獨立視窗開啟。

## 啟用私人雲端（需要一次性設定）
1. 建立自己的 Supabase 專案。
2. 在 Supabase Dashboard 的 SQL Editor，貼上並執行此儲存庫的 `SUPABASE_SETUP.sql`。
3. 在 Supabase Authentication 的 URL Configuration，設定 Site URL 為 `https://asz50707z-ctrl.github.io/JAY/`，並將相同網址加入 Redirect URLs。
4. 在 Project Settings > API 複製 Project URL 及 anon／publishable key。
5. 在 SITE CAM「私人雲端與跨裝置同步」填入 Project URL 和 anon／publishable key，按「儲存雲端設定」。
6. 輸入 Email，按「寄送 Email 登入連結」，開啟信件連結完成登入。
7. 首次裝置按「上傳並同步」；其他裝置以同一 Email 登入，再按「下載雲端資料」。

### 照片隱私
- Supabase Storage bucket 名稱為 `sitecam-private`，SQL 會強制設為 private。
- 照片儲存路徑以登入使用者 UUID 作為第一層目錄，Storage RLS 限制使用者只能讀寫自己的目錄。
- 畫面以短效 signed URL 顯示照片，不使用公開網址。
- 前端只可使用 anon／publishable key；絕不可貼入或提交 service_role secret。
- GitHub 儲存庫目前為公開，但只放應用程式程式碼及資料庫設定 SQL，不應放入現場照片、登入資料或秘密金鑰。
- 開始同步前，先以非敏感測試照片確認登入、上傳、下載和跨裝置存取。

## 拍攝時間與定位說明
- 若照片保留 EXIF，會讀取相機原始拍攝時間與照片 GPS。
- 若照片沒有 EXIF 時間，會以檔案時間作為備用時間；這不一定等於真正拍攝時間。
- 若照片沒有 EXIF GPS，可先按「取得目前 GPS」授權使用裝置定位；定位精度依手機、環境與權限而異。

## PDF 日報
選擇日期與工程後按「產生 PDF 施工日報」，在瀏覽器列印視窗選「另存為 PDF」。

## 資料保存
尚未設定 Supabase 前，照片與紀錄只保存在目前裝置瀏覽器。設定雲端後，按「上傳並同步」將紀錄及照片上傳到私人雲端。請定期匯出 JSON 備份。
