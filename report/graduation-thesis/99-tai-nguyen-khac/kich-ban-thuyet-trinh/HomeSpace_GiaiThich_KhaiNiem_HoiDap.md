# HomeSpace – Giải thích khái niệm & Hỏi đáp chuẩn bị bảo vệ

Tài liệu ôn tập cho **Tuấn** và **Minh** trước buổi bảo vệ. Dựa trên báo cáo khóa luận `HomeSpace_BaoCaoKhoaLuanTotNghiep.docx`, slide `HomeSpace_Slide.pptx` (24 trang) và một số điểm kiểm tra trực tiếp trong mã nguồn (ghi rõ *“theo mã nguồn”*).

**Cách đọc**

- **Phần 0:** HomeSpace trong 60 giây và bảng con số phải thuộc.
- **Phần A:** giải thích các khái niệm khó, theo nhóm. Mỗi mục gồm: là gì, ai làm ra, HomeSpace dùng nó thế nào, ví dụ dễ hiểu.
- **Phần B:** dự đoán câu hỏi của hội đồng, kèm câu trả lời mẫu và người trả lời.
- **Phần C:** cách xử lý câu hỏi khó, câu hỏi không có trong báo cáo, và các câu nhóm phải tự điền.

**Ký hiệu**

- `(Mục x.y)` là mục trong báo cáo để mở ra khi cần dẫn chứng.
- ⚠ là điểm nhạy cảm: phải trả lời trung thực, hoặc nhóm cần tự xác nhận lại trước buổi bảo vệ.
- *Kiến thức chung* là phần giải thích không có trong báo cáo, dùng để hiểu. Khi trả lời hội đồng, ưu tiên nói theo báo cáo.

**Phân công trả lời** (theo slide mỗi người trình bày; người còn lại bổ sung nếu cần):

| Người | Chủ đề phụ trách |
|---|---|
| 🎤 **Tuấn** (slide 1–12, 23–24) | Bài toán, mục tiêu, phạm vi, use case, hành trình thuê, kiến trúc, bảo mật/Keycloak/eKYC, dữ liệu, triển khai CI/CD, trợ lý AI (RAG), demo |
| 🎤 **Minh** (slide 13–22) | Hợp đồng điện tử, ký số SmartCA, blockchain, thanh toán (VietQR/SePay/ETH), giao diện, kiểm thử, mô hình giá Random Forest, kết quả và tiêu chí, hạn chế và hướng phát triển |

---

## PHẦN 0. HomeSpace trong 60 giây

> HomeSpace là nền tảng PropTech cho thuê nhà, số hóa trọn hành trình: tìm nhà (bộ lọc, bản đồ, trợ lý AI) → đặt lịch xem → chat/gọi → gửi yêu cầu thuê → chuyển khoản cọc qua VietQR có xác nhận → tạo hợp đồng điện tử theo phiên bản → ký số tuần tự qua VNPT SmartCA → lưu bằng chứng toàn vẹn PDF (hash SHA-256) trên Ethereum Sepolia → quản lý hóa đơn, gia hạn, chấm dứt và quyết toán.
>
> Hệ thống có ba client: website Next.js, cổng quản trị React/Vite và app React Native. Backend theo kiến trúc microservices: các service Spring Boot (User, Listing, Storage, Payment, Contract), NestJS (Chat, News, Notification) và FastAPI (AI). Phía trước có API Gateway, Eureka và Keycloak; sự kiện đi qua Kafka với outbox; dữ liệu nằm ở PostgreSQL, pgvector, MongoDB, Redis và S3.
>
> AI gồm hai phần: trợ lý RAG kết hợp công cụ đọc dữ liệu theo quyền, và mô hình Random Forest gợi ý giá thuê.

### Bảng con số phải thuộc

