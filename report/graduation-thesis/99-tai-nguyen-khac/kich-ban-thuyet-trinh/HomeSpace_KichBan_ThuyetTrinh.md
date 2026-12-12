# Kịch bản thuyết trình bảo vệ khóa luận – HomeSpace

**Đề tài:** HomeSpace – Nền tảng tìm kiếm và cho thuê nhà ở thông minh tích hợp AI và Blockchain trong quản lý hợp đồng điện tử  
**Nhóm 102 – DHKTPM18C:** Nguyễn Văn Minh (22003405) · Đào Quốc Tuấn (22001165)  
**GVHD:** ThS. Trần Thế Trung  
**Thời lượng:** 15 phút thuyết trình (demo trình bày riêng sau đó). Kịch bản dài khoảng **13:40** (ước tính chậm, 170 tiếng/phút), còn dự phòng cho câu chuyển ý.  
**File slide đi kèm:** `HomeSpace_Slide.pptx` (24 slide, số trang ở góc dưới bên phải). Lời thoại của từng slide cũng nằm trong phần *Notes* của slide, có thể bật Presenter View để xem khi nói.

---

## 1. Phân vai và mốc thời gian

| Lượt | Slide | Người nói | Gồm các slide |
|---|---|---|---|
| 1 | 1–12 | **Tuấn** | HOMESPACE (trang bìa) · Agenda · The Problem · Objectives & Scope · Use Case Overview · The Rental Journey on HomeSpace · Sequences: Listing, Search & Viewing · System Architecture · Data Design · Deployment & CI/CD · AI Assistant: RAG + Permission-Scoped Tools · Sequence: AI Assistant |
| 2 | 13–22 | **Minh** | E-Contracts and Digital Signing · Sequences: Create & Sign a Contract · Integrity Proof on Ethereum Sepolia · Payments: Two Separate Flows · User Interface · Testing · Rent Price Suggestion with Random Forest · Price Model: Evaluation Figures · Results vs. Evaluation Criteria · Limitations and Future Work |
| 3 | 23–24 | **Tuấn** | Demo Scenario · Thank you · Q&A |

| # | Slide | Người nói | Thời lượng | Mốc kết thúc |
|---|---|---|---|---|
| 1 | HOMESPACE (trang bìa) | Tuấn | ~25 giây | 0:25 |
| 2 | Agenda | Tuấn | ~30 giây | 0:55 |
| 3 | The Problem | Tuấn | ~45 giây | 1:40 |
| 4 | Objectives & Scope | Tuấn | ~45 giây | 2:25 |
| 5 | Use Case Overview | Tuấn | ~30 giây | 2:55 |
| 6 | The Rental Journey on HomeSpace | Tuấn | ~55 giây | 3:50 |
| 7 | Sequences: Listing, Search & Viewing | Tuấn | ~5 giây | 3:55 |
| 8 | System Architecture | Tuấn | ~40 giây | 4:35 |
| 9 | Data Design | Tuấn | ~20 giây | 4:55 |
| 10 | Deployment & CI/CD | Tuấn | ~25 giây | 5:20 |
| 11 | AI Assistant: RAG + Permission-Scoped Tools | Tuấn | ~50 giây | 6:10 |
| 12 | Sequence: AI Assistant | Tuấn | ~15 giây | 6:25 |
| 13 | E-Contracts and Digital Signing | Minh | ~55 giây | 7:20 |
| 14 | Sequences: Create & Sign a Contract | Minh | ~5 giây | 7:25 |
| 15 | Integrity Proof on Ethereum Sepolia | Minh | ~55 giây | 8:20 |
| 16 | Payments: Two Separate Flows | Minh | ~45 giây | 9:05 |
| 17 | User Interface | Minh | ~30 giây | 9:35 |
| 18 | Testing | Minh | ~45 giây | 10:20 |
| 19 | Rent Price Suggestion with Random Forest | Minh | ~55 giây | 11:15 |
| 20 | Price Model: Evaluation Figures | Minh | ~30 giây | 11:45 |
| 21 | Results vs. Evaluation Criteria | Minh | ~30 giây | 12:15 |
| 22 | Limitations and Future Work | Minh | ~45 giây | 13:00 |
| 23 | Demo Scenario | Tuấn | ~25 giây | 13:25 |
| 24 | Thank you · Q&A | Tuấn | ~15 giây | 13:40 |

