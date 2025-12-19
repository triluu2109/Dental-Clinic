# Dental Clinic

Tổng quan: repo này chứa nhiều thành phần liên quan tới một hệ thống quản lý phòng khám nha khoa, bao gồm dự án desktop (.NET/C#), dịch vụ web/appointment (Node.js), và các script CSDL.

**Thành phần chính**
- **Desktop app (Windows / .NET)**: [Dental_Clinic/Dental_Clinic.sln](Dental_Clinic/Dental_Clinic.sln) — ứng dụng chính (GUI), cùng mã nguồn trong thư mục `Dental_Clinic/`.
- **Unit tests (C#)**: [Dental_Clinic.Tests](Dental_Clinic.Tests) — dự án kiểm thử cho phần Desktop.
- **Appointment (Node.js / Web)**: [Dental-Clinic-Appointment/package.json](Dental-Clinic-Appointment/package.json) — backend/REST (thư mục `Dental-Clinic-Appointment/`).
- **Database scripts & data**: [Database/](Database/) và [Dental_Clinic/db/](Dental_Clinic/db/) — các script tạo bảng, thủ tục, và dữ liệu mẫu.

**Nhanh: cách chạy từng phần**

- Desktop (.NET / Visual Studio)
  - Mở [Dental_Clinic/Dental_Clinic.sln](Dental_Clinic/Dental_Clinic.sln) bằng Visual Studio (2017/2019/2022).
  - Restore NuGet packages nếu được yêu cầu, build solution và chạy.
  - Kiểm thử: dùng Test Explorer trong Visual Studio hoặc `dotnet test` nếu project tương thích với SDK-style.

- Appointment (Node.js)
  - Vào thư mục `Dental-Clinic-Appointment`.
  - Cài dependencies:

```powershell
cd Dental-Clinic-Appointment
npm install
```

  - Cấu hình kết nối database: chỉnh [Dental-Clinic-Appointment/src/config/database.config.js](Dental-Clinic-Appointment/src/config/database.config.js) theo môi trường của bạn.
  - Chạy server:

```powershell
npm start
```

- Database
  - Các script SQL chính nằm ở [Database/](Database/) và [Dental_Clinic/db/](Dental_Clinic/db/). Kiểm tra thứ tự chạy (tạo schema → tạo bảng → chèn dữ liệu).
  - Chạy trên RDBMS bạn chọn (SQL Server, MySQL, v.v.). Nếu cần dùng SQL Server, mở các `.sql` tương ứng trong SQL Server Management Studio và thực thi.

**Tệp hữu ích**
- [Database/db.sql](Database/db.sql) — tập hợp script chính.
- [Database/insert_data.sql](Database/insert_data.sql) — script chèn dữ liệu mẫu.
- [Dental_Clinic/db/Create-Table.sql](Dental_Clinic/db/Create-Table.sql) — ví dụ tạo bảng cho app desktop.
- [Dental-Clinic-Appointment/src/config/database.config.js](Dental-Clinic-Appointment/src/config/database.config.js) — cấu hình DB cho service Node.