| Chủ đề | Con số | Nguồn |
|---|---|---|
| Quy mô | 34 use case · 3 client · 9 service nghiệp vụ + Gateway + Discovery · 13 repository | Bảng 3.2, 4.2 |
| Kiểm thử khai báo | **5.445 ca / 648 tệp** (đếm ngày 01/12/2026). Đây **không phải** tỷ lệ đạt | Bảng 4.5 |
| Kiểm thử đã chạy | 60/60 ca Spring Boot (01/12/2026) · 5/5 Playwright (chấm dứt sớm) · 486/486 mobile (26/11/2026) · 904 ca AI offline + 5/5 smoke với gpt-4.1-mini · 29 ca Foundry · 31 bài tích hợp VNPT (provider giả lập) | Mục 4.5 |
| Chưa chạy | 86 case nghiệm thu AI với dữ liệu thật · UAT AI · kiểm thử tải/hiệu năng · SmartCA và eKYC thật | Bảng 4.8, Mục 5.3 |
| Blockchain | Sepolia, chainId **11155111** · **3** proof thật · **29** ca Foundry (16 Registry + 10 EthPayment + 3 script) · ETH chờ **3 block** xác nhận | Mục 4.4.4, 4.5.3 |
| RAG | **23** tài liệu · đoạn ~**350** token (chồng **50**, tối đa **450**) · embedding **384** chiều (multilingual-e5-small) · lấy tối đa **5** đoạn, độ tương đồng **≥ 0,80** | Mục 4.4.6 |
| LLM | **gpt-4o-mini** trả lời RAG · **gpt-4.1-mini** lập kế hoạch gọi công cụ và trình bày tin | Mục 4.4.6 |
| Khách chưa đăng nhập | **3** câu hỏi/phiên · ngữ cảnh lưu **1** giờ · **20** yêu cầu/phút · **120** yêu cầu/ngày | Mục 4.4.6 |
| Dữ liệu giá | **3.000** tin mô phỏng · **31** phường (9 trung tâm, 13 vành đai, 9 ngoại thành) · 1.000 tin mỗi loại hình · **28** đặc trưng · ~2% tin cố ý lệch giá | Mục 4.4.5 |
| Mô hình giá | Random Forest **200** cây, min_samples_leaf = 2, dự đoán **log(giá/m²)** | Mục 4.4.5 |
| Chia dữ liệu | Giữ riêng **4** phường (**424** tin) · 2.543 tin còn lại chia 80/20 thành **2.034** huấn luyện và **509** kiểm tra | Mục 4.4.5 |
| Kết quả giá | Tin chưa thấy: **MAPE 9,7%** (tra bảng 10,5%) · **R² 0,973** · MAE ≈ 1,19 triệu đ. Bốn phường mới: **21,6%** (tra bảng 11,3%) · R² 0,902 | Bảng 4.7 |
| Điều kiện xuất bản mô hình | MAPE ≤ tra bảng **và** R² > **0,8** | Mục 4.4.5 |
| Permutation importance | Nhóm Vị trí **+46,1** điểm MAPE · Loại hình +1,3 · Mặt tiền +1,2 · Nội thất +1,1 · Diện tích đất +0,9 · Số tầng +0,7 | Mục 4.5.4 |
| Huấn luyện lại với dữ liệu thật | ≥ **1.500** tin thật thuộc ≥ **8** phường | Mục 4.5.4, 5.4 |
| Gói đăng tin | **3** lượt miễn phí/**30** ngày · Starter/Pro/Business chu kỳ 30 ngày · mua thêm **1–10** lượt, hạn **90** ngày | Bảng 1.1 |
| Thương lượng giá | Đề xuất ≥ **70%** giá niêm yết · chủ nhà phản hồi trong **72** giờ | Mục 4.4.1 |
| Chat | URL xem tệp hết hạn sau **5** phút | Mục 4.4.3 |
| Triển khai | **8** workflow GitHub Actions phát hành image · 1 máy AWS EC2 + Dokploy · 2 frontend trên Vercel · 6 tên miền | Mục 4.6 |

---

## PHẦN A. Giải thích khái niệm

### A1. Kiến trúc phần mềm và giao tiếp

#### Microservices (kiến trúc vi dịch vụ)
- **Là gì:** chia ứng dụng thành nhiều service nhỏ theo năng lực nghiệp vụ. Mỗi service có dữ liệu riêng, giao tiếp qua mạng (HTTP, sự kiện) và có thể triển khai độc lập.
- **Ai làm ra:** là một phong cách kiến trúc, không phải sản phẩm. Bài viết kinh điển của James Lewis và Martin Fowler (2014) là tài liệu [5] trong báo cáo.
- **Trong HomeSpace:**
  - Các service: User, Listing, Storage, Payment, Contract (Spring Boot); Chat, News, Notification (NestJS); AI (FastAPI).
  - Hạ tầng kèm theo: Gateway và Discovery. (Mục 2.1)
- **Hiểu nhanh:** như một tòa nhà chia thành nhiều phòng chuyên môn (kế toán, pháp chế, lễ tân…). Mỗi phòng giữ hồ sơ của mình và làm việc với nhau qua “giấy tờ chính thức” (API) chứ không tự vào tủ hồ sơ của phòng khác.
- ⚠ **Theo mã nguồn:**
  - Năm service Java là các **module Maven** trong repo `hs-core-api`.
  - Chúng được đóng gói chung vào ứng dụng `hs-api-service`: **một** tiến trình, **một** Docker image, **một** cấu hình `DATASOURCE_URL`.
  - Hình kiến trúc trong báo cáo ghi “Core API – Modular backend”.
  - Xem cách trả lời ở câu B3.2.

#### Monolith (ứng dụng đơn khối) và Modular monolith
- **Monolith:** toàn bộ ứng dụng là một khối, triển khai một lần. Ưu điểm: dễ khởi tạo, gọi hàm nội bộ nhanh. Nhược điểm: khó mở rộng hay phát hành từng phần độc lập. (Mục 2.17)
- **Modular monolith:** vẫn là một khối triển khai, nhưng bên trong chia module với ranh giới rõ, nên sau này có thể tách thành service riêng. *Kiến thức chung.*

#### API, REST, HTTP/HTTPS, DTO
- **API:** “cửa giao tiếp” để chương trình này gọi chương trình khác.
- **REST:** cách thiết kế API theo tài nguyên (`GET /listings/123`).
- **HTTPS:** HTTP có mã hóa TLS.
- **DTO:** đối tượng chứa dữ liệu trả về cho client, tách khỏi cấu trúc bảng trong database.
- **Trong HomeSpace:**
  - Client → Gateway qua HTTPS/REST.
  - Service Spring Boot đi theo luồng controller → service → repository → DTO. (Mục 2.3, Bảng 2.2)

#### API Gateway – Spring Cloud Gateway
- **Là gì:** cổng vào duy nhất của mọi API backend. Gateway định tuyến yêu cầu đến đúng service và áp dụng các bộ lọc chung: xác thực, CORS, giới hạn lưu lượng, timeout.
- **Ai làm ra:** Spring Cloud Gateway thuộc hệ sinh thái Spring (nhóm Spring, trước thuộc Pivotal/VMware, nay thuộc Broadcom).
- **Trong HomeSpace:**
  - Địa chỉ: `api.homespace.id.vn`.
  - Gateway xác minh token Keycloak, giới hạn lưu lượng theo IP bằng Redis, chuyển danh tính đã xác minh vào trong.
  - Quyền trên từng tài nguyên vẫn do service nghiệp vụ kiểm tra lần nữa. (Mục 2.2, Bảng 2.3)
- **Hiểu nhanh:** quầy lễ tân tòa nhà kiểm tra thẻ ra vào và chỉ đường. Còn được mở tủ hồ sơ nào thì phòng ban tự quyết.

#### Service Discovery – Eureka
- **Là gì:** “danh bạ” cho các service. Service khởi động thì đăng ký địa chỉ của mình; Gateway hỏi danh bạ để biết gửi yêu cầu tới đâu, không phải ghi cứng IP.
- **Ai làm ra:** Netflix (bộ Netflix OSS), được tích hợp vào Spring Cloud Netflix.
- **Trong HomeSpace:** Discovery Server chạy ở cổng 8761 trong môi trường phát triển. (Mục 2.1, 4.1.2)

#### Giao tiếp đồng bộ và bất đồng bộ
- **Đồng bộ (HTTP):** gọi xong chờ kết quả ngay. Dùng cho truy vấn và quyết định nghiệp vụ cần phản hồi tức thì.
- **Bất đồng bộ (Kafka):** bên phát gửi sự kiện rồi đi tiếp; bên nhận xử lý sau. Dùng cho thông báo, đồng bộ tài khoản, xuất bản tin tức. (Mục 2.1.2, 2.17)
- **Hiểu nhanh:** gọi điện thoại (đồng bộ) so với gửi thư vào hộp thư (bất đồng bộ).

#### Apache Kafka (topic, producer, consumer, offset, DLT)
- **Là gì:** nền tảng truyền sự kiện phân tán.
  - Producer ghi sự kiện vào **topic**; consumer đọc ra.
  - **Offset** là vị trí đã đọc tới.
  - Nếu xử lý lỗi trước khi ghi nhận offset, consumer có thể nhận lại bản ghi, nên **phải chống xử lý trùng**.
  - **DLT (Dead Letter Topic)** là topic chứa các sự kiện lỗi không xử lý được.
- **Ai làm ra:** LinkedIn phát triển (2011), nay thuộc Apache Software Foundation.
- **Trong HomeSpace:**
  - Topic `keycloak-user-events` đồng bộ tài khoản từ Keycloak sang User Service.
  - Kafka còn chuyển sự kiện hồ sơ (User → Chat), `NEWS_PUBLISHED` và `CHAT_ALERT_REQUESTED`.
  - Các yêu cầu thông báo đi tới Notification. (Mục 2.1.2, Bảng 3.5)

#### Transactional Outbox (mẫu outbox)
- **Là gì:** khi lưu thay đổi nghiệp vụ, ghi thêm “yêu cầu phát sự kiện” vào bảng outbox **trong cùng transaction**. Một publisher đọc outbox và phát lên Kafka sau khi commit.
- **Vì sao:** tránh tình huống dữ liệu đã lưu nhưng thông báo bị mất, hoặc thông báo đã gửi mà dữ liệu lại bị rollback.
- **Trong HomeSpace:** User, Listing, Payment và Contract ghi outbox. Notification chống trùng theo cặp `recipientId/sourceEventId` và chỉ commit offset sau khi đã lưu feed. (Mục 2.1.2, 4.4.3)
- **Hiểu nhanh:** ghi việc cần báo vào sổ ngay lúc chốt giao dịch. Người đưa thư cứ theo sổ mà gửi, gửi lỗi thì gửi lại; người nhận gạch tên thư đã nhận để không nhận hai lần.

#### Idempotency (chống trùng / xử lý lặp an toàn)
- **Là gì:** xử lý cùng một yêu cầu hay sự kiện nhiều lần vẫn cho kết quả như xử lý một lần.
- **Trong HomeSpace:** áp dụng cho sự kiện Kafka, IPN SePay gửi lại, `paymentId` một lần của ETH, và yêu cầu ký trùng. (Mục 2.14, 4.4.4)

#### WebSocket và Socket.IO
- **WebSocket:** kênh kết nối hai chiều luôn mở giữa trình duyệt và server, là chuẩn IETF RFC 6455.
- **Socket.IO:** thư viện xây trên WebSocket, thêm sự kiện, “room” và tự kết nối lại. Do Guillermo Rauch khởi tạo.
- **Trong HomeSpace:**
  - Dùng cho tin nhắn chat, typing, presence, đã đọc, signaling cuộc gọi và thông báo realtime (`notification.homespace.id.vn`).
  - Socket.IO **không thay** việc lưu lịch sử: tin nhắn lưu MongoDB trước, mất kết nối thì client tải lại. (Mục 2.7)

#### Signaling và Agora
- **Signaling:** trao đổi tín hiệu để thiết lập cuộc gọi (ai gọi ai, chấp nhận hay từ chối), đi qua Socket.IO.
- **Agora:** dịch vụ thương mại (Agora, Inc.) truyền âm thanh và video thời gian thực. HomeSpace dùng Agora cho luồng thoại/video. (Mục 2.7)

#### Firebase Cloud Messaging (FCM) và Resend
- **FCM** (của Google): gửi push notification tới điện thoại. HomeSpace có push native trên **Android**.
- **Resend:** dịch vụ API gửi email.
- Notification gửi qua realtime, push, email theo lựa chọn nhận của người dùng. (Mục 4.4.3)

### A2. Nền tảng và framework

| Công nghệ | Là gì · Ai làm ra | HomeSpace dùng cho |
|---|---|---|
| **Java 21 + Spring Boot 4.1.0** | Framework Java tự cấu hình theo dependency; nhóm Spring (Pivotal → VMware → Broadcom) | User, Listing, Storage, Payment, Contract (Bảng 4.1) |
| **JPA / Hibernate / ORM** | ORM ánh xạ đối tượng Java ↔ bảng SQL. JPA là chuẩn (Jakarta EE); Hibernate là bản hiện thực phổ biến (Red Hat) | Truy cập PostgreSQL của các service Java |
| **NestJS** | Framework Node.js/TypeScript tổ chức theo module, controller, provider; tác giả Kamil Myśliwiec | Chat, News, Notification (Mục 2.4) |
| **FastAPI (Python 3.12)** | Framework API Python dùng khai báo kiểu để kiểm tra dữ liệu và sinh OpenAPI; tác giả Sebastián Ramírez | AI Service (Mục 2.5) |
| **React 19** | Thư viện giao diện theo component; Meta | Web, admin |
| **Next.js 16.3.0 (App Router)** | Framework React có định tuyến theo thư mục, render phía server; Vercel | Website người dùng `homespace.id.vn` |
| **Vite** | Công cụ build frontend nhanh; Evan You | Cổng quản trị `admin.homespace.id.vn` |
| **React Native + Expo** | Viết app di động bằng React; React Native của Meta, Expo là bộ công cụ build | App mobile |
| **TypeScript** | JavaScript có kiểu tĩnh; Microsoft | Toàn bộ frontend, NestJS |
| **Tailwind CSS, Redux Toolkit** | Tailwind: CSS dạng tiện ích. Redux Toolkit: quản lý trạng thái | Web, admin |
| **Solidity, EVM** | Ngôn ngữ viết smart contract chạy trên Ethereum Virtual Machine | ContractDocumentRegistry, EthPayment |
| **Gotenberg 8** | Dịch vụ mã nguồn mở chạy trong Docker, chuyển tài liệu sang PDF (dùng Chromium/LibreOffice) | Kết xuất PDF hợp đồng trước khi ký (Mục 4.1.4) |
| **Vietmap snapshot** | Dữ liệu danh mục tỉnh/thành, phường/xã của Vietmap (công ty bản đồ Việt Nam) | Bộ lọc địa điểm của website (Mục 4.1.3) |

**Vì sao ba ngôn ngữ backend?** Mục 1.2.2 trả lời:
- Spring Boot cho nghiệp vụ giao dịch (transaction, ràng buộc dữ liệu).
- NestJS cho hội thoại và thông báo thời gian thực (mạnh về I/O, sự kiện, Socket.IO).
- FastAPI cho AI (hệ sinh thái Python: sentence-transformers, scikit-learn, OpenAI SDK).

### A3. Dữ liệu và lưu trữ

#### PostgreSQL, transaction, ACID
- **PostgreSQL:** hệ quản trị CSDL quan hệ mã nguồn mở. Bắt nguồn từ dự án POSTGRES ở ĐH California, Berkeley; nay do PostgreSQL Global Development Group phát triển.
- **Transaction:** gom nhiều thao tác thành một khối: cùng thành công hoặc cùng bị hủy.
- **ACID:** bốn tính chất của transaction:
  - Atomicity: trọn vẹn.
  - Consistency: nhất quán.
  - Isolation: cô lập.
  - Durability: bền vững.
- **Trong HomeSpace:** lưu người dùng, tin đăng, lịch hẹn, hợp đồng, thanh toán, audit. (Bảng 2.7)

#### MongoDB (document database)
- **Là gì:** CSDL lưu bản ghi dạng document JSON, cấu trúc linh hoạt, cho phép lồng nhau. Do MongoDB Inc. phát triển.
- **Trong HomeSpace:** hội thoại chat, tin tức, feed thông báo, hội thoại AI (`ai_conversations`, `ai_guest_limits`). **Không** dùng làm nguồn quyết định giao dịch. (Mục 2.8, 2.17)

#### Redis
- **Là gì:** kho dữ liệu trong bộ nhớ, rất nhanh, có thời hạn sống (TTL). Tác giả gốc Salvatore Sanfilippo; nay thuộc Redis Ltd.
- **Trong HomeSpace:** giới hạn lưu lượng tại Gateway và trạng thái ngắn hạn. (Bảng 2.7)

#### S3 / Object storage và URL có thời hạn (presigned URL)
- **S3** là dịch vụ lưu tệp của Amazon Web Services. “Tương thích S3” nghĩa là dùng cùng giao thức.
- **URL có thời hạn:** đường dẫn tải tệp chỉ dùng được trong một khoảng thời gian (chat là 5 phút).
- **Trong HomeSpace:** ảnh, minh chứng chuyển khoản, PDF hợp đồng, tệp chat. Storage Service giữ metadata và kiểm tra quyền trước khi cấp URL. (Mục 2.8, 4.4.3)
- **Version ID:** mỗi lần ghi đè tệp, S3 sinh một phiên bản mới. HomeSpace lưu Version ID để chỉ đúng bản tệp đã ký hoặc đã gửi.

#### pgvector, embedding, độ tương đồng cosine
- **Embedding:** biến một đoạn văn bản thành một vector số (HomeSpace dùng 384 chiều). Hai đoạn càng gần nghĩa thì hai vector càng “cùng hướng”.
- **Cosine similarity:** đo góc giữa hai vector, càng gần 1 càng giống nghĩa.
- **pgvector:** extension mã nguồn mở (tác giả Andrew Kane) cho PostgreSQL lưu vector và tìm vector gần nhất.
- **Trong HomeSpace:** bảng `knowledge_chunks` lưu các đoạn tri thức AI và embedding của chúng. (Mục 2.8, 3.4.1)

#### ERD, Class Diagram, snapshot, versioning
- **ERD:** sơ đồ thực thể – quan hệ của dữ liệu, do Peter Chen đề xuất năm 1976. Báo cáo có 4 ERD: Listing, Contract, Payment, tri thức AI (Hình 3.14–3.17). **Slide 9** chiếu ERD miền Contract.
- **Snapshot:** “chụp lại” dữ liệu tại một thời điểm. Hợp đồng lưu snapshot thông tin định danh từ KYC, để sau này người dùng sửa hồ sơ thì hợp đồng không đổi theo. (Mục 4.4.2)
- **Versioning:** mỗi lần sửa nội dung hợp đồng tạo phiên bản mới (`contract_revisions`). Chữ ký gắn với **đúng một phiên bản**. (Mục 2.12)

### A4. Bảo mật, danh tính, dữ liệu cá nhân

#### Keycloak, OAuth 2.0, OpenID Connect (OIDC), JWT
- **OAuth 2.0** (chuẩn IETF RFC 6749): cơ chế **cấp quyền truy cập** tài nguyên bằng token.
- **OpenID Connect** (OpenID Foundation): lớp **xác thực người dùng** xây trên OAuth 2.0, cho biết “người này là ai”.
- **JWT** (RFC 7519): token dạng JSON có chữ ký số. Bên nhận kiểm tra chữ ký, thời hạn, rồi mới tin danh tính trong đó.
- **Keycloak:** phần mềm quản lý danh tính mã nguồn mở. Red Hat khởi xướng, nay là dự án của CNCF. Keycloak lo đăng nhập, phát token, quản lý phiên.
- **Trong HomeSpace:**
  - Địa chỉ: `auth.homespace.id.vn`.
  - Web, mobile và admin đăng nhập qua Keycloak; admin có client riêng.
  - Gateway xác minh JWT. Mật khẩu và phiên không nằm trong database nghiệp vụ. (Mục 2.9)
- **Hiểu nhanh:** Keycloak là phòng cấp thẻ. JWT là tấm thẻ có dấu mộc chống làm giả. Gateway soi dấu mộc. Còn được vào phòng nào thì từng phòng xét theo danh sách của mình.

#### RBAC và kiểm tra quyền theo tài nguyên
- **RBAC:** phân quyền theo vai trò (ADMIN, người dùng…).
- **Kiểm tra quyền theo tài nguyên:** ngoài vai trò, phải đúng quan hệ sở hữu. Ví dụ chỉ hai bên của hợp đồng mới xem được hợp đồng đó.
- HomeSpace dùng cả hai, vì một tài khoản vừa có thể là chủ nhà ở giao dịch này vừa là người thuê ở giao dịch khác. (Mục 2.9)

#### CORS, rate limiting, TLS
- **CORS:** quy tắc trình duyệt cho phép trang web ở tên miền A gọi API ở tên miền B. Gateway cấu hình danh sách được phép.
- **Rate limiting:** giới hạn số yêu cầu theo IP trong một khoảng thời gian, chống spam và tấn công dồn dập (Redis tại Gateway).
- **TLS/HTTPS:** mã hóa đường truyền. Chứng chỉ cấp miễn phí bởi **Let’s Encrypt** (tổ chức phi lợi nhuận ISRG).

#### eKYC, OCR, kiểm tra sống (liveness), so khớp khuôn mặt
- **eKYC** (Electronic Know Your Customer): xác minh danh tính điện tử.
- **OCR:** đọc chữ trên ảnh căn cước.
- **Liveness:** kiểm tra người thật đang đứng trước camera, không phải ảnh in hay video.
- **Face match:** so khuôn mặt với ảnh trên giấy tờ.
- **Ai làm ra:** dịch vụ **VNPT eKYC** của Tập đoàn VNPT.
- **Trong HomeSpace:**
  - SDK VNPT chạy trên web (trang `/kyc`). Mobile mở trang này trong trình duyệt rồi nhận kết quả qua deep link.
  - User Service gọi các bước OCR, liveness, face match và **tự đánh giá bằng chứng của phiên**, không tin “cờ thành công” do trình duyệt gửi.
  - Admin có quyền `KYC_MANAGE` được nhập xác minh thủ công, gắn nguồn **ADMIN**. (Mục 2.10)
- ⚠ eKYC mới được kiểm thử với **provider giả lập**. (Mục 5.3)

#### PII và Luật Bảo vệ dữ liệu cá nhân
- **PII:** thông tin nhận dạng cá nhân (họ tên, số căn cước, ảnh mặt…).
- **Căn cứ pháp lý:** Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15 và Nghị định 356/2025/NĐ-CP. Hai văn bản yêu cầu xử lý đúng mục đích, lưu trong thời hạn phù hợp, có biện pháp bảo vệ.
- **Trong HomeSpace:**
  - Ảnh giấy tờ chỉ chuyển tiếp trong request, **không lưu S3**.
  - Dữ liệu định danh được **mã hóa**.
  - Số căn cước kiểm tra trùng bằng **giá trị băm có khóa**. *Kiến thức chung:* dạng phổ biến là HMAC; báo cáo không nêu thuật toán cụ thể.
  - Không đưa PII lên AI hay blockchain. (Bảng 2.9)

### A5. Hợp đồng điện tử và chữ ký số

#### Hợp đồng điện tử, thông điệp dữ liệu
- Theo **Luật Giao dịch điện tử số 20/2023/QH15**, hợp đồng điện tử là thông điệp dữ liệu.
- Để có giá trị như bản gốc, thông điệp phải bảo đảm **tính toàn vẹn** và **khả năng truy cập**. (Mục 1.5, 2.12)

#### Chữ ký số, CA, chứng thư số
- **Chữ ký số:** dùng cặp khóa. Người ký dùng **khóa bí mật** ký lên “dấu vân tay” (hash/digest) của tài liệu; ai cũng kiểm tra được bằng **khóa công khai** trong chứng thư. Nếu tài liệu bị sửa dù một byte, chữ ký không còn hợp lệ.
- **CA (tổ chức chứng thực):** đơn vị được cấp phép phát hành chứng thư số, xác nhận “khóa công khai này thuộc về người này”. VNPT là một CA.
- **Hiệu lực chứng thư:** theo Nghị định 23/2025/NĐ-CP, chứng thư có hiệu lực khi chưa hết hạn, chưa bị tạm dừng hoặc thu hồi. (Mục 1.5)
- **Hiểu nhanh:** chữ ký tay chỉ là hình vẽ, ai cũng bắt chước được. Chữ ký số gắn toán học với đúng nội dung tài liệu và đúng người có chứng thư.

#### VNPT SmartCA và ký digest
- **SmartCA:** dịch vụ **ký số từ xa** của VNPT. *Kiến thức chung:* khóa bí mật do VNPT quản lý; người ký xác nhận yêu cầu trên ứng dụng VNPT SmartCA của mình.
- **Digest:** giá trị băm của nội dung PDF. HomeSpace gửi **digest** chứ không gửi cả tệp.
- **Luồng trong HomeSpace:**
  1. Chọn chứng thư.
  2. Gửi yêu cầu ký digest.
  3. Người ký xác nhận trên app SmartCA.
  4. Backend **polling** (hỏi định kỳ) kết quả.
  5. Nhúng chữ ký vào PDF, kiểm tra, lưu theo phiên bản.
- **Thứ tự ký:** chủ nhà ký trước, người thuê ký lên PDF đã có chữ ký chủ nhà.
- **Kiểm tra định danh:** đối chiếu số căn cước của người ký với chứng thư; không khớp thì không lưu bản ký. (Mục 2.12, UC018)
- ⚠ SmartCA mới kiểm thử với **provider giả lập**, chưa nghiệm thu với tenant VNPT thật. (Mục 5.3)

#### Polling
- Hỏi lại trạng thái theo chu kỳ cho các tác vụ có độ trễ (SmartCA, receipt blockchain), thay vì chờ callback.

#### Các trạng thái hợp đồng hay gặp
- `SIGNED_FINAL`: đủ hai chữ ký.
- `ACTIVE`: hợp đồng có hiệu lực.
- Proof blockchain đi qua các trạng thái `PENDING` → `SUBMITTED` → `CONFIRMED` hoặc `FAILED`.
- Chấm dứt sớm đi qua `AGREED` → `RETURNED` → quyết toán. (UC018, Mục 4.4.4, Bảng 4.4)

#### Phụ lục, gia hạn, chấm dứt sớm, quyết toán, khiếu nại nhóm Bàn giao
- **Phụ lục:** sau khi hợp đồng có hiệu lực, mọi thay đổi điều kiện đi qua phụ lục, không sửa thẳng hợp đồng.
- **Quyết toán:** tính lại tiền cọc và tiền thuê khi kết thúc. Tạo nghĩa vụ hoàn tiền **không đồng nghĩa** tiền đã chuyển.
- **Khiếu nại:** admin kết luận tối đa hai lượt; kết luận **không tự** xác nhận tiền hay sửa hợp đồng. (Mục 4.4.1)

### A6. Blockchain, Ethereum, ví MetaMask

#### Hàm băm (hash) và SHA-256
- **Là gì:** hàm biến dữ liệu bất kỳ thành một “dấu vân tay” cố định 256 bit (64 ký tự hex).
  - Cùng dữ liệu thì luôn cùng hash.
  - Sửa 1 byte thì hash đổi hoàn toàn.
  - Không suy ngược được dữ liệu từ hash.
  - Thực tế không thể tìm hai tệp khác nhau có cùng hash.
- **Ai làm ra:** thiết kế bởi NSA (Mỹ), công bố thành chuẩn bởi NIST (FIPS 180-4, tài liệu [25]).
- **Trong HomeSpace:** tính SHA-256 trên **toàn bộ byte** của PDF cuối đã ký. (Mục 2.13)
- **Hiểu nhanh:** như vân tay của tệp. Lưu vân tay chứ không lưu tệp, sau này ai đưa tệp ra cũng so được vân tay.

#### Blockchain, Ethereum, smart contract
- **Blockchain:** sổ cái phân tán. Giao dịch được gom thành khối nối tiếp nhau, nhiều máy cùng giữ bản sao, nên dữ liệu đã xác nhận gần như không thể sửa.
- **Ethereum:** blockchain công khai có thể chạy chương trình. Vitalik Buterin đề xuất năm 2013, ra mắt năm 2015, do cộng đồng và Ethereum Foundation phát triển.
- **Smart contract:** chương trình đặt trên blockchain, chạy đúng như mã đã viết; ai cũng đọc được.
- **Trong HomeSpace:** hai smart contract viết bằng **Solidity 0.8.30**:
  - **ContractDocumentRegistry**: ghi hash PDF.
  - **EthPayment**: nhận ETH thử nghiệm mua gói hội viên. (Mục 4.4.4)

#### Sepolia testnet, mainnet, layer 2, chainId
- **Mainnet:** mạng Ethereum chính, ETH có giá trị thật.
- **Testnet Sepolia:** mạng thử nghiệm, ETH **không có giá trị thị trường**, lấy miễn phí từ “faucet” (*kiến thức chung*). ChainId là **11155111**.
- **Layer 2:** mạng xây trên Ethereum để giao dịch rẻ hơn.
- HomeSpace dùng Sepolia. Chuyển lên mainnet hoặc layer 2 là hướng phát triển, cần đánh giá chi phí và pháp lý trước. (Mục 5.4)

#### Gas, wei, block xác nhận, receipt, event, Etherscan
- **Gas:** phí trả cho mạng để chạy giao dịch. Lưu càng nhiều dữ liệu càng tốn gas; đây là một lý do không đưa PDF lên chuỗi.
- **Wei:** đơn vị nhỏ nhất của ETH (1 ETH = 10¹⁸ wei).
- **Block xác nhận:** số khối đã nối sau khối chứa giao dịch; càng nhiều thì càng khó bị đảo ngược. HomeSpace chờ **3 block** trước khi cấp gói. *Kiến thức chung:* mỗi block khoảng 12 giây.
- **Receipt:** biên nhận kết quả giao dịch (thành công hay thất bại).
- **Event/log:** sự kiện smart contract phát ra, ví dụ `DocumentRegistered` hoặc `PaymentReceived`.
- **Etherscan:** trang tra cứu blockchain công khai (sepolia.etherscan.io).

#### ContractDocumentRegistry (các hàm chính)
- `registerDocument(documentId, documentHash)`: ghi hash, **không cho ghi đè**.
- `registerDocumentWithLineage(...)`: ghi kèm mã hồ sơ và loại tài liệu (hợp đồng cọc, hợp đồng thuê, phụ lục).
- `verifyDocument(...)`: hàm chỉ đọc, trả về khớp hay không khớp.
- **Ownable2Step** (của **OpenZeppelin**): chỉ ví owner của backend được ghi; chuyển quyền owner phải qua hai bước, bên nhận chấp nhận. (Mục 4.4.4)
- **On-chain chỉ có:** mã tài liệu, hash, mã hồ sơ, loại. **Không có:** PDF, PII, nội dung hợp đồng. (Bảng 2.12)

#### Foundry, fuzz test
- **Foundry:** bộ công cụ biên dịch và kiểm thử smart contract bằng Solidity, do Paradigm phát triển. Lệnh kiểm thử là `forge test`.
- **Fuzz test:** tự sinh hàng loạt đầu vào ngẫu nhiên để thử. HomeSpace có 2 ca fuzz cho đăng ký → xác minh. (Mục 4.5.3)

#### ETH, ví điện tử, MetaMask (✅ đã kiểm tra trong mã nguồn)
- **ETH (Ether):** đồng tiền gốc của Ethereum. Trên Sepolia là ETH thử nghiệm.
- **Ví (wallet):** phần mềm giữ **khóa bí mật** của người dùng. **Địa chỉ ví** (dạng `0x…` 40 ký tự hex) giống số tài khoản; khóa bí mật giống mật khẩu ký giao dịch, không bao giờ đưa ai.
- **MetaMask:** ví Ethereum phổ biến nhất, của công ty **Consensys** (Mỹ), ra mắt 2016. Có extension trình duyệt và app điện thoại.
- **Theo mã nguồn, HomeSpace dùng MetaMask cả hai nơi:**
  - Web: `hs-web-app/lib/membership-eth-payment.ts` đọc `window.ethereum`, ưu tiên provider có `isMetaMask`.
  - Mobile: `hs-mobile-app/src/lib/metamask-wallet.native.ts` dùng thư viện `@metamask/connect-evm`.
- **Luồng trên web:**
  1. Nút **“Kết nối MetaMask và lấy báo giá”**. Ví tự chuyển sang mạng Sepolia, chưa có mạng thì tự thêm.
  2. Backend gửi **thông điệp thách thức (challenge)**. Người dùng ký bằng `personal_sign` để chứng minh mình sở hữu ví. Ký thông điệp này không tốn phí.
  3. Backend trả **báo giá ký theo EIP-712** gồm ví trả, ví nhận, số wei, hạn báo giá, `paymentId`.
  4. Bấm **“Xác nhận giao dịch trong MetaMask”** để gọi hàm `pay` của EthPayment.
  5. Backend kiểm tra receipt, event `PaymentReceived` và chờ đủ **3 block**, rồi đơn chuyển PAID. Listing cấp lượt, Payment phát hành biên nhận PDF.
- **Tỷ giá (theo mã nguồn `EthVndPriceService`):**
  - Số wei được quy đổi từ giá VND theo giá ETH/VND lấy từ **API CoinGecko**.
  - Giá phải mới trong vòng **5 phút**, nếu không thì báo lỗi “giá ETH không khả dụng”.
  - Làm tròn **lên**.
  - Tỷ giá dùng giá ETH thật để quy đổi, dù ETH Sepolia không có giá trị; mục đích là minh họa luồng.
- ⚠ Tài liệu tri thức AI `18-membership-and-plans.md` ghi “Sepolia ETH chỉ trên web”, nhưng báo cáo (Mục 4.1.3) và mã nguồn mobile có ETH. Nếu demo hỏi trợ lý AI câu này, nó có thể trả lời “chỉ trên web”.

#### EIP và EIP-712
- **EIP** (Ethereum Improvement Proposal): đề xuất chuẩn cho Ethereum.
- **EIP-712:** chuẩn **ký dữ liệu có cấu trúc** (typed data). Người ký và hợp đồng thấy rõ từng trường (ví trả, số tiền, hạn…) thay vì một chuỗi hex khó hiểu. Tác giả: Remco Bloemen, Leonid Logvinov, Jacob Evans (2017).
- **Trong HomeSpace:**
  - Backend ký **PaymentQuote**, ràng buộc `chainId` và địa chỉ contract, để báo giá không dùng được ở mạng hay contract khác.
  - Hàm `pay` chỉ nhận đúng ví người mua, đúng số tiền, báo giá còn hạn, `paymentId` chưa dùng. (Mục 4.4.4)
- **Hiểu nhanh:** báo giá có chữ ký của cửa hàng, ghi rõ “ai trả, trả bao nhiêu, cho ai, hết hạn lúc nào, mã đơn số mấy”. Quầy thu (smart contract) chỉ nhận đúng phiếu đó, một lần.

#### JSON-RPC, RPC provider, Web3j, CoinGecko
- **JSON-RPC:** giao thức backend dùng để gọi node Ethereum (gửi giao dịch, đọc dữ liệu). (Bảng 2.2)
- **Web3j:** thư viện Java giao tiếp Ethereum. Theo mã nguồn, Contract Service có lớp `Web3jRegistryClient`.
- **CoinGecko:** trang và API dữ liệu giá tiền mã hóa. Payment Service dùng để lấy giá ETH/VND.

### A7. Thanh toán

#### VietQR
- **Là gì:** chuẩn mã QR chuyển khoản liên ngân hàng tại Việt Nam, do NAPAS cùng các ngân hàng triển khai (*kiến thức chung*). Mã QR chứa sẵn tài khoản nhận, số tiền, nội dung chuyển khoản. Báo cáo tham khảo tài liệu VietQR Kit của Casso [19].
- **Trong HomeSpace:** dùng cho tiền cọc, tiền thuê, hóa đơn. Tiền đi **thẳng** từ người thuê sang chủ nhà; **HomeSpace không giữ tiền**.
- ⚠ VietQR **không** báo lại cho hệ thống là tiền đã vào tài khoản. Vì vậy cần bên nhận xác nhận, hoặc hệ thống **tự xác nhận có điều kiện**: quá hạn phản hồi, đã cảnh báo đủ thời gian, không có khiếu nại đang mở. (Mục 2.14, Bảng 3.1)

#### SePay và IPN
- **SePay:** cổng thanh toán của Việt Nam, xác nhận giao dịch chuyển khoản ngân hàng tự động.
- **IPN** (Instant Payment Notification): khi thanh toán xong, SePay **gọi về** server HomeSpace báo kết quả. HomeSpace **xác thực** thông báo này, chống xử lý lặp, rồi mới cấp quyền.
- Trang trình duyệt “quay về sau thanh toán” **không** được dùng làm căn cứ.
- **Phạm vi:** chỉ dùng cho mua gói và lượt đăng tin; tiền trả cho **nền tảng**. (Mục 2.14)

#### Gói hội viên và lượt đăng tin
- 3 lượt miễn phí mỗi 30 ngày. Gói Starter, Pro, Business theo chu kỳ 30 ngày. Mua thêm 1–10 lượt, hạn 90 ngày.
- Gửi duyệt thì **giữ** 1 lượt (ưu tiên lượt gói trước, rồi lượt mua thêm sắp hết hạn). Tin được duyệt thì **tiêu** lượt; bị từ chối thì **trả** về đúng chu kỳ nguồn. (Mục 4.4.1)
- **Giá tham khảo** (theo tài liệu tri thức AI, bản nháp; giá thật do máy chủ trả về): Starter 49.000đ/10 lượt · Pro 129.000đ/30 lượt · Business 349.000đ/100 lượt · lượt lẻ 8.000đ.
- Mua lặp cùng gói trong **10 phút** sau đơn đã thanh toán thì phải xác nhận lại. Khoản trả thừa được ghi riêng để hoàn. (Mục 4.4.2)

### A8. Trí tuệ nhân tạo – trợ lý tìm nhà

#### LLM, GPT, prompt, hallucination
- **LLM (mô hình ngôn ngữ lớn):** mô hình học từ lượng văn bản khổng lồ, sinh câu trả lời theo ngữ cảnh.
- **GPT:** dòng LLM của OpenAI.
  - **gpt-4o-mini:** bản nhỏ, rẻ, ra mắt 2024.
  - **gpt-4.1-mini:** ra mắt 2025, tốt hơn ở làm theo chỉ dẫn và gọi công cụ (*kiến thức chung*).
- **Hallucination (“bịa”):** LLM tự tin nói điều sai. RAG và công cụ đọc dữ liệu thật giúp giảm hiện tượng này.

#### RAG (Retrieval-Augmented Generation)
- **Là gì:** trước khi LLM trả lời, hệ thống **truy hồi** các đoạn tài liệu liên quan nhất trong kho tri thức rồi đưa vào ngữ cảnh, để mô hình trả lời dựa trên tài liệu thay vì “trí nhớ”.
- **Ai làm ra:** Patrick Lewis và cộng sự (Facebook AI Research/Meta, UCL, NYU), NeurIPS 2020. Đây là tài liệu [1].
- **Trong HomeSpace:**
  - 23 tài liệu nghiệp vụ được chia đoạn khoảng 350 token, chồng lấn 50.
  - Embedding bằng multilingual-e5-small (384 chiều), lưu pgvector.
  - Lấy tối đa 5 đoạn có độ tương đồng ≥ 0,80.
  - gpt-4o-mini sinh câu trả lời. (Mục 4.4.6)
- **Hiểu nhanh:** thi “được mở tài liệu”. Trước khi trả lời, lật đúng 5 trang liên quan nhất rồi trả lời dựa trên đó.

#### Chunk, token, overlap
- **Token:** đơn vị chữ mà mô hình đếm, khoảng một mẩu từ.
- **Chunk:** đoạn cắt từ tài liệu.
- **Overlap:** phần chồng lấn giữa hai đoạn liền nhau, để ý không bị cắt đứt giữa chừng.

#### multilingual-e5-small, sentence-transformers
- **multilingual-e5-small:** mô hình embedding đa ngôn ngữ (có tiếng Việt), bản nhỏ chạy được trên CPU. Do nhóm nghiên cứu Microsoft công bố (Wang và cộng sự, 2024, tài liệu [24]); tên trên Hugging Face là `intfloat/multilingual-e5-small`.
- **sentence-transformers:** thư viện Python chạy các mô hình embedding. Nils Reimers (UKP Lab, TU Darmstadt) khởi tạo, nay Hugging Face duy trì.

#### Tool calling / Agent và công cụ theo quyền
- **Là gì:** LLM không tự biết dữ liệu hiện tại; nó **quyết định gọi công cụ** (hàm gọi API) như “tìm tin theo tiêu chí”, “đọc trạng thái hợp đồng”, rồi trình bày kết quả.
- **Trong HomeSpace:**
  - gpt-4.1-mini lập kế hoạch gọi công cụ.
  - Công cụ gọi Listing và Contract **bằng danh tính người hỏi**, nên không đọc được dữ liệu ngoài quyền.
  - Công cụ chủ yếu **đọc**; AI **không** tự chấp thuận thuê, xác nhận tiền hay ký. (Mục 2.5, 4.2.4)
- **Phân biệt hai nguồn:**
  - Tài liệu RAG giải thích **quy trình**.
  - Giá, trạng thái tin, lịch hẹn, hợp đồng luôn đọc **trực tiếp từ API** để không dùng dữ liệu cũ. (Mục 2.1.3)

#### Recall@k, độ bám nguồn, tỷ lệ từ chối vượt quyền
- **Recall@k:** trong k đoạn lấy về có chứa đoạn đúng hay không.
- **Độ bám nguồn (faithfulness):** câu trả lời có đúng với tài liệu hoặc dữ liệu được dùng không.
- **Tỷ lệ từ chối vượt quyền:** hỏi dữ liệu không được phép thì AI có từ chối không.
- ⚠ Ba chỉ số này **chưa đo** trên dữ liệu thật. (Mục 4.5.5, 5.3)

#### Jev (rà soát tin đăng)
- Theo báo cáo, đây là mô hình miễn phí `jev-1.13-free` của OpenCode, dùng chấm các dấu hiệu còn lại khi rà soát tin đăng và hỗ trợ so sánh yêu cầu thuê.
- Hạn mức 100 lượt/ngày. Nếu Jev lỗi hoặc hết hạn mức, tin tiếp tục chờ admin duyệt.
- Không dùng giá thuê làm điều kiện tự động từ chối. Tin sạch chỉ tự công khai khi bật chế độ auto. (Mục 4.4.1, 4.4.6)

### A9. Học máy – mô hình gợi ý giá thuê

#### Học máy, học có giám sát, bài toán hồi quy
- **Học máy:** máy học quy luật từ dữ liệu có sẵn thay vì lập trình luật bằng tay.
- **Có giám sát:** dữ liệu có “đáp án” (giá thuê thật của từng tin).
- **Hồi quy:** dự đoán một **con số** liên tục (giá), khác với phân loại (dự đoán nhãn).

#### Cây quyết định (Decision Tree)
- Chuỗi câu hỏi có/không, ví dụ “khoảng cách tới trung tâm < 5 km?” → “có thang máy?” → … Đến lá thì cho ra một giá trị dự đoán.
- **Nhược điểm:** một cây dễ “học thuộc” dữ liệu (overfitting) và không ngoại suy được ra ngoài khoảng đã thấy.

#### Random Forest (rừng ngẫu nhiên) ⭐
- **Là gì:** tập hợp **nhiều cây quyết định**:
  - Mỗi cây học trên một mẫu dữ liệu rút ngẫu nhiên (bootstrap).
  - Mỗi lần chia nhánh chỉ xét một phần đặc trưng ngẫu nhiên.
  - Với bài toán hồi quy, kết quả là **trung bình** dự đoán của các cây.
  - Nhiều cây “bỏ phiếu” nên giảm sai lệch ngẫu nhiên của từng cây.
- **Ai làm ra:** **Leo Breiman** (ĐH California, Berkeley), công bố 2001 trên tạp chí *Machine Learning*. Đây là tài liệu [22].
- **Thư viện:** **scikit-learn**, thư viện học máy mã nguồn mở của Python, nhóm INRIA (Pháp) cùng cộng đồng phát triển (tài liệu [23]). Lớp dùng là `RandomForestRegressor`.
- **Trong HomeSpace:**
  - **200 cây**, `min_samples_leaf = 2`: mỗi lá có ít nhất 2 mẫu, hạn chế học thuộc.
  - Dự đoán **log(giá/m²)**, sau đó lấy mũ và nhân diện tích ra giá tháng. (Mục 4.4.5)
- **Hiểu nhanh:** hỏi ý kiến 200 người môi giới. Mỗi người chỉ xem một phần hồ sơ và một phần tiêu chí, rồi lấy trung bình câu trả lời; kết quả ổn định hơn hỏi một người.
- **Vì sao hợp bài toán** (*kiến thức chung*, báo cáo không so sánh với mô hình khác):
  - Dữ liệu dạng bảng, cỡ vừa (3.000 dòng).
  - Học được quan hệ phi tuyến và tương tác giữa đặc trưng.
  - Ít cần chuẩn hóa, ít nhạy với ngoại lai.
  - Huấn luyện nhanh trên CPU, có công cụ giải thích mức quan trọng của đặc trưng.

#### Đặc trưng (feature) – 28 đặc trưng số
- Diện tích, phòng ngủ, phòng tắm, số người tối đa.
- Vị trí: vĩ độ, kinh độ, khoảng cách tới chợ Bến Thành.
- Mức nội thất, số tiện ích, ba tiện ích nổi bật (thang máy, máy lạnh, hồ bơi).
- Đặc điểm riêng theo loại hình: mặt tiền, số tầng, WC riêng, bếp riêng…
- Mã loại hình.
- ⚠ **Tên phường và vùng giá không phải đặc trưng.** Khi tra theo phường, hệ thống dùng tọa độ đại diện của phường. (Mục 4.4.5)

#### Dữ liệu mô phỏng và OpenStreetMap
- 3.000 tin **mô phỏng** trên 31 phường TP.HCM. Tên đường và tọa độ tham chiếu lấy từ **OpenStreetMap** (bản đồ mở do cộng đồng xây dựng, quỹ OSM Foundation quản lý).
- **Công thức sinh giá:** giá/m² vùng × diện tích × hệ số nội thất × hệ số đặc điểm × hệ số giảm theo khoảng cách × nhiễu ~10%. Tiện ích không tham gia công thức.
- ~2% tin cố ý lệch giá (còn ½ hoặc ×1,8) để mô phỏng tin bất thường.
- ⚠ Mức giá/m² theo vùng là **ước tính, chưa đối chiếu** với số liệu công bố. (Mục 4.4.5)

#### Lọc ngoại lai
- Trước khi huấn luyện, chỉ giữ các tin có giá/m² trong khoảng 0,55–1,7 lần trung vị cùng vùng và loại hình. (Mục 4.4.5)

#### Chia train/test và tập phường giữ riêng
- **Tập huấn luyện:** để mô hình học. **Tập kiểm tra:** dữ liệu mô hình chưa thấy, để chấm điểm công bằng.
- HomeSpace có **hai** cách kiểm tra:
  - Tin chưa thấy thuộc phường đã biết: 509 tin.
  - **Bốn phường chưa xuất hiện** khi huấn luyện (Hiệp Bình, Tân Thuận, Nhà Bè, Cầu Kiệu – 424 tin), để thử khả năng tổng quát sang khu vực mới.
- Bản triển khai được huấn luyện lại trên đủ 2.543 tin. (Mục 4.4.5)

#### Baseline – tra bảng trung vị
- Lấy **trung vị** giá/m² theo (phường, loại hình). Phường có dưới 5 tin thì dùng trung vị theo (vùng, loại hình).
- Dùng làm “thước đo tối thiểu”: mô hình phải **tốt hơn** cách đơn giản này mới đáng dùng. (Mục 4.4.5)

#### MAE, MAPE, R²
- **MAE** (sai số tuyệt đối trung bình): trung bình của |giá thật − giá dự đoán|, đơn vị đồng. RF ≈ 1,19 triệu đ/tháng trên tập tin chưa thấy.
- **MAPE** (sai số phần trăm tuyệt đối trung bình): trung bình của |thật − dự đoán| / thật × 100%.
  - RF = **9,7%**, tức trung bình lệch khoảng 9,7% so với giá thật.
  - Ví dụ phòng 5 triệu thì lệch khoảng 485 nghìn.
- **R²** (hệ số xác định): tỷ lệ biến động của giá mà mô hình giải thích được, càng gần 1 càng tốt. **0,973** nghĩa là giải thích khoảng 97% biến động **trên dữ liệu mô phỏng**.
- **Điều kiện xuất bản** (`publish_model.py`): MAPE ≤ tra bảng **và** R² > 0,8. (Mục 4.4.5)

#### Vì sao log(giá/m²)?
- **Báo cáo nêu:** giá/m² ổn định hơn giá tháng, và cây quyết định không ngoại suy tốt theo diện tích.
- *Kiến thức chung thêm:* lấy log làm phân bố giá bớt lệch và biến sai số thành sai số **tương đối**, hợp với thước đo MAPE.

#### Permutation importance (mức quan trọng hoán vị)
- **Là gì:** lần lượt **xáo trộn** giá trị một đặc trưng giữa các tin rồi đo sai số tăng bao nhiêu. Tăng nhiều nghĩa là đặc trưng quan trọng.
- **Trong HomeSpace:**
  - Lấy trung bình 5 lần xáo trộn; nhóm 3 biến vị trí và 3 biến loại hình lại với nhau.
  - Vị trí **+46,1 điểm** MAPE, các đặc trưng khác chỉ khoảng +1 hoặc thấp hơn.
- Diện tích có mức quan trọng thấp vì mô hình dự đoán **giá/m²**, không có nghĩa diện tích không ảnh hưởng giá tháng. (Mục 4.5.4, Hình 4.14)
- **Hiểu nhanh:** bịt mắt mô hình về vị trí (đảo lộn vị trí các nhà) thì sai số tăng vọt, nên vị trí là yếu tố chính.

#### Overfitting và ngoại suy
- **Overfitting:** mô hình học thuộc dữ liệu huấn luyện nhưng dự đoán kém trên dữ liệu mới.
- **Ngoại suy:** dự đoán ngoài vùng dữ liệu đã học. Random Forest **không ngoại suy được**: dự đoán chỉ nằm trong khoảng giá trị đã thấy. Đây là lý do mô hình chỉ trả giá trong vùng dữ liệu hỗ trợ (TP.HCM). (Mục 2.11, 4.2.4)

#### Ba hình kết quả mô hình giá (slide 19–20)
- **Hình 4.12:** giá/m² theo vùng (trung tâm, vành đai, ngoại thành) và loại hình, giảm dần từ trung tâm ra ngoài.
- **Hình 4.13:** giá dự đoán so với giá thật. Điểm càng bám đường chéo thì càng đúng.
- **Hình 4.14:** permutation importance, cột “Vị trí” vượt trội.

### A10. Kiểm thử

| Thuật ngữ | Nghĩa | Trong HomeSpace |
|---|---|---|
| **Unit test** | Kiểm tra từng hàm/lớp riêng lẻ | JUnit 5 + Mockito (Java), Pytest (Python), Jest (NestJS), Node.js test runner (web/admin/mobile) |
| **Integration test** | Kiểm tra nhiều thành phần chạy cùng nhau (DB, Kafka…) | PostgreSQL, Kafka, MongoDB theo thành phần (Bảng 2.14) |
| **E2E / Playwright** | Tự động hóa trình duyệt, chạy luồng như người dùng thật. Playwright của Microsoft | 5/5 ca chấm dứt hợp đồng sớm (Mục 4.5.1) |
| **Mock / provider giả lập** | Thay dịch vụ thật bằng bản giả trả kết quả định sẵn | VNPT eKYC, SmartCA, biên nhận ngân hàng |
| **Smoke test** | Chạy thử vài kịch bản chính xem hệ thống “có khói” không | 5/5 lượt AI với gpt-4.1-mini thật (công cụ backend giả lập) |
| **UAT** | Kiểm thử chấp nhận bởi người dùng | AI: **chưa chạy** |
| **Maven Surefire** | Plugin của Maven chạy JUnit và xuất báo cáo | Bộ 60 ca Excel (Hình 4.10) |
| **Lint / typecheck** | Kiểm tra lỗi kiểu và phong cách mã mà không chạy chương trình | Web, admin, mobile |
| **Foundry `forge test`** | Kiểm thử smart contract | 29 ca, chạy trên GitHub Actions (`test.yml`) |
| **Kiểm thử tải** (k6 của Grafana Labs, JMeter của Apache) | Giả lập nhiều người dùng đồng thời | **Chưa làm**, là hướng phát triển (Mục 5.4) |
| **p50/p95/p99** | Thời gian phản hồi mà 50/95/99% yêu cầu nhanh hơn | Chưa đo |
| **Ca khai báo và tỷ lệ đạt** | Số ca viết trong mã khác với số ca đã chạy và đạt | 5.445 là **khai báo** |

### A11. Triển khai và DevOps

| Thuật ngữ | Nghĩa · Ai làm ra | Trong HomeSpace |
|---|---|---|
| **Docker, image, container** | Đóng gói ứng dụng kèm môi trường chạy. Image là “khuôn”, container là bản đang chạy. Docker, Inc. | Mỗi service là một image |
| **Docker Compose** | Khai báo nhiều container trong một tệp | `docker-compose.yml` (dev), `compose.production.yml` (prod) |
| **Docker Hub** | Kho lưu image công khai/riêng của Docker | Image gắn tag **mã commit** và **latest** |
| **CI/CD** | CI: tự động build và test mỗi lần đẩy mã. CD: tự động phát hành | GitHub Actions: test → build image → push Docker Hub → Dokploy triển khai |
| **GitHub Actions** | Hệ thống CI/CD của GitHub (Microsoft) | **8 workflow** phát hành image: hs-api-service, Gateway, Discovery, Chat, News, Notification, AI, Keycloak |
| **AWS EC2** | Máy chủ ảo của Amazon Web Services | **Một** máy EC2 chạy backend, Keycloak, CSDL |
| **Dokploy** | Nền tảng mã nguồn mở tự host để triển khai ứng dụng Docker/Compose (giống Heroku tự dựng) | Quản lý các Compose; nhận webhook triển khai tại `dokploy.homespace.id.vn` |
| **Vercel** | Nền tảng host frontend (công ty làm ra Next.js) | Web người dùng và cổng admin |
| **Overlay network** | Mạng ảo nối các container | `hs-network` |
| **Biến môi trường / secret** | Cấu hình và mật khẩu nạp lúc chạy, không ghi vào mã | Khai báo trên Dokploy, **không** đưa vào repository |
| **Webhook** | Một hệ thống tự gọi URL của hệ thống khác khi có sự kiện | Dokploy webhook (triển khai), SePay IPN (thanh toán) |
| **Healthcheck** | Lệnh kiểm tra container đã sẵn sàng | Trong docker-compose dev |
| **pgAdmin, RedisInsight, Kafka UI** | Công cụ xem dữ liệu PostgreSQL, Redis, Kafka | Chỉ để vận hành, cần bảo vệ truy cập |

**Sáu tên miền:** `homespace.id.vn` (web) · `admin.` · `api.` (Gateway) · `auth.` (Keycloak) · `notification.` (Socket.IO) · `dokploy.` (Bảng 4.9).

**Cổng môi trường dev:** Gateway 8080 · Discovery 8761 · API Java 8081 · AI 8084 · web 3000 · admin 5000. (Mục 4.1)

### A12. Phân tích thiết kế và quy trình

| Thuật ngữ | Nghĩa | Trong báo cáo |
|---|---|---|
| **UML** | Ngôn ngữ mô hình hóa thống nhất (chuẩn của OMG; Booch, Rumbaugh, Jacobson) | Chương 3 |
| **Use case / tác nhân** | Chức năng nhìn từ phía người dùng / ai tương tác với hệ thống | 34 UC (Bảng 3.2), Hình 3.1, slide 5 |
| **Activity diagram** | Sơ đồ hoạt động: các bước và rẽ nhánh | Hình 3.2, 3.4, … |
| **Sequence diagram** | Sơ đồ tuần tự: thông điệp giữa các thành phần theo thời gian | Hình 3.3, 3.5, 3.7, 3.9, 3.11, 3.13 (slide 7, 12, 14) |
| **Class diagram** | Sơ đồ lớp và quan hệ | Hình 3.18 |
| **Deployment diagram** | Sơ đồ triển khai: thành phần chạy ở đâu | Hình 3.19 |
| **FR / NFR** | Yêu cầu chức năng / phi chức năng (bảo mật, hiệu năng, bảo trì…) | NFR01–NFR10 (Bảng 3.3) |
| **Ma trận truy vết** | Nối yêu cầu → use case → thành phần → bằng chứng kiểm thử | Bảng 3.6 |
| **Agile / Scrum, Sprint Backlog** | Phát triển lặp theo sprint (Schwaber và Sutherland) | Mục 2.16; 4 chặng (Mục 1.8) |
| **PropTech** | Công nghệ ứng dụng trong bất động sản | Từ khóa đề tài |

---
## PHẦN B. Hỏi đáp: câu hỏi hội đồng có thể đặt

**Mẫu trả lời chung:**
1. Cảm ơn câu hỏi.
2. Trả lời thẳng trong 1 câu.
3. Nêu căn cứ: mục báo cáo, con số.
4. Nếu có, nêu giới hạn và hướng xử lý.

Nói 20–40 giây mỗi câu; hội đồng muốn nghe sâu thì sẽ hỏi tiếp.

### B1. Tổng quan, lý do chọn đề tài, mục tiêu, phạm vi · 🎤 Tuấn

**B1.1. Em giới thiệu ngắn gọn đề tài trong một phút?**
> Dùng đoạn “HomeSpace trong 60 giây” ở Phần 0. Kết bằng: “Điểm nhóm tập trung là trạng thái giao dịch xuyên suốt trong một hồ sơ, và tách rõ vai trò của chữ ký số, blockchain và AI.”

**B1.2. Vì sao nhóm chọn đề tài này?**
> Thông tin cho thuê đang phân tán trên mạng xã hội, trang rao vặt, hội nhóm; người thuê khó đánh giá độ tin cậy, tính pháp lý và mức giá. Sau khi tìm được nhà, việc đặt lịch, thương lượng, đặt cọc, hợp đồng vẫn đi qua nhiều kênh, khó biết bản nào là bản cuối và dễ tranh chấp nếu hợp đồng bị sửa sau khi ký. Phân khúc cho thuê có nhiều vai trò, tần suất giao dịch cao và nhiều bước cần số hóa, nên phù hợp với một đề tài kỹ thuật phần mềm. (Mục 1.1, 1.5)

**B1.3. Điểm mới, đóng góp của đề tài so với các trang đăng tin cho thuê hiện có là gì?**
> HomeSpace không dừng ở đăng tin. Hệ thống nối trọn hành trình từ tìm nhà tới ký hợp đồng và quản lý trong kỳ thuê trên **một hồ sơ giao dịch có trạng thái**. Ba điểm kỹ thuật chính:
> 1. Hợp đồng theo phiên bản, ký số qua CA, có bằng chứng toàn vẹn PDF trên blockchain mà không đưa dữ liệu cá nhân lên chuỗi.
> 2. Trợ lý AI kết hợp RAG với công cụ đọc dữ liệu thật theo quyền người hỏi.
> 3. Gợi ý giá thuê bằng học máy, có điều kiện chất lượng trước khi xuất bản mô hình.
>
> ⚠ Báo cáo không khảo sát định lượng đối thủ. **Không khẳng định** “các trang khác không có tính năng X”. Chỉ nói “HomeSpace tích hợp các bước này trong cùng một hồ sơ”.

**B1.4. Đối tượng người dùng gồm những ai?**
> Người dùng trực tiếp:
> - Khách chưa đăng nhập: xem, tìm kiếm cơ bản.
> - Người dùng đã đăng nhập: một tài khoản có thể vừa cho thuê vừa đi thuê ở các giao dịch khác nhau.
> - Quản trị viên và nhân viên kiểm duyệt.
>
> Tác nhân ngoài: VNPT eKYC, VNPT SmartCA, VietQR, SePay, mạng Ethereum Sepolia. (Bảng 1.2, 3.1)

**B1.5. Phạm vi đề tài không bao gồm những gì?**
> Không làm:
> - Định giá có giá trị pháp lý.
> - Tự động duyệt người thuê chỉ dựa vào AI hay eKYC.
> - Đưa hợp đồng hoặc dữ liệu cá nhân lên blockchain.
> - Kế toán, hóa đơn điện tử, thuế.
> - Kết nối cơ sở dữ liệu nhà nước hay xác minh quyền sở hữu nhà.
> - Thay cơ quan giải quyết tranh chấp.
> - Vận hành theo SLA thương mại. (Mục 1.3.2)

**B1.6. Tiêu chí nào để đánh giá đề tài hoàn thành?**
> Sáu nhóm tiêu chí (Bảng 1.3): nghiệp vụ, kiến trúc, bảo mật, AI, hợp đồng, chất lượng.
> - Đạt: nghiệp vụ, kiến trúc, bảo mật, chất lượng.
> - **Đạt một phần:** AI (chưa đo chỉ số RAG trên dữ liệu thật) và hợp đồng (chưa nghiệm thu SmartCA thật). (Bảng 5.1, slide 21)

**B1.7. Mục tiêu học thuật của đề tài là gì?**
> - Vận dụng quy trình khảo sát, mô hình hóa UML, thiết kế kiến trúc và dữ liệu, tích hợp dịch vụ ngoài, kiểm thử.
> - Giải thích lựa chọn công nghệ theo đặc điểm xử lý.
> - Phân tích quan hệ giữa chữ ký số và blockchain.
> - Nghiên cứu cách kết hợp truy hồi tri thức với công cụ đọc dữ liệu nghiệp vụ trong hội thoại. (Mục 1.2.2)

**B1.8. Vì sao mô hình giá chỉ làm cho TP.HCM?**
> Dữ liệu huấn luyện hiện thuộc 31 phường của TP.HCM. Random Forest không ngoại suy tốt ra ngoài vùng dữ liệu, nên hệ thống không trả giá gợi ý cho vị trí ngoài vùng hỗ trợ. Chủ nhà vẫn tự nhập giá bình thường. (Mục 2.11, 4.2.4)
>
> ⚠ *Theo mã nguồn:* API giá còn chặn tọa độ ngoài khung vĩ độ 10,35–11,20 và kinh độ 106,35–107,05. Lý do chọn TP.HCM ngoài điều này thì nhóm tự nói (ví dụ: thị trường thuê lớn, nhóm quen khu vực).

**B1.9. Kế hoạch thực hiện đề tài như thế nào?**
> Bốn chặng (Mục 1.8):
> 1. Khảo sát vai trò và dữ liệu, ra phạm vi và use case.
> 2. Thiết kế service, trạng thái, dữ liệu, API, giao diện.
> 3. Hiện thực theo lát cắt: tài khoản → tin đăng/tìm kiếm → yêu cầu thuê/thanh toán → hợp đồng/ký số → quản trị và AI.
> 4. Tích hợp, kiểm thử, sửa lỗi.
>
> Nhóm làm theo tinh thần Scrum (Mục 2.16).

### B2. Nghiệp vụ, use case, hành trình thuê · 🎤 Tuấn (luật tiền và hợp đồng: Minh bổ sung)

**B2.1. Em trình bày luồng nghiệp vụ chính (slide 6)?**
> 1. Đăng nhập, xác minh danh tính khi cần.
> 2. Chủ nhà đăng tin, admin duyệt.
> 3. Người thuê tìm tin bằng bộ lọc hoặc AI, đặt lịch xem, chat hoặc gọi.
> 4. Gửi yêu cầu thuê. Chủ nhà chấp nhận thì hệ thống giữ tin, chỗ đỗ xe và tạo nghĩa vụ cọc.
> 5. Người thuê chuyển khoản qua VietQR, gửi minh chứng; chủ nhà xác nhận.
> 6. Hệ thống tạo hợp đồng từ dữ liệu đã thống nhất. Chủ nhà ký SmartCA trước, người thuê ký sau.
> 7. Lưu PDF cuối, ghi hash lên Sepolia, kích hoạt hợp đồng.
> 8. Trong kỳ thuê: hóa đơn, điện nước, gia hạn, phụ lục, chấm dứt và quyết toán. (Mục 1.6)

**B2.2. Hệ thống có bao nhiêu use case? Use case nào quan trọng nhất?**
> 34 use case (Bảng 3.2). Báo cáo đặc tả chi tiết 6 use case cốt lõi, có sơ đồ hoạt động và sơ đồ tuần tự:
> - UC005 đăng tin.
> - UC007 tìm kiếm.
> - UC010 đặt lịch.
> - UC013 trợ lý AI.
> - UC016 tạo hợp đồng.
> - UC018 ký số.
>
> Slide 7, 12, 14 chiếu các sơ đồ tuần tự này. (Mục 3.2)

**B2.3. Một người vừa là chủ nhà vừa là người thuê được không?**
> Được. Tác nhân “Người dùng” dùng chung một tài khoản; vai trò xác định theo từng giao dịch. Vì vậy quyền được kiểm tra theo tài nguyên và thao tác, không chỉ theo vai trò chung. (Bảng 3.1, Mục 2.9)

**B2.4. Tin đăng được duyệt thế nào? Có dùng AI để duyệt không?**
> 1. Chủ nhà gửi duyệt. Tin chuyển sang chờ duyệt (PENDING_REVIEW) và hệ thống **giữ** một lượt đăng.
> 2. Nếu bật worker AI: hệ thống kiểm tra vi phạm rõ ràng về nội dung và hình ảnh (không dùng giá thuê làm điều kiện từ chối tự động), rồi dùng Jev đánh giá dấu hiệu còn lại.
> 3. Tin vi phạm có thể bị từ chối tự động và **trả** lượt. Tin sạch chỉ tự công khai khi cấu hình chế độ auto. Jev lỗi hoặc hết hạn mức thì tin chờ admin.
> 4. Admin thấy kết quả AI và lý do để đối chiếu. (Mục 4.4.1)

**B2.5. Hạn mức đăng tin hoạt động thế nào?**
> - 3 lượt miễn phí mỗi 30 ngày. Gói Starter, Pro, Business chu kỳ 30 ngày. Mua thêm 1–10 lượt, hạn 90 ngày.
> - Gửi duyệt thì **giữ** một lượt: ưu tiên lượt gói, sau đó lượt mua thêm sắp hết hạn.
> - Duyệt thì **tiêu** lượt; từ chối thì **trả** về đúng chu kỳ nguồn.
> - Dữ liệu nằm ở `membership_periods` và `membership_events`. (Bảng 1.1, Mục 3.4.1, 4.4.1)

**B2.6. Thương lượng giá hoạt động ra sao?**
> - Chỉ áp dụng cho tin cho phép thương lượng. Giá đề xuất phải thấp hơn giá niêm yết nhưng **không dưới 70%**.
> - Chủ nhà có **72 giờ** để phản hồi.
> - Chủ nhà chấp nhận thì giá tin cập nhật và các đề xuất khác đang chờ bị từ chối tự động.
> - Khi còn đề xuất chờ, chủ nhà không sửa hay ẩn tin được.
> - Chấp nhận giá **không** tự tạo yêu cầu thuê. (Mục 4.4.1)

**B2.7. Đặt lịch xem nhà có kiểm tra trùng lịch không?**
> Có. Người thuê chỉ chọn trong khung giờ chủ nhà mở. Listing Service kiểm tra tin còn hiển thị và xung đột lịch, lưu lịch hẹn ở trạng thái chờ xác nhận, rồi ghi outbox để thông báo cho chủ nhà. (UC010, Bảng 3.5)

**B2.8. Người thuê muốn hủy trước khi ký hợp đồng thì tiền cọc xử lý thế nào?** · 🎤 Minh
> - Trước khi hợp đồng thuê ký đủ, hai bên có thể đề nghị hủy.
> - Nếu **hợp đồng cọc đã ký đủ** và có tiền cọc đang giữ: cọc thuộc chủ nhà, tiền thuê kỳ đầu đã nhận thì được hoàn.
> - Nếu hợp đồng cọc **chưa** ký đủ: các khoản đã nhận được hoàn theo quy tắc hủy.
> - Yêu cầu ký đang xử lý phải được đối soát với nhà cung cấp trước khi hủy. (Mục 4.4.1)

**B2.9. Chấm dứt hợp đồng sớm diễn ra thế nào?** · 🎤 Minh
> Theo chuỗi ca kiểm thử KT-01 → KT-04 (Bảng 4.4):
> 1. Người thuê đề nghị, chủ nhà đồng ý: hồ sơ chuyển AGREED.
> 2. Hai bên xác nhận trả nhà: RETURNED.
> 3. Chủ nhà đề nghị quyết toán và hoàn cọc, người thuê chấp nhận đúng phiên bản.
> 4. Ghi nhận biên nhận hoàn tiền, hồ sơ hoàn tất.
>
> Chuỗi này đạt 5/5 ca Playwright. Chấp nhận quyết toán **chưa** được coi là tiền đã đến người nhận.

**B2.10. Có tranh chấp thì hệ thống xử lý sao?** · 🎤 Minh
> Hai bên mở hồ sơ khiếu nại, ví dụ nhóm Bàn giao. Admin có tối đa **hai lượt kết luận**: sau lượt đầu các bên còn trao đổi hoặc đề nghị xem xét lại, lượt hai đóng hồ sơ. Kết luận **không tự** xác nhận tiền, sửa hợp đồng hay quyết toán. HomeSpace không thay cơ quan giải quyết tranh chấp. (Mục 4.4.1, 1.3.2)

**B2.11. Trong kỳ thuê hệ thống hỗ trợ gì?**
> - Ghi chỉ số điện nước, tạo hóa đơn tháng, yêu cầu thanh toán.
> - Người thuê xin dời hạn hóa đơn; xử lý quá hạn.
> - Phụ lục, gia hạn, chấm dứt.
>
> Chủ nhà xem số liệu thu chi và xuất báo cáo trong phạm vi tài sản của mình. (UC025–UC027, Mục 4.2.3)

**B2.12. “Chi nhánh bất động sản” là gì?**
> Cụm tài sản của một chủ nhà (ví dụ một dãy trọ), gồm sơ đồ tầng/phòng, các tin đăng liên kết với phòng, phí dùng chung và sức chứa xe. Chỗ đỗ xe được giữ, kích hoạt, giải phóng theo tiến trình thuê. Chủ nhà xem trạng thái phòng, tin, hợp đồng trên sơ đồ. (Bảng 1.1, Mục 4.4.1)

**B2.13. Vì sao phải eKYC trước khi đăng tin hay ký hợp đồng?**
> Thông tin định danh của hai bên trong hợp đồng (họ tên, số căn cước, ngày sinh) được lấy từ **hồ sơ KYC đã xác minh** và khóa không cho sửa. Khi ký SmartCA, hệ thống đối chiếu số căn cước với chứng thư. Đăng tin yêu cầu “đáp ứng điều kiện eKYC theo chính sách”, giúp tăng độ tin cậy của chủ thể đăng tin. (UC005, Mục 2.12, 4.4.2)

### B3. Kiến trúc hệ thống · 🎤 Tuấn

**B3.1. Vì sao chọn microservices mà không làm một ứng dụng đơn khối?**
> Đơn khối khởi tạo nhanh, gọi hàm nội bộ đơn giản. Nhưng các miền tin đăng, thanh toán, hợp đồng, AI có dữ liệu, quyền và nhịp thay đổi khác nhau, khó mở rộng hay phát hành độc lập nếu nằm chung. Vì vậy nhóm tách service theo ranh giới nghiệp vụ.
>
> Đổi lại, nhóm phải xử lý lỗi mạng, nhất quán giữa các service và nhiều cấu hình triển khai. Gateway, trạng thái nghiệp vụ và outbox được dùng để kiểm soát các chi phí này. (Mục 2.17)

**B3.2. ⚠ Trên hình kiến trúc ghi “Core API – Modular backend”, và 5 service Java chạy chung trong hs-api-service. Vậy có thật là microservices không?** ⭐ CÂU RẤT DỄ BỊ HỎI
> **Sự thật cần nắm (theo mã nguồn):**
> - Repo `hs-core-api` là dự án Maven nhiều module: `hs-user-service`, `hs-listing-service`, `hs-storage-service`, `hs-payment-service`, `hs-contract-service`, `hs-common-service`.
> - Module `hs-api-service` phụ thuộc tất cả các module trên, nên **chạy thành một ứng dụng Spring Boot, một Docker image, một cấu hình kết nối PostgreSQL** (`DATASOURCE_URL`).
>
> **Trả lời mẫu (thẳng, không né):**
> “Dạ, thầy/cô nói đúng. Hệ thống tổng thể là phân tán: Gateway, Discovery, Chat, News, Notification, AI, Keycloak và lõi nghiệp vụ Java là các thành phần **triển khai độc lập**, giao tiếp qua HTTP, Kafka, Socket.IO.
>
> Riêng năm miền nghiệp vụ Java được tách thành **module có ranh giới trách nhiệm và dữ liệu riêng**, phối hợp qua giao diện xử lý của từng service (Mục 4.2.2), nhưng hiện **đóng gói chung** trong hs-api-service. Vì vậy hình kiến trúc ghi “Core API – Modular backend”.
>
> Ranh giới module giúp có thể tách từng miền thành service triển khai riêng khi cần mở rộng.”
>
> ⚠ Nếu hội đồng hỏi **vì sao gộp**: lý do thật thì nhóm tự trả lời. Lý do hợp lý thường gặp: giảm số tiến trình trên một máy EC2, giao dịch nội bộ không qua mạng, triển khai đơn giản hơn. **Đừng** nói “5 service Java triển khai độc lập”.

**B3.3. Nhóm chia ranh giới service theo tiêu chí nào?**
> Theo năng lực nghiệp vụ và quyền sở hữu dữ liệu:
> - Listing quản lý tin, lịch xem, yêu cầu thuê, hạn mức.
> - Payment quản lý trạng thái tiền.
> - Contract quản lý tài liệu và tiến trình ký.
> - User quản lý hồ sơ, KYC.
> - Storage quản lý metadata tệp.
>
> Mỗi service là căn cứ cuối cùng cho dữ liệu của mình; service khác đi qua API hoặc sự kiện chứ không sửa dữ liệu ngoài trách nhiệm. (Mục 2.1.1, 2.1.3)

**B3.4. Vì sao dùng ba framework Spring Boot, NestJS, FastAPI?**
> - **Spring Boot/JPA:** nghiệp vụ giao dịch cần transaction, ràng buộc, khóa.
> - **NestJS:** hội thoại, tin tức, thông báo; nhiều kết nối realtime Socket.IO và sự kiện.
> - **FastAPI:** AI, vì hệ sinh thái Python có thư viện embedding, scikit-learn, OpenAI.
>
> Lựa chọn gắn với yêu cầu dữ liệu, thư viện và cách vận hành từng service. (Mục 1.2.2)

**B3.5. API Gateway làm những gì? Nếu Gateway sập thì sao?**
> - **Vai trò:** điểm vào duy nhất `api.homespace.id.vn`. Gateway định tuyến, xác minh JWT, CORS, giới hạn lưu lượng theo IP bằng Redis, timeout, ghi log; ngắt mạch theo tuyến khi được cấu hình. (Bảng 2.3)
> - ⚠ **Nếu sập:** hiện Gateway chạy một bản trên một máy EC2, nên Gateway sập thì client không gọi được API. Đây là điểm lỗi đơn và nằm trong giới hạn “chưa vận hành theo SLA thương mại” (Mục 1.3.2).
> - **Hướng xử lý:** chạy nhiều bản Gateway sau bộ cân bằng tải. Eureka đã hỗ trợ đăng ký nhiều instance. *Kiến thức chung.*

**B3.6. Discovery (Eureka) để làm gì?**
> Service khởi động thì đăng ký địa chỉ vào Eureka. Gateway tra Eureka theo tên service để định tuyến, không ghi cứng địa chỉ. (Mục 2.1, Bảng 2.1)
>
> *Kiến thức chung, nếu bị hỏi “Docker đã có DNS sao vẫn cần Eureka”:* Eureka cho phép nhiều instance cùng tên và Gateway tự chọn instance còn sống. Đây là nền tảng để mở rộng sau này.

**B3.7. Khi nào dùng HTTP, khi nào dùng Kafka?**
> - **HTTP:** khi cần kết quả ngay cho quyết định nghiệp vụ, như truy vấn tin, kiểm tra quyền, thao tác của người dùng.
> - **Kafka (qua outbox):** cho việc có thể hoàn thành sau khi trạng thái gốc đã lưu, như thông báo, đồng bộ tài khoản Keycloak → User, hồ sơ User → Chat, xuất bản tin tức.
> - **Socket.IO:** chỉ đẩy cập nhật realtime tới client. (Mục 2.17)

**B3.8. Outbox giải quyết vấn đề gì? Kafka gửi trùng hoặc mất sự kiện thì sao?**
> Yêu cầu thông báo được ghi vào outbox **cùng transaction** với thay đổi nghiệp vụ, nên dữ liệu đã lưu thì yêu cầu phát không bị mất. Publisher phát Kafka sau commit.
>
> Phía Notification:
> - Kiểm tra envelope.
> - Chống trùng theo `recipientId/sourceEventId`.
> - Chỉ commit offset sau khi đã lưu feed.
> - Dữ liệu lỗi chuyển sang DLT; lỗi hạ tầng giữ offset để thử lại.
>
> Gửi lại vì vậy không tạo hai thông báo. (Mục 2.1.2, Bảng 3.5, 4.4.3)

**B3.9. Không có transaction phân tán, làm sao đảm bảo nhất quán giữa các service?**
> - Mỗi transaction chỉ bảo vệ dữ liệu trong phạm vi lưu trữ của service.
> - Bước liên quan nhiều service được phối hợp bằng **trạng thái nghiệp vụ, mã tham chiếu, outbox, định danh sự kiện, chống trùng và thử lại**.
> - Service sở hữu dữ liệu là căn cứ cuối cùng.
> - Ví dụ: Payment ghi trạng thái khoản tiền, Contract đọc kết quả đó để quyết định có mở lượt ký hay không.
> - Tích hợp chậm như SmartCA, blockchain được theo dõi bằng trạng thái chờ, thời hạn, thử lại. (Mục 2.1.1–2.1.3, 2.8)

**B3.10. Gọi service ngoài (SmartCA, RPC Sepolia) bị lỗi hoặc chậm thì sao?**
> Mỗi tiến trình lưu mã tham chiếu, kết quả và trạng thái chờ để tiếp tục sau gián đoạn.
> - SmartCA được polling.
> - Proof blockchain do worker nền gửi, có chu kỳ theo dõi và thời gian chờ thử lại cấu hình riêng, nên lỗi RPC **không làm hỏng trạng thái hợp đồng**.
> - Nếu RPC không khả dụng khi tải PDF, giao diện báo “chưa đối chiếu được on-chain”, **không** kết luận tài liệu bị sửa. (Mục 2.1.2, 4.4.4)

**B3.11. Mất mạng giữa chừng thì tin nhắn chat có mất không?**
> Không. Chat lưu tin nhắn vào MongoDB **trước** rồi mới phát Socket.IO. Client kết nối lại thì tải lại dữ liệu theo quyền. Yêu cầu thông báo chat (`CHAT_ALERT_REQUESTED`, chỉ chứa mã tham chiếu) được giữ để thử lại nếu phát lỗi. (Mục 2.7, 4.4.3)

**B3.12. Notification tách riêng thành service để làm gì?**
> Để việc phân phối thông báo (realtime, push, email) không ảnh hưởng thời gian phản hồi của thao tác chính. Notification lưu feed rồi mới chọn kênh gửi theo lựa chọn nhận của người dùng; lỗi push hay email được thử lại ở tiến trình phân phối. (Mục 2.4, 4.2.2)

**B3.13. Em giải thích sơ đồ kiến trúc trên slide 8?**
> Đi từ trên xuống:
> 1. Ba client (web Next.js, admin React/Vite, mobile React Native).
> 2. API Gateway, cùng Keycloak xác thực và Eureka khám phá service.
> 3. Các service nghiệp vụ: Spring Boot cho giao dịch, NestJS cho chat/tin tức/thông báo, FastAPI cho AI.
> 4. Kafka chuyển sự kiện.
> 5. Kho dữ liệu: PostgreSQL, pgvector, MongoDB, Redis, S3.
> 6. Bên ngoài: VNPT eKYC, SmartCA, SePay, Sepolia, Firebase, Resend. (Hình 2.1, Mục 3.5)

**B3.14. Hệ thống mở rộng ngang (scale) thế nào khi nhiều người dùng?**
> ⚠ Nhóm **chưa đo tải và chưa chạy nhiều instance**. Đây là hạn chế đã nêu (Mục 5.3).
> - Thiết kế đã chuẩn bị: service đóng gói Docker; Eureka hỗ trợ nhiều instance; Kafka tách bên phát và bên nhận; Redis giới hạn lưu lượng.
> - Bước tiếp theo: kiểm thử tải bằng k6 hoặc JMeter, đo p50/p95/p99, rồi tách và nhân bản service là nút thắt. (Mục 5.4)

### B4. Bảo mật, danh tính, dữ liệu cá nhân · 🎤 Tuấn

**B4.1. Hệ thống xác thực và phân quyền thế nào?**
> Có hai lớp:
> 1. **Keycloak** cấp token (OIDC/JWT); **Gateway** xác minh token và chuyển danh tính đã xác minh vào trong.
> 2. **Service nghiệp vụ** đối chiếu danh tính với vai trò, quyền và **quan hệ sở hữu tài nguyên**. Ví dụ Contract kiểm tra người gọi có phải một bên của hợp đồng không.
>
> Token hợp lệ chỉ cho biết “ai đang gọi”, không tự cấp quyền xem mọi hợp đồng. (Mục 2.2, 2.9)

**B4.2. Nếu người dùng sửa userId trong request để xem hợp đồng của người khác thì sao?**
> Không được. Backend **không tin** trường danh tính do client tự khai. Backend dùng danh tính đã xác minh từ token, sau đó đối chiếu với danh sách các bên của hợp đồng. (Mục 2.2, Bảng 2.3 “không tin thông tin danh tính do client tự khai”)

**B4.3. Cổng quản trị được bảo vệ thế nào? Ẩn menu ở frontend có đủ không?**
> Không đủ, và nhóm không dựa vào việc ẩn menu. Cổng admin dùng **Keycloak client riêng**. Gateway và service nghiệp vụ vẫn kiểm tra danh tính, quyền thao tác và quyền trên tài nguyên. (Mục 4.1.3)

**B4.4. Dữ liệu căn cước khi eKYC được bảo vệ thế nào?**
> - Ảnh giấy tờ chỉ chuyển tiếp trong request để xử lý, **không lưu S3** hay base64 thô.
> - Dữ liệu định danh được **mã hóa**. Số căn cước kiểm tra trùng bằng **giá trị băm có khóa**.
> - Ảnh không chuyển sang AI hay blockchain. Thông tin xác thực VNPT chỉ giữ ở backend.
> - Bằng chứng phiên chỉ giữ tạm thời, có thời hạn dọn dẹp. (Mục 2.10, Bảng 2.9)

**B4.5. Vì sao backend không tin kết quả “thành công” do trình duyệt gửi lên khi eKYC?**
> Vì dữ liệu từ trình duyệt có thể bị sửa. User Service tự gọi các bước OCR, liveness, so khớp qua Gateway, đánh giá bằng chứng của phiên, rồi mới chốt trạng thái. (Mục 2.10, Bảng 3.5)

**B4.6. Admin nhập KYC thủ công có bị lạm dụng không?**
> - Chỉ tài khoản có quyền `KYC_MANAGE` mới làm được.
> - Kết quả gắn nguồn **ADMIN** và ghi người thao tác, phân biệt với kết quả VNPT. Nhập tay **không** biểu thị VNPT đã làm OCR hay sinh trắc.
> - Nhân viên kiểm duyệt tin **không** có quyền sửa KYC. (Mục 2.10, Bảng 1.2)

**B4.7. Secret (khóa API VNPT, OpenAI, private key ví…) được quản lý thế nào?**
> Giữ ở backend, nạp bằng biến môi trường. Production khai báo trên Dokploy, **không đưa vào repository** hay ứng dụng giao diện. (Mục 4.1.2, 4.1.4, 4.6)

**B4.8. Hệ thống chống SQL injection, XSS, CSRF thế nào?** ⚠
> Báo cáo **không** có mục riêng. Nếu bị hỏi, trả lời theo *kiến thức chung* và nói rõ đó là cơ chế của framework:
> - **SQL injection:** JPA/Hibernate dùng truy vấn tham số hóa.
> - **XSS:** React mặc định escape nội dung hiển thị.
> - **Đầu vào:** backend kiểm tra dữ liệu tại thời điểm tiếp nhận (Mục 2.6). Kiểm tra trên client chỉ hỗ trợ nhập đúng.
>
> Rồi nhận: “Nhóm chưa thực hiện kiểm thử xâm nhập (pentest) riêng.” **Không** khẳng định chi tiết lưu token hay CSRF nếu chưa kiểm tra mã.

**B4.9. Có ghi audit log không?**
> Có lịch sử nghiệp vụ theo từng miền: `payment_events`, `listing_status_history`, dấu vết hợp đồng, lịch sử quyết định kiểm duyệt. ⚠ **Chưa có dịch vụ audit tập trung**; đây là hạn chế và hướng phát triển. (Bảng 3.4, Mục 5.3, 5.4)

**B4.10. Có xác thực nhiều lớp (MFA) không?**
> ⚠ Báo cáo không nêu MFA là tính năng đã bật. Trả lời: “Đăng nhập do Keycloak quản lý. *Kiến thức chung:* Keycloak hỗ trợ OTP và MFA ở cấu hình realm; trong phạm vi khóa luận nhóm chưa đánh giá tính năng này.” Nhóm tự kiểm tra cấu hình realm trước.

**B4.11. Hệ thống có tuân thủ Luật Bảo vệ dữ liệu cá nhân không?**
> Nhóm áp dụng các nguyên tắc: thu thập tối thiểu, truyền HTTPS, không lưu ảnh thô, mã hóa định danh, giới hạn người xem, không đưa PII lên AI hay blockchain (Bảng 2.9).
>
> ⚠ Báo cáo nêu Nghị định 356/2025 yêu cầu hồ sơ đánh giá tác động, nhưng **không nói nhóm đã lập hồ sơ đó**. Trả lời: “Đây là bước cần làm trước khi vận hành thật.”

**B4.12. Giới hạn lưu lượng thế nào? Khách chưa đăng nhập spam AI thì sao?**
> - Gateway giới hạn theo IP bằng Redis.
> - AI cho khách: tối đa 3 câu mỗi phiên, 20 yêu cầu mỗi phút, 120 yêu cầu mỗi ngày; ngữ cảnh lưu 1 giờ. (Bảng 2.3, Mục 4.4.6)

### B5. Dữ liệu và lưu trữ · 🎤 Tuấn

**B5.1. Vì sao dùng cả PostgreSQL và MongoDB?**
> - **PostgreSQL:** dữ liệu quan hệ cần transaction, ràng buộc, truy vấn có cấu trúc (tin đăng, hợp đồng, khoản tiền).
> - **MongoDB:** dữ liệu document linh hoạt (hội thoại, tin tức, feed thông báo, hội thoại AI) và **không** dùng làm nguồn quyết định giao dịch.
> - Chọn hai kho theo kiểu dữ liệu không có nghĩa dùng được một transaction chung cho cả hai. (Mục 2.8, Bảng 2.7, 2.17)

**B5.2. Mỗi service có database riêng không?** ⚠
> **Trả lời trung thực (theo mã nguồn và báo cáo):**
> - Năm miền Java dùng **chung kết nối PostgreSQL** của hs-api-service; trách nhiệm đọc ghi phân theo service.
> - Chat, News, Notification dùng **các database MongoDB riêng**.
> - AI dùng **PostgreSQL/pgvector riêng** cho tri thức và MongoDB cho hội thoại.
>
> Nguyên tắc: service khác đi qua API, không sửa dữ liệu ngoài trách nhiệm. (Mục 2.1.3, 3.4.1, 3.4.2)

**B5.3. Redis lưu gì?**
> Chỉ trạng thái ngắn hạn: giới hạn lưu lượng tại Gateway và dữ liệu có thời hạn theo cấu hình. Không lưu dữ liệu nghiệp vụ lâu dài. (Bảng 2.7)

**B5.4. Ảnh, PDF, minh chứng lưu ở đâu, bảo mật thế nào?**
> - Nội dung nằm trên kho object tương thích S3 (khu riêng tư). Metadata nằm trong PostgreSQL do Storage Service quản lý.
> - Khi tải, service kiểm tra quyền trên hồ sơ rồi cấp **URL có thời hạn**, trỏ **đúng phiên bản** (Version ID).
> - Không dùng đường dẫn công khai tồn tại lâu dài. (Mục 2.8)

**B5.5. Em giải thích ERD trên slide 9?**
> Đây là ERD miền **Contract** (Hình 3.15), miền nhiều trạng thái nhất. Các nhóm bảng:
> - Mẫu hợp đồng (template).
> - Hợp đồng (`contracts`) và các phiên bản (`contract_revisions`).
> - Tài liệu PDF (`contract_documents`).
> - Yêu cầu ký (`workflow_signing_documents`).
> - Phụ lục, gia hạn, kết thúc, hóa đơn tháng.
>
> Báo cáo còn ERD Listing, Payment, tri thức AI (Hình 3.14–3.17). (Mục 3.4.1, Bảng 3.4)
>
> ⚠ Trước buổi bảo vệ, mở Hình 3.15 thật kỹ để chỉ được từng bảng.

**B5.6. Có sao lưu, khôi phục dữ liệu không?** ⚠
> Báo cáo chỉ nêu nguyên tắc: sao lưu và khôi phục phải giữ liên hệ giữa bản ghi nghiệp vụ, metadata và phiên bản object (Mục 2.8). **Không** mô tả lịch backup cụ thể. Nhóm tự xác nhận thực tế trên server, rồi trả lời trung thực.

**B5.7. Một người xóa hội thoại chat thì người kia có mất không?**
> Không. Chat Service ẩn hội thoại và làm trống lịch sử hiển thị **cho riêng người xóa**; người còn lại vẫn giữ. (Mục 4.4.3)

### B6. Triển khai và CI/CD · 🎤 Tuấn

**B6.1. Hệ thống được triển khai thế nào (slide 10)?**
> - Hai frontend (web, admin) chạy trên **Vercel**.
> - Backend, Keycloak và hạ tầng dữ liệu chạy trên **một máy AWS EC2** do **Dokploy** quản lý; các Compose riêng nối qua mạng overlay `hs-network`.
> - HTTPS dùng **Let’s Encrypt**.
> - Biến môi trường production khai báo trên Dokploy.
> - Sáu tên miền: `homespace.id.vn`, `admin.`, `api.`, `auth.`, `notification.`, `dokploy.`. (Mục 4.6, Bảng 4.9)

**B6.2. CI/CD hoạt động cụ thể ra sao? Ví dụ với Core API?**
> 1. Đẩy mã lên GitHub.
> 2. Workflow GitHub Actions chạy kiểm thử và build Docker image.
> 3. Đẩy image lên Docker Hub với hai tag: **mã commit** và **latest**.
> 4. Dokploy nhận webhook, kéo image mới và chạy lại.
>
> Có **8 workflow** phát hành image: hs-api-service, Gateway, Discovery, Chat, News, Notification, AI, Keycloak. (Mục 4.6)

**B6.3. Vì sao gắn cả tag commit và latest?**
> “latest” là bản mới nhất để triển khai. Tag mã commit cho biết chính xác image được build từ commit nào và cho phép **quay lại** một bản cụ thể khi bản mới có lỗi. *Kiến thức chung.*

**B6.4. Chỉ một máy EC2, vậy máy đó hỏng thì sao?**
> ⚠ Trả lời thẳng: hiện là điểm lỗi đơn. Phạm vi khóa luận không bao gồm vận hành theo SLA thương mại (Mục 1.3.2). Vì mọi service đã là Docker image trên Docker Hub, có thể dựng lại trên máy khác, hoặc chuyển sang nhiều node khi cần mở rộng. Kèm theo là giám sát tập trung (Mục 5.4).

**B6.5. Cấu hình máy EC2, chi phí vận hành bao nhiêu?** ⚠
> Báo cáo **không có**. Nhóm tự điền trước buổi bảo vệ: loại instance, RAM/CPU, chi phí mỗi tháng, chi phí OpenAI. Nếu không chắc, nói “nhóm chưa tổng hợp chính xác, sẽ bổ sung”.

**B6.6. Giám sát và log thế nào?**
> Gateway ghi log yêu cầu để truy vết lỗi. Môi trường dev có pgAdmin, RedisInsight, Kafka UI. ⚠ **Chưa có giám sát log và metric tập trung**; đây là hướng phát triển. (Bảng 2.3, Mục 4.1.4, 5.4)

**B6.7. Vì sao chọn Dokploy mà không dùng Kubernetes?** ⚠
> Báo cáo không giải thích. *Gợi ý (nhóm xác nhận):* Dokploy chạy Docker Compose trên một máy, đủ cho quy mô khóa luận và đơn giản hơn nhiều so với vận hành một cụm Kubernetes. Image Docker vẫn dùng lại được nếu chuyển sang Kubernetes sau này.

**B6.8. App mobile phát hành thế nào?**
> Tài liệu bàn giao mobile (26/11/2026) ghi nhận typecheck đạt và **xuất bundle Android** thành công. Push native triển khai trên Android. ⚠ Báo cáo không nêu đã đưa lên Google Play/App Store hay hỗ trợ iOS; không khẳng định điều đó. (Mục 4.1.3, 4.5)

**B6.9. Môi trường phát triển dựng thế nào?**
> `docker-compose.yml` dựng PostgreSQL, PostgreSQL/pgvector cho AI, MongoDB, Redis, Kafka, Keycloak, Gotenberg, kèm pgAdmin, RedisInsight, Kafka UI. Volume giữ dữ liệu; healthcheck báo dịch vụ sẵn sàng. (Mục 4.1.4)

### B7. Trợ lý AI · 🎤 Tuấn

**B7.1. Trợ lý AI hoạt động thế nào (slide 11–12)?**
> Có hai nguồn dữ liệu cho hai loại câu hỏi:
> - **Câu hỏi quy trình** (thuê nhà thế nào, ký hợp đồng ra sao): RAG truy hồi tối đa 5 đoạn từ 23 tài liệu nghiệp vụ, độ tương đồng ≥ 0,80, rồi gpt-4o-mini trả lời dựa trên các đoạn đó.
> - **Câu hỏi về dữ liệu hiện hành** (tìm phòng, giá, trạng thái hợp đồng, lịch hẹn): gpt-4.1-mini lập kế hoạch gọi **công cụ API** của Listing và Contract **theo danh tính người hỏi**.
>
> Ngữ cảnh hội thoại giữ tiêu chí tìm nhà và nhóm tin đang xem để hỏi tiếp, phân trang, so sánh. (Mục 2.11, 4.2.4, 4.4.6)

**B7.2. RAG là gì? Vì sao không fine-tune mô hình?**
> RAG cho mô hình “mở tài liệu” trước khi trả lời: tìm các đoạn liên quan rồi đưa vào ngữ cảnh. (Mục 2.11, tài liệu [1])
>
> *Kiến thức chung, lý do không fine-tune:* RAG cập nhật tri thức chỉ bằng cách sửa tài liệu, không phải huấn luyện lại; câu trả lời gắn với nguồn kiểm tra được; chi phí thấp hơn. Còn dữ liệu thay đổi liên tục như giá, trạng thái thì không fine-tune hay RAG gì cả mà đọc trực tiếp từ API.
>
> Báo cáo so sánh: FAQ cố định dễ kiểm soát nhưng cứng nhắc; mô hình sinh thuần thì linh hoạt nhưng có thể nói về tin đã cũ. HomeSpace kết hợp RAG với API. (Mục 2.17)

**B7.3. AI có bịa thông tin không? Làm sao không lộ dữ liệu của người khác?**
> - Câu hỏi quy trình chỉ trả lời từ các đoạn truy hồi được.
> - Dữ liệu giao dịch luôn đọc từ API bằng danh tính người hỏi, nên không đọc được dữ liệu ngoài quyền. Công cụ kiểm soát phạm vi dữ liệu **trước khi** đưa vào ngữ cảnh mô hình.
> - AI **không** tự thay đổi trạng thái giao dịch.
>
> Nói rõ giới hạn: đã đạt 904 ca offline và 5/5 smoke, nhưng **86 case nghiệm thu với dữ liệu thật và chỉ số Recall@k, độ bám nguồn chưa đo**. (Mục 2.5, 4.5.5)

**B7.4. Vì sao ngưỡng 0,80 và lấy 5 đoạn?** ⚠
> Báo cáo chỉ nêu giá trị (Mục 4.4.6), **không** nêu cách chọn. *Gợi ý (kiến thức chung, nhóm xác nhận):*
> - Mô hình e5 cho điểm cosine thường khá cao, nên ngưỡng 0,80 lọc bỏ đoạn liên quan yếu.
> - 5 đoạn cân bằng giữa đủ ngữ cảnh và chi phí token.
>
> Hai tham số được cấu hình bằng biến môi trường. Nói thêm: “Chỉ số Recall@k để tinh chỉnh ngưỡng này nằm trong hướng phát triển.”

**B7.5. Vì sao dùng hai mô hình GPT khác nhau?** ⚠
> Theo báo cáo: gpt-4o-mini sinh câu trả lời RAG; gpt-4.1-mini lập kế hoạch gọi công cụ và trình bày kết quả tin đăng (Mục 4.4.6). *Gợi ý lý do (nhóm xác nhận):* gpt-4.1-mini làm theo chỉ dẫn và gọi công cụ tốt hơn; gpt-4o-mini rẻ, đủ tốt cho trả lời dựa trên tài liệu.

**B7.6. Vì sao embedding chạy trên máy còn LLM gọi OpenAI?**
> multilingual-e5-small là mô hình nhỏ, hỗ trợ tiếng Việt, chạy được trên CPU bằng sentence-transformers và không tốn phí mỗi lượt. Sinh câu trả lời cần LLM lớn nên gọi API OpenAI. (Mục 4.4.6)

**B7.7. Gửi câu hỏi người dùng sang OpenAI có vấn đề quyền riêng tư không?**
> - Ảnh eKYC và PII nhạy cảm không đưa vào AI (Bảng 2.9).
> - Công cụ chỉ trả dữ liệu người hỏi được phép xem.
> - Người dùng được thông báo đây là công cụ hỗ trợ (UC013).
>
> ⚠ Nội dung câu hỏi vẫn đi qua API OpenAI. Trước khi vận hành thật cần chính sách quyền riêng tư nói rõ điều này; nhận đây là điểm cần hoàn thiện.

**B7.8. Chất lượng trợ lý được đánh giá thế nào?**
> Theo Bảng 4.8:
>
> | Hạng mục | Kết quả |
> |---|---|
> | Kiểm thử đơn vị và corpus offline | 904 đạt |
> | Logic giao diện chat web | 24 đạt |
> | Tích hợp PostgreSQL | Đạt |
> | Smoke với gpt-4.1-mini thật | 5/5 lượt (3 cách hỏi về phí + 2 lượt hỏi lý do; công cụ backend giả lập) |
> | 86 case nghiệm thu với dữ liệu thật | **Chưa chạy** |
> | UAT | **Chưa chạy** |
>
> Đã chuẩn bị bộ 100 câu chuẩn hóa `quality_100.json` cho bước tiếp theo. Vì vậy tiêu chí AI chỉ “Đạt một phần”.

**B7.9. AI có tự đặt lịch, chấp thuận thuê hay ký hợp đồng giúp người dùng không?**
> Không. Công cụ hợp đồng và lịch hẹn chủ yếu đọc và hướng dẫn. Chấp thuận thuê, xác nhận tiền, ký số vẫn do người dùng thực hiện qua màn nghiệp vụ. (Mục 4.2.4, Bảng 1.2)

**B7.10. Hỏi “ai đang chờ ký hợp đồng của tôi?” thì AI lấy thông tin ở đâu?**
> Đọc hồ sơ và trạng thái ký **từ Contract Service**, không suy ra từ tài liệu hướng dẫn. Không có quyền hoặc dữ liệu không khả dụng thì AI giải thích kết quả tương ứng. (Mục 2.5)

**B7.11. OpenAI bị lỗi hoặc hết hạn mức thì sao?** ⚠
> Báo cáo không mô tả cơ chế dự phòng cho chat AI. Trả lời theo kiến trúc: AI là service riêng, nên AI lỗi thì chức năng trợ lý tạm không dùng được. Tìm kiếm bằng bộ lọc, hợp đồng, thanh toán vẫn hoạt động. Gợi ý giá dùng mô hình scikit-learn cục bộ, **không gọi LLM**, nên không phụ thuộc OpenAI (theo mã nguồn `estimator.py`).

**B7.12. Kho tri thức cập nhật thế nào?**
> AI Service có router quản lý tri thức. Tài liệu có phiên bản (`knowledge_document_versions`), được chia đoạn, tính embedding và lập chỉ mục lại (tiến trình nạp tri thức). Không cần huấn luyện lại mô hình. (Mục 3.4.1, 4.2.4)

**B7.13. Vì sao không dùng vector database riêng như Pinecone hay Elasticsearch?**
> pgvector chạy ngay trong PostgreSQL. Hệ thống dùng lại kho đã có, ít thành phần vận hành hơn, và vẫn hỗ trợ tìm vector gần nhất theo cosine. (Mục 2.8, tài liệu [14])

**B7.14. AI hỗ trợ so sánh yêu cầu thuê là gì?**
> Chủ nhà nhận nhiều yêu cầu thuê thì AI tóm tắt và so sánh thông tin **được phép đọc** để tham khảo. AI **không** tự chấp thuận người thuê; chủ nhà quyết định. (Bảng 2.10, Mục 4.2.4)

**B7.15. Khách chưa đăng nhập dùng AI được không? Lịch sử lưu ở đâu?**
> Được, tối đa 3 câu mỗi phiên, ngữ cảnh giữ 1 giờ. Hội thoại khách xử lý ngoài kho lịch sử tài khoản (`ai_guest_limits` lưu giới hạn). Người đã đăng nhập lưu ở `ai_conversations` (MongoDB). (Mục 3.4.2, 4.4.6)

---
### B8. Hợp đồng điện tử và ký số · 🎤 Minh

**B8.1. Hợp đồng được tạo thế nào (UC016)?**
> 1. Khi yêu cầu thuê được chấp thuận và hồ sơ đủ điều kiện (KYC, nghĩa vụ tài chính, thời điểm mở ký), hệ thống kiểm tra quyền và quan hệ hai bên.
> 2. Chọn mẫu theo loại hình nhà, tự điền dữ liệu từ hồ sơ hai bên, yêu cầu thuê, tin đăng, thanh toán.
> 3. Chủ nhà chỉnh các điều khoản **được phép**. Hệ thống đánh dấu trường thay đổi, lưu phiên bản mới, kết xuất PDF xem trước (qua Gotenberg).
> 4. Chủ nhà xác nhận và ký. Hệ thống gửi cho người thuê. (UC016, Mục 2.12)

**B8.2. Luồng ký số diễn ra thế nào (UC018, slide 13–14)?**
> 1. Kiểm tra quyền, lượt ký, điều kiện hồ sơ.
> 2. Lấy chứng thư khả dụng từ SmartCA cho người ký chọn.
> 3. Kiểm tra đồng ý ký và chống yêu cầu trùng. Lấy **PDF đúng phiên bản**, tính digest, gửi yêu cầu ký.
> 4. Người ký xác nhận trên app VNPT SmartCA.
> 5. Backend polling kết quả, **nhúng chữ ký vào PDF, kiểm tra, lưu** theo phiên bản object, chuyển lượt cho bên tiếp theo.
> 6. Người thuê lặp lại các bước trên PDF đã có chữ ký chủ nhà.
> 7. Đủ hai chữ ký: `SIGNED_FINAL` → `ACTIVE`, tạo yêu cầu ghi proof blockchain. (UC018, Bảng 2.11)

**B8.3. Vì sao chủ nhà ký trước?** ⚠
> Báo cáo quy định thứ tự (Mục 2.12, 1.6) nhưng không nêu lý do. *Gợi ý (nhóm xác nhận):* chủ nhà là bên soạn và bổ sung điều khoản, ký trước để cam kết với nội dung mình đưa ra. Người thuê ký sau trên đúng bản đã có chữ ký chủ nhà, nên biết chắc bên kia đã cam kết.

**B8.4. Hợp đồng ký trên HomeSpace có giá trị pháp lý không?**
> Về cơ sở pháp lý:
> - Luật Giao dịch điện tử 20/2023/QH15 công nhận hợp đồng điện tử là thông điệp dữ liệu, có giá trị như bản gốc khi bảo đảm toàn vẹn và khả năng truy cập.
> - Chữ ký số dùng chứng thư của CA hợp lệ (chưa hết hạn, tạm dừng, thu hồi, theo NĐ 23/2025) là căn cứ xác minh người ký. (Mục 1.5, 2.12)
>
> ⚠ **Trung thực:** trong khóa luận, SmartCA mới kiểm thử với **provider giả lập**, chưa nghiệm thu với tenant VNPT thật, nên chưa có hợp đồng nào ký bằng chứng thư thật. Đây là lý do tiêu chí Hợp đồng “Đạt một phần”. (Bảng 5.1, Mục 5.3)

**B8.5. Ký xong muốn sửa hợp đồng thì sao?**
> - Chữ ký gắn với **đúng một phiên bản**, không chuyển sang nội dung khác.
> - Trước khi ký đủ: sửa thì tạo phiên bản mới và phải ký lại.
> - Sau khi hợp đồng có hiệu lực: thay đổi điều kiện đi qua **phụ lục** hoặc văn bản nghiệp vụ tương ứng. (Mục 2.12)

**B8.6. Thông tin hai bên trong hợp đồng lấy từ đâu? Người dùng sửa hồ sơ sau đó thì sao?**
> Lấy từ **hồ sơ KYC đã xác minh** (họ tên, số căn cước, ngày sinh…), lưu thành **snapshot**; giao diện khóa không cho sửa. Hồ sơ người dùng thay đổi sau này **không** làm đổi hợp đồng. Khoản tiền đã chốt trong hồ sơ thuê cũng không bị sửa ngầm. (Mục 2.12, 4.4.2)

**B8.7. Nếu người ký dùng chứng thư của người khác?**
> Hệ thống **đối chiếu số căn cước** của người ký với chứng thư. Không khớp, hoặc chữ ký không hợp lệ, thì **không lưu bản ký** và báo lỗi. (UC018 ngoại lệ 7.1, Mục 4.4.2)

**B8.8. Một bên từ chối ký hoặc quá hạn ký thì sao?**
> Mỗi lượt ký kiểm tra đúng phiên bản và chặn yêu cầu trùng. Bị từ chối hoặc hết hạn thì giữ nguyên bản trước. Các trường hợp quá hạn ký, hủy hồ sơ được lưu bằng trạng thái để hai bên tiếp tục đối soát. Yêu cầu ký đang xử lý phải đối soát với nhà cung cấp trước khi hủy. (Mục 1.6, 4.4.1)

**B8.9. Vì sao SmartCA dùng polling mà không chờ callback?**
> Báo cáo: SmartCA được theo dõi bằng polling, cùng trạng thái yêu cầu, mã giao dịch nhà cung cấp và kết quả xử lý PDF (Mục 2.12, NFR10). Polling chủ động hỏi lại kết quả nên không phụ thuộc việc nhận callback, và tiếp tục được sau gián đoạn. ⚠ Lý do thiết kế API phía VNPT thì báo cáo không nêu; không suy đoán thêm.

**B8.10. Gotenberg dùng để làm gì?**
> Chuyển tài liệu hợp đồng (dựng từ mẫu và dữ liệu) sang **PDF** trước quy trình ký SmartCA. Gotenberg chạy như một container trong Docker Compose. (Mục 4.1.4)

**B8.11. Hợp đồng cọc và hợp đồng thuê khác nhau thế nào?**
> Một hồ sơ thuê có thể có **hợp đồng cọc** (giữ chỗ), **hợp đồng thuê** và **phụ lục**. Mỗi tài liệu được ký, lưu và có thể tạo proof riêng. Registry ghi kèm mã hồ sơ và loại tài liệu (`registerDocumentWithLineage`) để truy nguyên các tài liệu của cùng một hồ sơ. (Mục 2.13, 4.4.4)

**B8.12. Mẫu hợp đồng do ai quản lý?**
> Admin tạo và phát hành mẫu hợp đồng **có phiên bản** (UC032). Hợp đồng được tạo từ mẫu phù hợp với loại hình nhà. (Bảng 3.2, UC016)

### B9. Blockchain · 🎤 Minh

**B9.1. Đã có chữ ký số rồi, blockchain thêm được gì?** ⭐
> Hai cơ chế giải quyết hai việc khác nhau:
> - **Chữ ký số** gắn nội dung đã ký với chứng thư người ký, là căn cứ về danh tính và chữ ký.
> - **Proof blockchain** lưu hash của PDF cuối lên một sổ cái công khai mà **chính HomeSpace cũng không sửa được**, để bất kỳ bên có quyền nào đối chiếu **độc lập** rằng tệp đang cầm trùng với bản đã ghi nhận.
>
> Hash **không** chứng minh danh tính, quyền sở hữu nhà hay tính hợp pháp của điều khoản. (Mục 1.2.2, 1.5, 2.13)

**B9.2. Sao không lưu hash trong database của HomeSpace là đủ?**
> Database do HomeSpace quản lý, nên về nguyên tắc người quản trị có thể sửa cả tệp lẫn hash. Ghi lên blockchain công khai thì sau khi xác nhận, hash không sửa được, kể cả bởi HomeSpace. Các bên có thể kiểm tra qua Etherscan mà không cần tin HomeSpace. (Mục 1.5: “giúp các bên đối chiếu độc lập”)

**B9.3. Sao không đưa cả file PDF lên blockchain?**
> - Chi phí gas cao với dữ liệu lớn.
> - Dữ liệu cá nhân và nội dung hợp đồng không được công khai trên chuỗi.
>
> On-chain chỉ có mã tài liệu, hash, mã hồ sơ, loại tài liệu; hash đủ để phát hiện tệp bị thay đổi. (Bảng 2.12)

**B9.4. Nếu mở PDF rồi lưu lại hoặc xuất lại thì sao?**
> Hash tính từ **byte của tệp**, nên xuất lại PDF có thể làm hash thay đổi dù hiển thị giống nhau. Vì vậy proof luôn dùng **PDF cuối đã ký** đúng phiên bản lưu trữ, không dùng bản nháp hay xem trước. (Mục 2.13)

**B9.5. Xác minh hợp đồng thế nào (UC020)?**
> Tính SHA-256 của PDF cần kiểm tra rồi so với `documentHash` đã đăng ký theo cùng `documentId`, qua hàm chỉ đọc `verifyDocument`. Khi người có quyền tải PDF cuối, `ContractDocumentIntegrityService` tự tính lại hash, so với giá trị đã lưu, và đối chiếu on-chain nếu proof đã CONFIRMED. (UC020, Mục 4.4.4)

**B9.6. Proof đi qua những trạng thái nào? Tại sao tách khỏi trạng thái ký?**
> - Trạng thái proof: `PENDING` (đã tạo bản ghi, đã tính hash) → `SUBMITTED` (worker đã gửi giao dịch) → `CONFIRMED` hoặc `FAILED` (theo receipt).
> - Tách khỏi trạng thái ký vì tài liệu có thể **đã ký đủ** trong khi proof **đang chờ** xác nhận. Lỗi RPC không được làm hỏng trạng thái hợp đồng. (Mục 2.13, 4.4.4)

**B9.7. Ai trả phí gas? Ai được ghi lên registry?**
> Chỉ **ví owner của backend** được ghi (Ownable2Step của OpenZeppelin), nên giao dịch ghi proof do ví này gửi và trả gas bằng ETH thử nghiệm Sepolia. Chuyển quyền owner phải qua hai bước, bên nhận chấp nhận. Khóa của ví nằm trong biến môi trường backend, không đưa vào repository. (Mục 4.4.4, 4.6)

**B9.8. Có ghi đè được proof đã có không?**
> Không. `registerDocument` không cho ghi đè proof đã tồn tại. Foundry có ca “chặn ghi trùng” và từ chối người ghi không có quyền. (Mục 4.4.4, 4.5.3)

**B9.9. Bảng 4.6 có 3 proof cùng hash, vì sao?**
> Ba bản ghi được tạo từ **cùng một tệp PDF** trong các lượt chạy thử, trên **hai lần triển khai registry**, mỗi lượt dùng một `documentId` khác nhau. Cùng tệp thì cùng SHA-256. (Mục 4.5.3)

**B9.10. Hội đồng có tự kiểm chứng được không?**
> Được. Tra địa chỉ registry ở Bảng 4.6 trên **sepolia.etherscan.io** để xem giao dịch và sự kiện `DocumentRegistered`, rồi gọi `verifyDocument` với cặp `documentId`/`documentHash`. ⚠ Mở sẵn tab Etherscan trước buổi bảo vệ.

**B9.11. Sepolia chỉ là mạng thử nghiệm, vậy proof có giá trị thực tế không?**
> Trong khóa luận, Sepolia dùng để **kiểm chứng kỹ thuật** luồng ghi và đọc proof: 3 bản ghi thật, 29 ca Foundry. Chuyển sang mainnet hoặc layer 2 cần đánh giá chi phí và pháp lý trước; đây là hướng phát triển. Tỷ lệ thành công và thời gian xác nhận chưa đo trên số lượng lớn. (Mục 4.5.3, 5.4)

**B9.12. Vì sao dùng Ethereum công khai mà không dùng blockchain riêng (Hyperledger…)?** ⚠ *kiến thức chung*
> Mục đích là để các bên **đối chiếu độc lập**, không phụ thuộc HomeSpace (Mục 1.5). Chuỗi riêng do một bên vận hành thì độ độc lập thấp hơn. Ethereum có công cụ tra cứu công khai (Etherscan) và hệ sinh thái kiểm thử (Foundry, OpenZeppelin).

**B9.13. Vì sao chọn Sepolia?** *kiến thức chung*
> Sepolia là testnet Ethereum được khuyến nghị cho phát triển ứng dụng và smart contract. Testnet cũ Goerli đã ngừng. ETH Sepolia không có giá trị nên không phát sinh chi phí thật.

**B9.14. Smart contract có lỗ hổng không? Đã audit chưa?**
> 29 ca Foundry kiểm tra:
> - Gán owner, đăng ký hash, phát sự kiện.
> - Từ chối người ghi không có quyền, từ chối mã hay hash rỗng.
> - Không xác minh tài liệu chưa đăng ký hoặc hash bị sửa, chặn ghi trùng, nhóm tài liệu theo hồ sơ, chuyển quyền hai bước.
> - 2 ca fuzz.
> - EthPayment: sai ví, sai số tiền, báo giá hết hạn, chữ ký sai, dùng lại `paymentId`, đổi ví ký.
> - Script triển khai từ chối mạng chính.
>
> Dùng thư viện OpenZeppelin đã phổ biến. ⚠ **Chưa có audit độc lập từ bên thứ ba**; cần có trước khi lên mạng chính. (Mục 4.5.3)

**B9.15. Blockchain có chứng minh quyền sở hữu nhà không?**
> **Không.** Proof chỉ chứng minh tính toàn vẹn **byte của tệp**, không xác nhận danh tính người ký hay quyền sở hữu nhà. Ứng dụng blockchain trong bất động sản còn thách thức pháp lý và chất lượng dữ liệu (tài liệu [28]). (Mục 5.3)

**B9.16. Vì sao chờ 3 block xác nhận khi thanh toán ETH?** ⚠ *gợi ý*
> Báo cáo nêu con số 3 (Mục 4.4.4). Lý do chung: chờ thêm vài block để giảm rủi ro giao dịch bị đảo ngược do tái tổ chức chuỗi, mà vẫn đủ nhanh (*kiến thức chung:* mỗi block khoảng 12 giây). Con số có thể điều chỉnh khi lên mạng chính.

### B10. Thanh toán · 🎤 Minh

**B10.1. Vì sao HomeSpace không giữ tiền thuê?**
> Theo thiết kế, tiền cọc và tiền thuê chuyển **trực tiếp** giữa người thuê và chủ nhà. HomeSpace chỉ quản lý **trạng thái, chứng từ và lịch sử** của khoản tiền. Tiền trả cho nền tảng chỉ có tiền mua gói và lượt đăng tin. (Mục 2.14, 4.4.2)
>
> ⚠ *Kiến thức chung, nếu bị hỏi thêm:* giữ hộ tiền là hoạt động trung gian thanh toán, cần giấy phép riêng. Nói thận trọng: “nhóm không xây dựng chức năng giữ tiền.”

**B10.2. Chủ nhà không xác nhận đã nhận tiền thì sao?**
> Người trả báo chuyển khoản kèm minh chứng (trạng thái `TRANSFER_REPORTED`); bên nhận xác nhận hoặc từ chối. Nếu bên nhận không phản hồi, hệ thống chỉ **tự xác nhận sau hạn** khi đã cảnh báo đủ thời gian **và** không có khiếu nại đang mở. Khoản hoàn tiền có thời hạn riêng. Bất đồng đi qua hồ sơ khiếu nại.
>
> Đây là quy tắc trong HomeSpace, **không phải** đối soát với ngân hàng; nhóm đã nêu trong hạn chế. (Mục 2.14, Bảng 3.5, 5.3)

**B10.3. Người thuê gửi minh chứng giả thì sao?**
> Chủ nhà kiểm tra **tiền thực nhận** trong tài khoản rồi mới xác nhận; không nhận được thì từ chối, có thể mở khiếu nại. Minh chứng chỉ là căn cứ tham khảo, việc “báo đã chuyển” **không** được coi là tiền đã đến. Cơ chế tự xác nhận đặt trách nhiệm kiểm tra lên bên nhận trong thời hạn được cảnh báo. (Mục 2.14, 4.4.2)

**B10.4. VietQR có tự báo tiền đã vào tài khoản không?**
> Không. VietQR chỉ mã hóa tài khoản nhận, số tiền, nội dung chuyển khoản để app ngân hàng điền sẵn. Trong luồng này VietQR **không** có callback xác nhận tiền đã vào tài khoản. (Bảng 3.1, Mục 2.14)

**B10.5. SePay hoạt động thế nào? Làm sao tin được thông báo IPN?**
> - Checkout ký form, người mua trả trên cổng SePay. SePay gửi **IPN** về HomeSpace.
> - Payment Service **xác thực** IPN, nhận diện theo mã tham chiếu, chống xử lý lặp, rồi ghi đơn PAID. Listing cấp hạn mức; hệ thống phát hành biên nhận PDF.
> - **Trang trình duyệt quay về không được dùng làm căn cứ.** (Mục 2.14, Bảng 2.13, 4.4.2)

**B10.6. Thanh toán bằng ETH dùng ví gì? Hoạt động thế nào?** ✅ *theo mã nguồn*
> Dùng ví **MetaMask** (của Consensys): web qua extension trình duyệt, mobile qua thư viện `@metamask/connect-evm`.
> 1. Kết nối MetaMask; ví chuyển sang Sepolia.
> 2. Ký một **thông điệp thách thức** để chứng minh sở hữu ví (không mất phí).
> 3. Backend trả **báo giá ký theo EIP-712**: ví trả, ví nhận, số wei, hạn, `paymentId`.
> 4. Người dùng xác nhận giao dịch gọi hàm `pay` của EthPayment.
> 5. Payment Service đối chiếu receipt, sự kiện `PaymentReceived` và chờ **3 block** rồi mới cấp gói. (Mục 4.4.4)

**B10.7. Số ETH phải trả tính từ đâu?** ✅ *theo mã nguồn*
> `EthVndPriceService` lấy giá ETH/VND từ **API CoinGecko**. Giá phải cập nhật trong vòng 5 phút, không thì từ chối báo giá. Quy đổi giá gói (VND) sang wei, làm tròn lên. Tỷ giá và thời điểm cập nhật được lưu kèm báo giá. Báo giá có hạn; hết hạn thì phải lấy báo giá mới.

**B10.8. Gửi sai số tiền, sai ví, báo giá hết hạn hoặc gửi hai lần thì sao?**
> Hàm `pay` chỉ nhận **đúng ví người mua, đúng số tiền, báo giá còn hạn**, và từ chối `paymentId` đã dùng. Các ca này đều có trong 10 ca Foundry của EthPayment. Khoản trả thừa (nếu có) được ghi nhận riêng (`membership_overpayments`) để hoàn, tách khỏi quyền đã cấp. (Mục 4.4.4, 4.5.3, 2.14)

**B10.9. Dùng tiền mã hóa ở Việt Nam có hợp pháp không?** ⚠ *kiến thức chung, nói thận trọng*
> HomeSpace **chỉ dùng ETH trên Sepolia**, là tiền thử nghiệm **không có giá trị thị trường**, để minh họa kỹ thuật thanh toán qua smart contract. Thanh toán thật cho gói dùng SePay; tiền thuê không dùng ETH. (Mục 2.14, 5.2)
>
> *Kiến thức chung:* theo quy định hiện hành, tiền mã hóa không phải phương tiện thanh toán hợp pháp tại Việt Nam. Vì vậy dùng mainnet cần đánh giá pháp lý trước (Mục 5.4).

**B10.10. Không có MetaMask thì sao?**
> Trang báo cần cài và mở MetaMask; người dùng vẫn mua gói qua **SePay**. *(Theo mã nguồn `app/dashboard/membership/eth/page.tsx`.)*

**B10.11. Có đối soát tự động với ngân hàng cho tiền thuê không?**
> Chưa. Tiền thuê dựa trên minh chứng và xác nhận của bên nhận. Tích hợp đối soát ngân hàng tự động khi có kết nối chính thức là hướng phát triển. (Mục 5.3, 5.4)

**B10.12. Mua gói hai lần liên tiếp do bấm nhầm thì sao?**
> Mua lặp cùng gói trong **10 phút** sau một đơn đã thanh toán thì phải xác nhận mua lại. Khoản trả dư được ghi riêng để xử lý hoàn. (Mục 4.4.2)

### B11. Giao diện · 🎤 Minh

**B11.1. Hệ thống có những giao diện nào? Khác nhau ra sao?**
> - **Web người dùng** (Next.js): trình bày cùng lúc tài liệu, điều khoản, lịch sử.
> - **App mobile** (React Native/Expo): ưu tiên các bước thao tác trong hành trình thuê, chọn minh chứng trên thiết bị, push Android.
> - **Cổng quản trị** (React/Vite): hàng đợi kiểm duyệt, chi tiết xử lý, thống kê, KYC, khiếu nại, tin tức, theo dõi blockchain, trang mô hình giá.
>
> Cả ba dùng chung trạng thái từ backend. (Mục 2.6, 4.2.3)

**B11.2. Slide 17 cho thấy gì?**
> Danh sách nhà trên web (Hình 4.1) và các màn mobile trong luồng cọc: hướng dẫn chuyển khoản và mã VietQR (Hình 4.6), chờ chủ nhà xác nhận (Hình 4.8), mở hồ sơ hợp đồng (Hình 4.9). (Mục 4.3)

**B11.3. Logic nghiệp vụ nằm ở frontend hay backend?**
> Ở **backend**. Quyền truy cập, số tiền, điều kiện chuyển trạng thái do backend quyết định. Client chỉ nhập liệu, điều hướng, hiển thị thao tác được phép theo kết quả API. Kiểm tra trên client chỉ giúp nhập đúng. (Mục 2.6)

**B11.4. App có chạy iOS không?** ⚠
> Báo cáo ghi nhận xuất bundle **Android** và push native **Android**. Không khẳng định iOS. Nếu nhóm đã thử iOS thì tự bổ sung.

**B11.5. Đã đánh giá trải nghiệm người dùng hoặc khả năng truy cập chưa?** ⚠
> Báo cáo **không** có khảo sát người dùng hay đo accessibility. Trả lời thẳng: “nhóm kiểm tra giao diện qua kiểm thử logic client và kiểm thử Playwright cho chuỗi chấm dứt sớm; khảo sát người dùng thật là bước tiếp theo.”

**B11.6. Chủ nhà có xem báo cáo thu chi không?**
> Có. Dashboard chủ nhà hiển thị số liệu thu chi và xuất báo cáo trong phạm vi tài sản của mình. Màn giám sát tổng hợp việc cần chú ý như hợp đồng sắp hết hạn. (Mục 4.2.3, 4.4.1)

### B12. Kiểm thử · 🎤 Minh

**B12.1. 5.445 ca kiểm thử có chạy đạt hết không?** ⭐
> 5.445 là **số ca khai báo** trong mã nguồn tại 01/12/2026 (đếm `@Test`, `test_`, `it/test`…), **không phải tỷ lệ đạt**. Các lượt chạy có ghi nhận:
> - 60/60 ca Spring Boot (01/12/2026).
> - 5/5 ca Playwright.
> - 486/486 bài mobile (26/11/2026).
> - 904 ca AI offline.
> - 29 ca Foundry trên GitHub Actions.
> - 31 bài tích hợp VNPT (provider giả lập). (Mục 4.5, Bảng 4.3, 4.5)

**B12.2. Vì sao chỉ báo cáo tỷ lệ đạt của 60 ca Spring Boot trong khi hs-core-api khai báo hơn 2.300 ca?**
> 60 ca là bộ ca **thiết kế trong tệp Excel** (6 nhóm × 10 ca) về dữ liệu đầu vào và quy tắc nghiệp vụ, được chạy lại và ghi log chính thức ngày 01/12/2026. Các ca JUnit khác vẫn nằm trong repository và chạy trong workflow GitHub Actions trước khi build image (Mục 4.6).
>
> ⚠ Báo cáo **không công bố** tỷ lệ đạt toàn bộ. Nên chuẩn bị sẵn log GitHub Actions hoặc chạy lại `mvn test` trước buổi bảo vệ để có số liệu.

**B12.3. Bảng 4.5 ghi AI có 673 ca, sao Bảng 4.8 lại 904 ca đạt?** ⚠
> Hai số đo khác thời điểm và khác cách đếm:
> - 673 là số **hàm `test_` khai báo** (đếm 01/12).
> - 904 là số ca **thực thi** trong lượt chạy 01/11, gồm cả kiểm tra corpus. *Kiến thức chung:* với pytest, một hàm có tham số hóa sinh nhiều ca khi chạy.
>
> Báo cáo có ghi số khai báo có thể khác số ca trong các lượt chạy trước (Mục 4.5.2). Nhóm nên chạy `pytest --collect-only -q` để có con số giải thích chắc chắn.

**B12.4. Mobile khai báo 685 ca mà chỉ 486/486?**
> 486/486 là lượt chạy ngày 26/11/2026; 685 là số khai báo ngày 01/12/2026. Mã kiểm thử tiếp tục được bổ sung sau lượt chạy đó. (Mục 4.5.2)

**B12.5. Kiểm thử đầu cuối (E2E) có ít không?**
> Đúng. Báo cáo nói rõ kiểm thử giao diện đầu cuối mới được ghi nhận cho **chuỗi chấm dứt hợp đồng sớm** (5/5 Playwright). Phía client chủ yếu kiểm thử logic hiển thị, tính tiền, gọi API. (Mục 4.5.2)

**B12.6. Độ bao phủ mã (coverage) bao nhiêu?**
> Nhóm **không đo** coverage. Số tệp kiểm thử không dùng làm tỷ lệ bao phủ hay tỷ lệ đạt (Bảng 4.3). Phần lớn ca tập trung ở Contract (1.287 ca) và Listing (463 ca), là các miền nhiều trạng thái nhất. (Mục 4.5.2)

**B12.7. Kiểm thử với nhà cung cấp giả lập thì có đáng tin không?**
> Giả lập kiểm chứng được **logic của HomeSpace**: xử lý kết quả, trạng thái, lỗi, chống trùng. Nó không kiểm chứng hành vi thật của VNPT, camera thật hay thời gian phản hồi thật. Báo cáo luôn phân biệt kết quả giả lập với giao dịch thật, và ghi nghiệm thu thật là hạn chế. (Mục 5.2, 5.3)

**B12.8. Có kiểm thử hiệu năng, tải không?**
> **Chưa.** Chưa đo p50/p95/p99, thông lượng, số người dùng đồng thời. Hướng tiếp theo là k6 hoặc JMeter trên môi trường có cấu hình xác định, kèm giám sát tập trung. (Mục 5.3, 5.4)

**B12.9. Có kiểm thử bảo mật (pentest) không?** ⚠
> Báo cáo không ghi nhận pentest. Có kiểm thử quyền nghiệp vụ, 11 bài Gateway, và kiểm thử quyền trên smart contract. Trả lời: “chưa thực hiện kiểm thử xâm nhập độc lập.”

### B13. Mô hình gợi ý giá thuê · 🎤 Minh

**B13.1. Random Forest là gì? Giải thích đơn giản.** ⭐
> Random Forest là tập hợp **200 cây quyết định**. Mỗi cây học trên một mẫu dữ liệu rút ngẫu nhiên và mỗi lần chia nhánh chỉ xét một phần đặc trưng ngẫu nhiên; dự đoán cuối là **trung bình** của các cây.
>
> Giống hỏi ý kiến 200 người môi giới, mỗi người xem một phần thông tin, rồi lấy trung bình; kết quả ổn định hơn một người. Phương pháp do Leo Breiman công bố năm 2001; HomeSpace dùng `RandomForestRegressor` của scikit-learn. (Mục 4.4.5, tài liệu [22], [23])

**B13.2. Vì sao chọn Random Forest mà không dùng hồi quy tuyến tính, XGBoost hay mạng nơ-ron?** ⚠
> Báo cáo **chỉ so với cách tra bảng trung vị**, không so với mô hình khác. Trả lời thẳng điều đó, rồi nêu lý do theo *kiến thức chung*:
> - Dữ liệu dạng bảng, cỡ vừa (3.000 tin), có quan hệ phi tuyến và tương tác (vị trí × loại hình × nội thất) mà hồi quy tuyến tính khó bắt.
> - Random Forest ít cần tinh chỉnh, ít nhạy ngoại lai, chạy nhanh trên CPU.
> - Mạng nơ-ron cần nhiều dữ liệu hơn.
>
> “So sánh thêm với gradient boosting (XGBoost/LightGBM) là việc nên làm khi có dữ liệu thật.”

**B13.3. Dữ liệu giá là mô phỏng, vậy R² = 0,973 có ý nghĩa gì?** ⭐
> R² = 0,973 cho thấy **quy trình** huấn luyện, đánh giá, xuất bản hoạt động đúng, và mô hình **học đúng quy luật có trong dữ liệu**. Nó **chưa phải** độ chính xác trên thị trường thật, vì giá được sinh từ công thức với mức giá/m² ước tính chưa đối chiếu nguồn công bố. Hướng tiếp theo: thu thập tối thiểu **1.500 tin thật thuộc ít nhất 8 phường** để huấn luyện lại. (Mục 4.4.5, 4.5.4, 5.4)

**B13.4. Sao không dùng dữ liệu thật, hoặc crawl từ các trang đăng tin?** ⚠
> Báo cáo chỉ nói dữ liệu hiện là mô phỏng và nêu điều kiện cần cho dữ liệu thật. *Gợi ý trả lời (nhóm xác nhận):*
> - Nền tảng mới chưa có đủ tin thật.
> - Crawl dữ liệu từ trang khác vướng điều khoản sử dụng và chất lượng dữ liệu không kiểm soát được.
>
> Nhóm chọn xây quy trình hoàn chỉnh trên dữ liệu mô phỏng, có cổng chất lượng, để khi có dữ liệu thật thì chỉ cần huấn luyện lại.

**B13.5. Dữ liệu mô phỏng được sinh như thế nào?**
> 3.000 tin, 31 phường TP.HCM (9 trung tâm, 13 vành đai, 9 ngoại thành), mỗi loại hình (phòng trọ, căn hộ, nhà nguyên căn) 1.000 tin. Tên đường và tọa độ từ OpenStreetMap.
>
> Giá tháng = giá/m² của vùng và loại hình × diện tích × hệ số nội thất × hệ số đặc điểm × hệ số giảm theo khoảng cách tới trung tâm × nhiễu ~10%. Tiện ích không tham gia công thức. Khoảng 2% tin cố ý lệch giá (½ hoặc ×1,8). Dữ liệu nạp qua 3 file SQL rồi xuất ra để huấn luyện. (Mục 4.4.5)

**B13.6. Mô hình dùng những đặc trưng nào?**
> 28 đặc trưng số:
> - Diện tích, phòng ngủ, phòng tắm, số người.
> - Vĩ độ, kinh độ, khoảng cách tới chợ Bến Thành.
> - Mức nội thất, số tiện ích, thang máy, máy lạnh, hồ bơi.
> - Đặc điểm riêng loại hình (mặt tiền, số tầng, WC riêng, bếp riêng…).
> - Mã loại hình.
>
> Tên phường và vùng giá **không** là đặc trưng. (Mục 4.4.5)

**B13.7. Vì sao không đưa tên phường hay vùng giá vào làm đặc trưng?** ⚠
> Báo cáo nêu sự thật nhưng không nêu lý do. *Gợi ý (nhóm xác nhận):*
> - Vùng giá là một thành phần của **công thức sinh dữ liệu**; đưa nó vào thì mô hình “nhìn thấy đáp án”.
> - Dùng tọa độ cho phép mô hình tính giá cho vị trí bất kỳ, kể cả phường chưa có trong dữ liệu.
>
> Hệ quả là ở phường mới, mô hình phải suy vùng giá từ tọa độ và sai nhiều hơn tra bảng (xem B13.9).

**B13.8. Vì sao dự đoán log(giá/m²) rồi mới nhân diện tích?**
> Báo cáo: **giá/m² ổn định hơn** giá tháng, và **cây quyết định không ngoại suy tốt theo diện tích**; nhà diện tích lớn hơn mọi mẫu đã thấy sẽ bị đoán thấp nếu dự đoán thẳng giá tháng. (Mục 4.4.5)
>
> *Kiến thức chung thêm:* lấy log làm phân bố bớt lệch và sai số mang tính tương đối, hợp với thước đo MAPE.

**B13.9. Vì sao ở phường mới, Random Forest lại kém hơn tra bảng (21,6% so với 11,3%)?** ⭐
> Với phường chưa có trong dữ liệu, tra bảng dùng trung vị theo **(vùng, loại hình)**, tức là **được biết vùng giá** của phường. Mô hình thì chỉ suy ra mức giá **từ tọa độ**. Giá/m² phân tầng rõ theo vùng giá (Hình 4.12), nên phường có vùng giá khác các phường đã học ở cùng khoảng cách sẽ bị đoán sai. Ví dụ: **Xã Nhà Bè** thuộc vùng ngoại thành nhưng chỉ cách trung tâm khoảng 9,5 km. (Mục 4.5.4)
>
> *Hướng cải thiện có thể đề xuất (ý kiến nhóm):* kết hợp mô hình với tra bảng ở vùng ít dữ liệu, hoặc bổ sung dữ liệu thật trải đều nhiều phường.

**B13.10. MAPE 9,7% so với 10,5% chỉ hơn 0,8 điểm, vậy dùng mô hình có đáng không?**
> Mô hình thỏa **điều kiện xuất bản**: MAPE trên tập kiểm tra không lớn hơn tra bảng và R² > 0,8. Ngoài con số trung bình, mô hình dùng được đặc điểm chi tiết của từng căn (nội thất, mặt tiền, số tầng…), còn tra bảng chỉ có một giá trị cho mỗi (phường, loại hình). (Mục 4.4.5, 4.5.4)
>
> *Kiến thức chung:* dữ liệu sinh có nhiễu ngẫu nhiên khoảng 10%, nên cả hai phương pháp khó xuống thấp hơn nhiều mức này.

**B13.11. “Khoảng giá tham khảo” hiển thị cho chủ nhà được tính thế nào?** ✅ *theo mã nguồn*
> `hs-ai-service/src/homespace_ai/pricing/estimator.py` tính:
> - Giá gợi ý = exp(dự đoán) × diện tích.
> - Khoảng = giá gợi ý **± MAPE đo trên tập kiểm tra** (≈ 9,7%), làm tròn tới 100.000 đ.
>
> Mã nguồn ghi rõ đây là **khoảng theo sai số phần trăm đã đo, không phải khoảng tin cậy thống kê**. Mô hình chạy cục bộ bằng scikit-learn, không gọi LLM; khi nạp, mô hình kiểm tra đúng phiên bản scikit-learn và đúng danh sách đặc trưng.

**B13.12. Permutation importance cho thấy gì? Vì sao diện tích lại ít quan trọng?**
> Xáo trộn từng đặc trưng trên tập kiểm tra rồi đo MAPE tăng (trung bình 5 lần). **Vị trí +46,1 điểm**; loại hình +1,3; mặt tiền +1,2; nội thất +1,1; diện tích đất +0,9; số tầng +0,7; mỗi tiện ích ≤ 0,2.
>
> Điều này phản ánh **công thức sinh dữ liệu**: giá/m² phụ thuộc chủ yếu vùng giá và khoảng cách, tiện ích không có trong công thức. Diện tích thấp vì mô hình dự đoán **giá/m²** rồi mới nhân diện tích; không có nghĩa diện tích không ảnh hưởng giá tháng. (Mục 4.5.4, Hình 4.14)

**B13.13. Vì sao dùng permutation importance mà không dùng `feature_importances_` có sẵn của Random Forest?** ⚠ *kiến thức chung*
> Permutation importance đo trên **tập kiểm tra**, theo **đơn vị sai số dễ hiểu** (điểm MAPE). Nó cho phép xáo trộn **theo nhóm** (vĩ độ, kinh độ, khoảng cách cùng là “Vị trí”). Chỉ số có sẵn của Random Forest đo trên dữ liệu huấn luyện và có thể thiên về đặc trưng có nhiều giá trị khác nhau.

**B13.14. Làm sao biết mô hình không bị overfitting?**
> - Đánh giá trên **509 tin chưa thấy** (R² 0,973) và **4 phường giữ riêng** (424 tin).
> - `min_samples_leaf = 2` hạn chế học thuộc.
> - Trước khi huấn luyện, lọc ngoại lai: chỉ giữ tin có giá/m² trong 0,55–1,7 lần trung vị cùng vùng và loại hình.
>
> Nói thêm: kết quả kém ở phường mới cho thấy giới hạn **tổng quát hóa theo khu vực**, và nhóm đã báo cáo trung thực. (Mục 4.4.5, 4.5.4)

**B13.15. Vì sao 200 cây? Vì sao chợ Bến Thành?** ⚠
> Báo cáo không giải thích cách chọn. *Gợi ý:* thêm cây làm dự đoán ổn định hơn nhưng sau một mức thì lợi ích rất nhỏ, còn thời gian tính tăng. Chợ Bến Thành (Quận 1 cũ) thường được dùng làm mốc trung tâm TP.HCM. Đừng bịa “đã thử nhiều giá trị” nếu nhóm chưa thử.

**B13.16. Mô hình được đưa vào hệ thống và cập nhật thế nào?**
> Huấn luyện trong repo `hs-machine-learning`. Script `publish_model.py` chỉ chuyển mô hình sang AI Service khi đạt điều kiện (MAPE ≤ tra bảng, R² > 0,8). Bản triển khai huấn luyện lại trên 2.543 tin. Cổng quản trị hiển thị thời điểm huấn luyện và sai số theo nhóm dữ liệu. (Mục 4.4.5, 4.2.4)

**B13.17. Chủ nhà có bắt buộc dùng giá gợi ý không? Vị trí ngoài TP.HCM thì sao?**
> Không bắt buộc. Chủ nhà áp dụng hoặc tự nhập giá; gợi ý không phải thẩm định có giá trị pháp lý. Ngoài vùng hỗ trợ, hoặc khi thiếu mô hình hay dữ liệu, giao diện để người dùng nhập giá như bình thường. Trang chủ có thêm giá tham chiếu theo phường và loại hình được hỗ trợ. (Mục 2.11, 4.2.4)

**B13.18. MAE 1.189.320 đ nghĩa là gì?**
> Trung bình mỗi dự đoán lệch khoảng **1,19 triệu đồng/tháng** so với giá thật trên tập kiểm tra. MAE tính bằng tiền nên bị chi phối bởi nhà nguyên căn giá cao; vì vậy dùng thêm **MAPE (%)** để so sánh công bằng giữa phòng trọ và nhà nguyên căn. (Bảng 4.7)

### B14. Kết quả, hạn chế, hướng phát triển · 🎤 Minh

**B14.1. Đề tài đã đạt mục tiêu chưa?**
> Đối chiếu Bảng 5.1:
> - **Đạt:** nghiệp vụ, kiến trúc, bảo mật (chưa có audit tập trung), chất lượng (chưa đo hiệu năng).
> - **Đạt một phần:** AI và hợp đồng.

**B14.2. Vì sao AI và hợp đồng chỉ “Đạt một phần”?**
> - **AI:** đã đạt 904 ca offline và smoke với mô hình thật, mô hình giá R² 0,973 trên dữ liệu mô phỏng, nhưng **chưa đo chỉ số RAG trên dữ liệu thật**.
> - **Hợp đồng:** phiên bản, ký tuần tự, PDF đã ký, SHA-256, proof trên Sepolia đã có bằng chứng, nhưng **SmartCA mới kiểm thử với provider giả lập**. (Bảng 5.1)

**B14.3. Hạn chế lớn nhất của đề tài là gì?**
> Sáu hạn chế (Mục 5.3):
> 1. eKYC và SmartCA chưa nghiệm thu với VNPT thật.
> 2. Mô hình giá dùng dữ liệu mô phỏng, kém ở phường mới.
> 3. AI chưa chạy đủ 86 case với dữ liệu thật.
> 4. Chưa kiểm thử tải.
> 5. Blockchain trên testnet, chỉ chứng minh toàn vẹn byte.
> 6. Tiền thuê chưa đối soát ngân hàng tự động; chưa có audit tập trung.
>
> Nếu phải chọn một: **nghiệm thu với nhà cung cấp thật** (SmartCA, eKYC), vì ảnh hưởng trực tiếp giá trị pháp lý của hợp đồng.

**B14.4. Hướng phát triển là gì?**
> Theo Mục 5.4:
> - Nghiệm thu VNPT eKYC và SmartCA, đo thời gian và tỷ lệ hoàn tất từng bước ký.
> - Thu thập ≥ 1.500 tin thật thuộc ≥ 8 phường, huấn luyện lại mô hình giá.
> - Chạy đủ bộ nghiệm thu AI, đo Recall@k, độ bám nguồn, tỷ lệ từ chối vượt quyền.
> - Kiểm thử tải (k6/JMeter), giám sát log và metric tập trung, dịch vụ audit.
> - Đánh giá chi phí và pháp lý trước khi chuyển proof sang mainnet hoặc layer 2.

**B14.5. Muốn đưa vào vận hành thật thì cần thêm gì?**
> - Các mục của B14.4.
> - Chính sách quyền riêng tư và hồ sơ đánh giá tác động dữ liệu cá nhân.
> - Hạ tầng nhiều node, có sao lưu và giám sát.
> - Audit bảo mật độc lập cho backend và smart contract.
> - Đối soát ngân hàng chính thức.

**B14.6. Báo cáo ghi “Hoàn tất” cho toàn bộ Bảng 1.1, sao lại nói SmartCA chưa nghiệm thu? Có mâu thuẫn không?** ⭐ câu bẫy
> Không mâu thuẫn. “Hoàn tất” ở Bảng 1.1 nghĩa là **chức năng đã được hiện thực** trong hệ thống. **Nghiệm thu với nhà cung cấp thật** là bước đánh giá riêng, được nói rõ ở Mục 5.2 (phạm vi đánh giá) và 5.3 (hạn chế). Nhóm luôn phân biệt kết quả với provider giả lập và giao dịch thật.

### B15. Câu hỏi về slide và báo cáo · 🎤 người phụ trách slide đó

**B15.1. Slide 7, 12, 14 chiếu sơ đồ tuần tự mà không giải thích, em giải thích một sơ đồ?**
> Chọn sơ đồ mình nắm chắc nhất. Đọc theo trục thời gian từ trên xuống: tác nhân → client → Gateway → service → kho dữ liệu hay dịch vụ ngoài → phản hồi. Ví dụ Hình 3.7 (đặt lịch):
> 1. Người thuê chọn khung giờ.
> 2. Web gọi Gateway, chuyển tới Listing Service.
> 3. Listing kiểm tra tin còn hiển thị và trùng lịch, lưu lịch hẹn PENDING, ghi outbox.
> 4. Publisher phát Kafka, Notification báo cho chủ nhà.
>
> ⚠ Mỗi người ôn kỹ sơ đồ thuộc phần mình: Tuấn ôn Hình 3.3, 3.5, 3.7, 3.9; Minh ôn Hình 3.11, 3.13.

**B15.2. Bảng 2.2 ghi “Service → Service: REST”, nhưng các service Java chạy chung một ứng dụng thì gọi REST sao được?** ⚠
> Trả lời trung thực: giữa lõi Java và các service khác (Chat, AI, Notification…) dùng HTTP/REST và Kafka. **Bên trong** hs-api-service, các miền Java phối hợp qua **giao diện xử lý** của từng service (Mục 4.2.2: “phối hợp qua giao diện xử lý và trạng thái giao dịch”). Xem thêm B3.2.

**B15.3. Vì sao slide chỉ chiếu ERD miền Contract?**
> Contract là miền nhiều trạng thái nhất (phiên bản, ký, phụ lục, gia hạn, kết thúc, hóa đơn) và có nhiều ca kiểm thử nhất (1.287). Các ERD Listing, Payment, tri thức AI có trong báo cáo, Hình 3.14–3.17.

**B15.4. Slide Deployment có sơ đồ CI/CD vẽ riêng, khác Hình 3.19 trong báo cáo?**
> Hình 3.19 là **deployment diagram** (thành phần chạy ở đâu). Sơ đồ trên slide 10 minh họa **quy trình CI/CD** cho Core API: GitHub → Actions (test, build) → Docker Hub → Dokploy trên EC2. Cả hai thống nhất với Mục 4.6.

**B15.5. Ba hình đánh giá mô hình giá trên slide 19–20 nói gì?**
> - **Hình 4.12:** giá/m² giảm dần từ trung tâm → vành đai → ngoại thành ở cả ba loại hình.
> - **Hình 4.13:** điểm dự đoán bám sát đường chéo giá dự đoán = giá thật trên 509 tin kiểm tra.
> - **Hình 4.14:** nhóm Vị trí vượt trội (+46,1 điểm MAPE).

### B16. Câu hỏi về nhóm, quá trình làm, cá nhân · 🎤 cả hai

⚠ Báo cáo **không có** thông tin cho các câu dưới. Nhóm **tự điền trước** và thống nhất để hai người không nói khác nhau.

| Câu hỏi dự đoán | Gợi ý cách trả lời | Nhóm tự điền |
|---|---|---|
| Phân công công việc giữa hai bạn thế nào? | Nói theo phần thật sự làm; khớp với phần trình bày càng tốt | ………… |
| Mỗi bạn tự đánh giá đóng góp bao nhiêu %? | Trả lời đồng nhất, không đẩy qua lại | ………… |
| Thời gian thực hiện bao lâu? | Theo 4 chặng ở Mục 1.8 | ………… |
| Khó khăn lớn nhất là gì? | Ví dụ: tích hợp nhiều dịch vụ ngoài có độ trễ (SmartCA, blockchain, thanh toán) phải quản lý bằng trạng thái, polling, chống trùng; giữ nhất quán giữa nhiều service | ………… |
| Em học được gì qua đề tài? | Thiết kế ranh giới service, xử lý bất đồng bộ, bảo mật nhiều lớp, đánh giá mô hình trung thực | ………… |
| Nếu làm lại, em sẽ làm khác điều gì? | Ví dụ: đo tải và thu thập dữ liệu thật sớm hơn; nghiệm thu nhà cung cấp sớm | ………… |
| Có người dùng thật nào dùng thử chưa? | Báo cáo không ghi nhận; nói đúng thực tế | ………… |
| Chi phí vận hành mỗi tháng (EC2, OpenAI…)? | Báo cáo không có | ………… |
| Có sử dụng công cụ AI hỗ trợ lập trình hay viết báo cáo không? | Trả lời **trung thực**, theo quy định của trường | ………… |
| Kế hoạch thương mại hóa? | Phạm vi khóa luận không gồm SLA thương mại (Mục 1.3.2); nêu điều kiện ở B14.5 | ………… |
| Bao nhiêu dòng mã, bao nhiêu commit? | Đếm trước nếu muốn; không đoán | ………… |

---
## PHẦN C. Cách xử lý câu hỏi khó

### C1. Khung trả lời 4 bước

1. **Cảm ơn:** “Dạ, em cảm ơn câu hỏi của thầy/cô.”
2. **Trả lời thẳng trong một câu:** có hay không, đạt hay chưa đạt. Đừng vòng vo trước khi vào ý.
3. **Căn cứ:** một con số hoặc một mục báo cáo. Ví dụ “theo Bảng 4.7…”, “như Mục 2.13…”.
4. **Giới hạn và hướng tiếp theo** (nếu có): “Trong phạm vi khóa luận nhóm chưa…, hướng xử lý là…”.

### C2. Khi gặp câu hỏi chưa biết

- **Không bịa.** Nói: “Dạ, phần này nhóm chưa đo hoặc chưa tìm hiểu đủ sâu trong phạm vi khóa luận. Theo em hiểu thì…, nhóm xin ghi nhận để bổ sung.”
- Nếu người kia biết rõ hơn: “Dạ, em xin phép bạn [Tuấn/Minh] bổ sung phần này.”
- Hội đồng góp ý hoặc chỉ ra lỗi: **ghi nhận, không cãi**. “Dạ, em cảm ơn góp ý, nhóm sẽ chỉnh lại.”
- Câu hỏi dài, nhiều ý: nhắc lại ngắn gọn để chắc hiểu đúng, trả lời từng ý theo thứ tự.

### C3. Các “bẫy” phổ biến và câu chốt an toàn

| Bẫy | Câu chốt đúng |
|---|---|
| “Hệ thống chạy đạt 5.445 ca kiểm thử” | **5.445 ca khai báo**; lượt chạy ghi nhận là 60/60, 5/5, 486/486, 904, 29 |
| “Mô hình đoán giá đúng 97%” | R² = 0,973 là **trên dữ liệu mô phỏng**, chưa phải thị trường thật; MAPE 9,7% |
| “Mô hình tốt hơn tra bảng” | Tốt hơn ở **tin chưa thấy của phường đã biết**; **kém hơn ở phường mới** (21,6% vs 11,3%) |
| “Năm service Java là microservices triển khai độc lập” | Năm miền Java là module có ranh giới riêng, **đóng gói chung trong hs-api-service**; toàn hệ thống là phân tán (B3.2) |
| “Blockchain chứng minh hợp đồng hợp pháp hoặc chứng minh chủ nhà” | Chỉ chứng minh **tính toàn vẹn byte của tệp PDF** |
| “Hợp đồng ký trên HomeSpace đã có giá trị pháp lý” | Cơ sở pháp lý có, nhưng SmartCA **mới thử với provider giả lập** |
| “HomeSpace giữ tiền / xác nhận tiền tự động với ngân hàng” | **Không giữ tiền thuê**; xác nhận theo bên nhận hoặc tự xác nhận có điều kiện; chưa đối soát ngân hàng |
| “Thanh toán bằng ETH thật” | ETH **Sepolia thử nghiệm**, chỉ cho gói đăng tin |
| “eKYC đã chạy với VNPT thật” | Mới **provider giả lập** |
| “AI đã được đánh giá đầy đủ” | 86 case nghiệm thu, Recall@k **chưa chạy** |
| “Hệ thống chịu được N người dùng” | **Chưa đo tải** |

### C4. Những thứ nên mở sẵn trên máy khi bảo vệ

- Báo cáo (PDF hoặc Word), đánh dấu sẵn các trang: Hình 2.1, Bảng 2.12, Hình 3.15, Bảng 4.5, Bảng 4.7, Hình 4.12–4.14, Bảng 5.1, Mục 5.3.
- Slide ở chế độ Presenter View. Hội đồng hỏi slide nào thì quay lại theo số trang ở góc dưới bên phải.
- Tab **sepolia.etherscan.io** mở sẵn địa chỉ registry ở Bảng 4.6.
- Môi trường demo: web `homespace.id.vn`, admin, app mobile, ví MetaMask đã chuyển sang Sepolia (nếu demo ETH).
- Log GitHub Actions hoặc kết quả `mvn test` mới nhất (cho câu B12.2).

### C5. Việc cần làm trước buổi bảo vệ (từ các điểm ⚠ ở trên)

- [ ] Thống nhất câu trả lời B3.2 (Core API đóng gói chung) và lý do thật của việc gộp.
- [ ] Điền bảng B16 (phân công, thời gian, khó khăn, chi phí…).
- [ ] Kiểm tra cấu hình Keycloak: MFA, thời hạn token (B4.10).
- [ ] Kiểm tra thực tế sao lưu dữ liệu trên server (B5.6) và cấu hình EC2 (B6.5).
- [ ] Chạy `pytest --collect-only -q` trong hs-ai-service để giải thích 673 và 904 (B12.3).
- [ ] Ôn kỹ sơ đồ tuần tự phần mình (B15.1) và ERD Hình 3.15 (B5.5).
- [ ] Nếu demo hỏi AI về thanh toán ETH, lưu ý tài liệu tri thức `18-membership-and-plans.md` ghi “chỉ trên web”, khác mã nguồn mobile.