Tổng: Tuấn ~7:05 · Minh ~6:35 · **cả bài ~13:40**.

**Mốc kiểm tra nhanh:** hết slide 6 khoảng **3:50** · hết slide 12 (bàn giao) khoảng **6:25** · hết slide 18 khoảng **10:20**. Nếu đến hết slide 18 đã quá 12:00 thì rút ngắn slide 21–22 (đọc tiêu đề từng dòng, bỏ phần giải thích).

**Slide dạng sơ đồ (use case, hành trình thuê, kiến trúc, dữ liệu, triển khai, hình mô hình giá):** trình bày lướt, chỉ theo các số trên hình, không đọc chi tiết; hội đồng xem kỹ hơn khi hỏi đáp.

**Trang sơ đồ tuần tự (slide 7, 12, 14):** theo đúng hình trong báo cáo (Hình 3.3, 3.5, 3.7, 3.9, 3.11, 3.13). Chiếu sau slide chức năng tương ứng, **không giải thích**, dừng 3–5 giây cho hội đồng nhìn rồi chuyển slide. Nếu hội đồng muốn xem kỹ, quay lại trang này khi hỏi đáp.

---

## 2. Chuẩn bị trước buổi bảo vệ

- Mở `HomeSpace_Slide.pptx` bằng PowerPoint, bật **Slide Show → Use Presenter View** để người nói thấy phần Notes; kiểm tra font **Montserrat** đã được cài trên máy trình chiếu (nếu thiếu, chữ sẽ bị đổi font và có thể tràn khung).
- Người đang nói tự bấm chuyển slide. Khi bàn giao, người nói trước đưa remote/chuột cho người sau.
- Tập ít nhất 2 lượt có bấm giờ. Nói chậm ở các con số (9,7% · 0,973 · 5.445 · 60/60).
- Số trang nằm ở góc dưới bên phải; khi hội đồng hỏi về một slide, có thể nhờ thầy cô đọc số trang để quay lại đúng trang.
- Đứng lệch sang một bên màn hình, chỉ tay vào đúng khối đang nói. Không đọc nguyên văn trên slide; slide là gợi ý, lời nói là phần trong kịch bản.
- Chuẩn bị sẵn môi trường demo và mở sẵn tab trình duyệt/ứng dụng (demo trình bày sau 15 phút thuyết trình).

---

## 3. Kịch bản chi tiết từng slide

> Quy ước: **[Thao tác]** là việc làm trên sân khấu, không đọc thành tiếng. Đoạn trích dẫn bên dưới là lời nói.

### Slide 1 – HOMESPACE (trang bìa)

🎤 **Tuấn** · ⏱ ~25 giây · mốc 0:00 → 0:25

**[Thao tác]** Tuấn bước lên trước, Minh đứng cạnh. Nhìn hội đồng, chưa nhìn màn hình. Nói chậm tên đề tài.

> Kính chào quý thầy cô trong hội đồng. Em là Đào Quốc Tuấn, cùng bạn Nguyễn Văn Minh, nhóm 102, lớp DHKTPM18C, dưới sự hướng dẫn của thầy Trần Thế Trung.
>
> Hôm nay nhóm em xin trình bày khóa luận: HomeSpace – nền tảng tìm kiếm và cho thuê nhà ở thông minh, tích hợp AI và Blockchain trong quản lý hợp đồng điện tử.

### Slide 2 – Agenda

🎤 **Tuấn** · ⏱ ~30 giây · mốc 0:25 → 0:55

**[Thao tác]** Chỉ lần lượt 5 thẻ từ trái sang phải.

> Bài trình bày gồm năm phần.
>
> Em trình bày phần mở đầu với bài toán, mục tiêu, use case và hành trình thuê, sau đó là kiến trúc, dữ liệu, triển khai và trợ lý AI. Bạn Minh trình bày hợp đồng điện tử, blockchain, thanh toán, giao diện và kiểm thử, rồi đến mô hình gợi ý giá, đánh giá kết quả, hạn chế và hướng phát triển; cuối cùng em giới thiệu kịch bản demo.

### Slide 3 – The Problem

🎤 **Tuấn** · ⏱ ~45 giây · mốc 0:55 → 1:40

**[Thao tác]** Chỉ tay lần lượt 4 ô bên trái (hiện trạng), rồi chuyển sang khung xanh bên phải (giải pháp).

