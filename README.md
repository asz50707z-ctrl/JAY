# SITE CAM｜工程智慧相機

iPhone / iPad Safari 工程現場拍照與施工紀錄工具。

## v2 功能
- 工程案件名稱與案件分類
- 現場照片畫線、箭頭、文字標註
- GPS 座標與拍照/紀錄時間
- 依日期及工程篩選，列印／另存 PDF 施工日報
- JSON 本機備份與匯入
- Supabase Email Magic Link 雲端備份與跨裝置同步（需自行設定 Supabase）

## 網站
https://asz50707z-ctrl.github.io/JAY/

## 啟用雲端同步
1. 建立 Supabase 專案。
2. 在 Supabase SQL Editor 執行本儲存庫的 `SUPABASE_SETUP.sql`。
3. 在 Supabase Authentication 設定 Site URL 及 Redirect URLs，加入網站網址 `https://asz50707z-ctrl.github.io` 及完整回呼網址。
4. 在 Supabase Project Settings > API 複製 Project URL 與 anon/publishable key。
5. 在 SITE CAM 雲端備份區輸入 URL、anon/publishable key，儲存設定。
6. 輸入同一個 Email，寄送登入連結；在每台裝置用同一個 Email 完成登入。
7. 使用「上傳／同步備份」及「下載雲端資料」。

**安全提醒：** 前端只能使用 anon/publishable key，絕不可放入 service_role secret。資料表啟用 Row Level Security，並以登入使用者 ID 限制資料存取。

## 資料保存說明
- 未設定 Supabase 前，紀錄僅存在目前裝置瀏覽器。
- GPS 需 HTTPS 與使用者授權；定位精度依裝置及環境而異。
- PDF 使用瀏覽器列印功能，請選擇「另存為 PDF」。
- v2 雲端原型將照片資料隨紀錄寫入資料表 JSON 欄位；大量照片或長期正式使用，建議下一版改用 Supabase Storage 儲存照片檔，資料表只保存照片路徑。
- 匯出 JSON 是本機備份，請定期保存於安全位置。