> Hiện nay khi thuê nhà, mỗi bước diễn ra trên một kênh khác nhau: tin đăng phân tán trên mạng xã hội và trang rao vặt; hẹn xem nhà qua điện thoại, tin nhắn; tiền cọc chuyển khoản rồi tự giữ biên nhận; còn hợp đồng giấy hoặc tệp thông thường thì khó biết bản nào là bản cuối, có bị sửa sau khi ký hay không.
>
> HomeSpace gom các bước này vào một hành trình thống nhất trên website, ứng dụng mobile và cổng quản trị: tìm nhà, đặt lịch, gửi yêu cầu thuê, ký hợp đồng điện tử bằng SmartCA, kèm bằng chứng toàn vẹn trên blockchain và trợ lý AI hỗ trợ.

### Slide 4 – Objectives & Scope

🎤 **Tuấn** · ⏱ ~45 giây · mốc 1:40 → 2:25

**[Thao tác]** Đọc nhanh 4 mục tiêu bên trái; nhấn giọng ở khung “Out of scope” vì hội đồng phản biện hay hỏi về giới hạn đề tài.

> Đề tài có bốn mục tiêu kỹ thuật chính. Một, xây dựng hệ thống phân tán theo các service nghiệp vụ, đi qua API Gateway, xác thực bằng Keycloak và trao đổi sự kiện qua Kafka. Hai, hợp đồng điện tử quản lý theo phiên bản và ký số qua VNPT SmartCA. Ba, ghi bằng chứng toàn vẹn của PDF đã ký lên Ethereum Sepolia. Bốn, trợ lý AI kết hợp RAG với công cụ đọc dữ liệu theo quyền, cùng mô hình gợi ý giá thuê.
>
> Bên phải là những gì nằm ngoài phạm vi: hệ thống không định giá có giá trị pháp lý, không để AI hay eKYC tự phê duyệt người dùng, và không đưa dữ liệu cá nhân lên blockchain.

### Slide 5 – Use Case Overview

🎤 **Tuấn** · ⏱ ~30 giây · mốc 2:25 → 2:55

**[Thao tác]** Slide sơ đồ: trình bày lướt, chỉ theo các số, không đọc chi tiết trên hình. Trái: ba nhóm tác nhân (số 1–3); phải: hệ thống ngoài (số 4–5).

> Sơ đồ use case tổng quát có ba nhóm người dùng: khách tìm và xem tin, hỏi trợ lý AI; người dùng đã đăng nhập, vừa có thể cho thuê vừa có thể thuê, được đăng tin, đặt lịch, gửi yêu cầu thuê, ký hợp đồng và thanh toán; quản trị viên kiểm duyệt, quản lý KYC và khiếu nại.
>
> Bốn hệ thống ngoài là VNPT eKYC, SmartCA, VietQR và Sepolia. Tổng cộng 34 use case.

### Slide 6 – The Rental Journey on HomeSpace

🎤 **Tuấn** · ⏱ ~55 giây · mốc 2:55 → 3:50

**[Thao tác]** Slide sơ đồ: trình bày lướt, chỉ theo các số, không đọc chi tiết trên hình. Đi theo các số 1 → 7 từ trái sang phải.

> Hành trình thuê trên HomeSpace gồm bảy bước, mỗi bước có trạng thái để cả hai bên cùng theo dõi.
>
> Người thuê tìm nhà bằng bộ lọc hoặc trợ lý AI, đặt lịch xem và trao đổi qua chat. Khi ưng ý, người thuê gửi yêu cầu thuê, có thể đề xuất giá nếu tin cho phép thương lượng; chủ nhà phản hồi trong 72 giờ.
>
> Chủ nhà chấp nhận thì hệ thống tạo khoản cọc giữ chỗ; người thuê chuyển khoản qua VietQR, gửi minh chứng và chủ nhà xác nhận. Hợp đồng được tự điền dữ liệu hai bên và tài sản; khi hai bên đã eKYC và đủ nghĩa vụ tài chính thì mở ký SmartCA, chủ nhà ký trước. Ký đủ thì mã băm PDF được ghi lên Sepolia; trong kỳ thuê, hai bên theo dõi hóa đơn, gia hạn và kết thúc hợp đồng.

### Slide 7 – Sequences: Listing, Search & Viewing

🎤 **Tuấn** · ⏱ ~5 giây · mốc 3:50 → 3:55

**[Thao tác]** Không giải thích sơ đồ. Dừng 3–5 giây cho hội đồng xem rồi chuyển slide.

> *(Không nói. Dừng 3–5 giây rồi chuyển slide.)*

### Slide 8 – System Architecture

🎤 **Tuấn** · ⏱ ~40 giây · mốc 3:55 → 4:35

**[Thao tác]** Slide sơ đồ: trình bày lướt, chỉ theo các số, không đọc chi tiết trên hình. Đi theo 6 số tròn, chỉ vào đúng khối khi nói.

> Tiếp theo, em xin trình bày kiến trúc. HomeSpace theo kiến trúc microservices, chia theo ranh giới nghiệp vụ.
>
> Số 1, ba ứng dụng web, mobile và cổng quản trị đều đi qua API Gateway. Số 2, Gateway xác minh JWT do Keycloak cấp theo OpenID Connect và tìm service qua Eureka.
>
> Số 3, năm service Spring Boot: User, Listing, Storage, Payment, Contract. Số 4, Chat, News, Notification viết bằng NestJS, AI Service bằng FastAPI.
>
> Số 5, sự kiện đi qua Kafka với cơ chế outbox, cập nhật thời gian thực qua Socket.IO. Số 6, lớp dữ liệu và các tích hợp ngoài.

### Slide 9 – Data Design

🎤 **Tuấn** · ⏱ ~20 giây · mốc 4:35 → 4:55

**[Thao tác]** Slide sơ đồ: trình bày lướt, chỉ theo các số, không đọc chi tiết trên hình. Chỉ 6 số bên trái, rồi chỉ sang ERD bên phải.

> Mỗi service sở hữu dữ liệu của mình: PostgreSQL cho dữ liệu giao dịch, MongoDB cho hội thoại, tin tức và thông báo, pgvector cho kho tri thức AI, Redis để giới hạn lưu lượng, S3 cho ảnh, minh chứng và PDF hợp đồng. Bên phải là ERD miền hợp đồng.

### Slide 10 – Deployment & CI/CD

🎤 **Tuấn** · ⏱ ~25 giây · mốc 4:55 → 5:20

**[Thao tác]** Slide sơ đồ: trình bày lướt, chỉ theo các số, không đọc chi tiết trên hình. Chỉ hình từ trái sang phải theo mũi tên (GitHub → CI → Docker Hub → Dokploy), rồi 3 số bên phải.

> Về triển khai, hai frontend chạy trên Vercel; backend, Keycloak và hạ tầng dữ liệu chạy trên AWS EC2 do Dokploy quản lý.
>
> Ví dụ với Core API: code được push lên GitHub, GitHub Actions chạy kiểm thử, build Docker image và đẩy lên Docker Hub; khi có image mới, webhook báo Dokploy kéo image và triển khai lại. HTTPS được cấp bằng Let's Encrypt.

### Slide 11 – AI Assistant: RAG + Permission-Scoped Tools

🎤 **Tuấn** · ⏱ ~50 giây · mốc 5:20 → 6:10

**[Thao tác]** Nhánh trên trước (RAG), nhánh dưới sau (công cụ). Nhấn mạnh câu “không đọc được dữ liệu của người khác”.

> Trợ lý AI có hai đường xử lý.
>
> Câu hỏi về quy trình như phí, điều khoản hay cách ký được trả lời bằng RAG: hệ thống tìm trong kho 23 tài liệu nghiệp vụ đã chia đoạn và lưu vector trong pgvector, lấy tối đa 5 đoạn có độ tương đồng từ 0,80 trở lên, rồi để gpt-4o-mini trả lời dựa trên các đoạn đó.
>
> Câu hỏi về dữ liệu giao dịch như tin phù hợp, lịch hẹn hay hợp đồng thì AI gọi công cụ đọc API của Listing và Contract bằng chính danh tính người hỏi, nên không đọc được dữ liệu của người khác; gpt-4.1-mini lập kế hoạch gọi công cụ và trình bày kết quả kèm thẻ tin đăng. Khách chưa đăng nhập được hỏi tối đa 3 câu mỗi phiên.

### Slide 12 – Sequence: AI Assistant

🎤 **Tuấn** · ⏱ ~15 giây · mốc 6:10 → 6:25

**[Thao tác]** Không giải thích sơ đồ. Dừng 3–5 giây cho hội đồng xem rồi chuyển slide. Trước khi chuyển, nói câu bàn giao rồi quay sang Minh, đưa tay mời.

> Tiếp theo, bạn Minh sẽ trình bày hợp đồng điện tử, blockchain, thanh toán và phần đánh giá.

> 🔁 **Chuyển người nói: Tuấn → Minh.** Tuấn lùi sang bên, đưa remote cho Minh; Minh bước lên vị trí trung tâm trước khi nói câu đầu.

### Slide 13 – E-Contracts and Digital Signing

🎤 **Minh** · ⏱ ~55 giây · mốc 6:25 → 7:20

**[Thao tác]** Minh bước lên. Đi theo 6 bước từ trái sang phải; dừng ở hai ô xanh đậm (ký tuần tự) rồi đọc 3 ô bảo vệ phía dưới.

> Cảm ơn Tuấn. Hợp đồng được tạo tự động từ dữ liệu hai bên và tài sản; họ tên, số căn cước lấy từ hồ sơ KYC đã xác minh và lưu thành snapshot. Chủ nhà rà soát các điều khoản được phép sửa rồi chốt phiên bản, hệ thống sinh PDF bằng Gotenberg.
>
> Lượt ký chỉ mở khi hai bên đã eKYC, đủ nghĩa vụ tài chính và còn hạn ký. Chủ nhà ký trước qua VNPT SmartCA, người thuê ký sau trên chính PDF đã có chữ ký của chủ nhà.
>
> Mỗi lượt ký đều kiểm tra đúng phiên bản, chặn yêu cầu trùng, đối chiếu chữ ký và số căn cước với chứng thư; nếu bị từ chối hoặc hết hạn thì giữ nguyên bản trước. Ký đủ hai bên thì hệ thống lưu PDF cuối và kích hoạt hợp đồng.

### Slide 14 – Sequences: Create & Sign a Contract

🎤 **Minh** · ⏱ ~5 giây · mốc 7:20 → 7:25

**[Thao tác]** Không giải thích sơ đồ. Dừng 3–5 giây cho hội đồng xem rồi chuyển slide.

> *(Không nói. Dừng 3–5 giây rồi chuyển slide.)*

### Slide 15 – Integrity Proof on Ethereum Sepolia

🎤 **Minh** · ⏱ ~55 giây · mốc 7:25 → 8:20

**[Thao tác]** Dòng trên: ghi proof. Dòng dưới: xác minh khi tải. Chỉ vào ô “Not verified yet” khi nói trường hợp Sepolia lỗi.

> Sau khi PDF đủ chữ ký, hệ thống tính mã băm SHA-256 của toàn bộ tệp và ghi lên smart contract ContractDocumentRegistry trên mạng thử nghiệm Ethereum Sepolia. Việc ghi chạy nền qua ba trạng thái: chờ, đã gửi và đã xác nhận, nên không làm chậm thao tác ký.
>
> Khi người dùng tải hợp đồng, hệ thống băm lại tệp và so với giá trị đã lưu và giá trị trên chuỗi. Kết quả là khớp, không khớp, hoặc chưa đối chiếu được nếu mạng Sepolia đang lỗi – trường hợp này không bị kết luận là tài liệu đã bị sửa.
>
> Trên chuỗi chỉ có mã tài liệu, mã băm, mã hồ sơ và loại tài liệu; PDF và dữ liệu cá nhân nằm ngoài chuỗi. Nhóm đã có 3 bản ghi proof thật trên Sepolia và 29 ca kiểm thử Foundry cho smart contract.

### Slide 16 – Payments: Two Separate Flows

🎤 **Minh** · ⏱ ~45 giây · mốc 8:20 → 9:05

**[Thao tác]** Dòng trên: tiền thuê giữa hai bên. Dòng dưới: tiền mua gói đăng tin cho nền tảng, ô giữa là hai cách trả (SePay hoặc ETH). Nhấn câu “HomeSpace không giữ tiền”.

> Thanh toán được tách thành hai luồng.
>
> Tiền cọc và tiền thuê: người thuê chuyển khoản thẳng cho chủ nhà qua mã VietQR, tải minh chứng lên, chủ nhà kiểm tra tiền thực nhận rồi xác nhận; HomeSpace chỉ ghi trạng thái, không giữ tiền. Nếu chủ nhà không phản hồi, hệ thống chỉ tự xác nhận sau hạn khi đã cảnh báo đủ thời gian và không có khiếu nại đang mở.
>
> Luồng thứ hai là chủ nhà mua gói đăng tin của nền tảng, qua SePay với IPN có xác thực, hoặc bằng ETH thử nghiệm qua contract EthPayment: backend ký báo giá theo chuẩn EIP-712 và chờ đủ 3 block xác nhận rồi mới kích hoạt gói.

### Slide 17 – User Interface

🎤 **Minh** · ⏱ ~30 giây · mốc 9:05 → 9:35

**[Thao tác]** Chỉ ảnh web bên trái trước, rồi 3 màn hình mobile từ trái sang phải.

> Đây là một số giao diện của hệ thống. Bên trái là trang danh sách nhà cho thuê trên website, có bộ lọc theo khu vực, giá, diện tích và loại hình.
>
> Bên phải là luồng trên ứng dụng mobile: người thuê xem mã VietQR để chuyển tiền giữ chỗ, chờ chủ nhà xác nhận đã nhận tiền, sau đó mở hồ sơ hợp đồng thuê. Phần demo trực tiếp nhóm sẽ trình bày sau phần thuyết trình.

### Slide 18 – Testing

🎤 **Minh** · ⏱ ~45 giây · mốc 9:35 → 10:20

**[Thao tác]** Đọc 6 con số theo hàng. Lưu ý nói rõ 5.445 là số ca KHAI BÁO.

> Về kiểm thử, mã nguồn khai báo 5.445 ca kiểm thử tự động trong 648 tệp trên các repository – đây là số ca khai báo, không phải số ca đã chạy đạt.
>
> Các bộ đã chạy và ghi nhận kết quả gồm: bộ 60 ca quy tắc nghiệp vụ của các service Spring Boot đạt 60 trên 60, chạy lại ngày 1 tháng 12; chuỗi chấm dứt hợp đồng sớm đạt 5 trên 5 ca Playwright; smart contract có 29 ca Foundry; AI Service có 904 ca offline đạt và 5 trên 5 lượt smoke với mô hình thật; ứng dụng mobile đạt 486 trên 486 bài. Riêng tích hợp eKYC và SmartCA hiện được kiểm thử với nhà cung cấp giả lập.

### Slide 19 – Rent Price Suggestion with Random Forest

🎤 **Minh** · ⏱ ~55 giây · mốc 10:20 → 11:15

**[Thao tác]** Trái: 3 bước của mô hình. Phải: hình giá theo vùng (Hình 4.12) rồi 3 con số; dừng ở ô cam 21,6%.

> Tiếp theo là mô hình gợi ý giá. Khi chủ nhà tạo tin, hệ thống gợi ý một mức giá tham khảo. Mỗi tin được chuyển thành 28 đặc trưng số như diện tích, vị trí, nội thất và tiện ích; Random Forest 200 cây dự đoán log giá trên mét vuông rồi nhân với diện tích. Mô hình chỉ được dùng khi tốt hơn cách tra bảng trung vị và có R² trên 0,8.
>
> Dữ liệu là 3.000 tin mô phỏng thuộc 31 phường; hình phía trên cho thấy giá trên mét vuông giảm dần từ trung tâm, vành đai đến ngoại thành. Trên 509 tin kiểm tra, MAPE là 9,7%, tốt hơn tra bảng 10,5%, R² đạt 0,973. Ở bốn phường mới, mô hình kém hơn, 21,6% so với 11,3%, vì tra bảng biết vùng giá của phường còn mô hình chỉ suy ra từ tọa độ.

### Slide 20 – Price Model: Evaluation Figures

🎤 **Minh** · ⏱ ~30 giây · mốc 11:15 → 11:45

**[Thao tác]** Slide sơ đồ: trình bày lướt, chỉ theo các số, không đọc chi tiết trên hình. Chỉ hình trái (các điểm bám đường chéo đỏ), rồi hình phải (thanh “Location” dài nhất).

> Hình bên trái: giá dự đoán bám sát đường chéo giá thực tế trên tập kiểm tra. Hình bên phải: xáo trộn nhóm vị trí làm MAPE tăng thêm 46,1 điểm, nên vị trí là yếu tố quyết định giá.
>
> Vì dữ liệu là mô phỏng, kết quả này kiểm chứng quy trình, chưa phải độ chính xác trên thị trường thật; chủ nhà vẫn là người quyết định giá.

### Slide 21 – Results vs. Evaluation Criteria

🎤 **Minh** · ⏱ ~30 giây · mốc 11:45 → 12:15

**[Thao tác]** Lướt 6 thẻ; dừng ở hai thẻ “Partial” màu cam và nói thẳng lý do.

> Đối chiếu với sáu tiêu chí đặt ra ở chương 1: nghiệp vụ, kiến trúc, bảo mật và chất lượng đạt. Luồng thuê đầy đủ chạy trên web, mobile và backend, và hệ thống đã triển khai tại homespace.id.vn.
>
> Hai tiêu chí đạt một phần là AI – chưa đo chỉ số RAG trên dữ liệu thật – và hợp đồng – SmartCA mới kiểm thử với nhà cung cấp giả lập.

### Slide 22 – Limitations and Future Work

🎤 **Minh** · ⏱ ~45 giây · mốc 12:15 → 13:00

**[Thao tác]** Đọc theo từng hàng: hạn chế bên trái → hướng xử lý bên phải. Cuối slide quay sang Tuấn, đưa tay mời.

> Nhóm nhìn nhận bốn hạn chế chính, mỗi hạn chế có hướng xử lý.
>
> Một, eKYC và SmartCA mới kiểm thử với nhà cung cấp giả lập; bước tiếp theo là nghiệm thu trên môi trường VNPT thật. Hai, mô hình giá học trên dữ liệu mô phỏng; cần thu thập ít nhất 1.500 tin thật thuộc ít nhất 8 phường để huấn luyện lại. Ba, chất lượng trợ lý AI chưa đo trên dữ liệu thật; nhóm sẽ chạy đủ 86 case nghiệm thu và đo Recall@k, độ bám nguồn. Bốn, hệ thống chưa kiểm thử tải; cần bổ sung k6 hoặc JMeter, giám sát tập trung và dịch vụ audit cho thao tác quản trị.
>
> Phần cuối, xin mời bạn Tuấn.

> 🔁 **Chuyển người nói: Minh → Tuấn.** Minh lùi sang bên, đưa remote cho Tuấn; Tuấn bước lên vị trí trung tâm trước khi nói câu đầu.

### Slide 23 – Demo Scenario

🎤 **Tuấn** · ⏱ ~25 giây · mốc 13:00 → 13:25

**[Thao tác]** Tuấn bước lên. Giới thiệu ngắn, chưa demo. Demo trình bày sau 15 phút thuyết trình.

> Cảm ơn Minh. Sau phần thuyết trình, nhóm sẽ demo một kịch bản xuyên suốt ba bước: chủ nhà đăng tin và tham khảo giá gợi ý; người thuê tìm tin, trao đổi, đề xuất giá và gửi yêu cầu thuê; cuối cùng hai bên hoàn tất eKYC, tạo hợp đồng, ký số và kiểm tra chữ ký.

### Slide 24 – Thank you · Q&A

🎤 **Tuấn** · ⏱ ~15 giây · mốc 13:25 → 13:40

**[Thao tác]** Cả hai đứng cạnh nhau, cùng cúi chào sau câu cuối. Chờ hội đồng đặt câu hỏi.

> Phần trình bày của nhóm em đến đây là kết thúc. Nhóm em xin chân thành cảm ơn quý thầy cô đã lắng nghe, và rất mong nhận được câu hỏi, góp ý của hội đồng.

---

## 4. Hỏi đáp

Phần hỏi đáp và giải thích khái niệm đã được tách sang file riêng **`HomeSpace_GiaiThich_KhaiNiem_HoiDap.md`**.

---

## 5. Những điểm dễ nói sai cần nhớ

- **5.445** là số ca kiểm thử *khai báo*, không nói là "đã chạy đạt 5.445 ca".
- Mô hình giá: **9,7% vs 10,5%** (tin chưa thấy), **21,6% vs 11,3%** (bốn phường mới), **R² = 0,973**, dữ liệu **3.000 tin mô phỏng, 31 phường**.
- eKYC và SmartCA **mới kiểm thử với nhà cung cấp giả lập**; khi demo phần ký số, nói rõ đây là môi trường giả lập.
- Blockchain chỉ chứng minh **tính toàn vẹn byte của tệp**, không chứng minh danh tính hay quyền sở hữu nhà.
- HomeSpace **không giữ tiền thuê**; ETH chỉ dùng trên Sepolia để mua gói đăng tin.
- Khi nói về kiến trúc, dùng thống nhất từ **microservices** theo báo cáo.

