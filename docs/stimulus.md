# Stimulus trong Rails là gì?

Stimulus trong Rails là một JavaScript framework nhẹ (do Basecamp tạo ra – cùng công ty với Ruby on Rails) và được Rails tích hợp sẵn từ Rails 7 thông qua Hotwire.  
Nó được thiết kế để bổ sung tương tác JavaScript cho HTML mà không cần viết SPA phức tạp như React/Vue.

## 🚀 Stimulus là gì?

Stimulus là một framework JavaScript tối giản, **không thay đổi cách bạn viết HTML**, chỉ “kích hoạt hành vi” lên các phần tử đã có.

Nó hoạt động dựa trên 3 khái niệm chính:

- ✔ **Controllers** – file JS xử lý logic  
- ✔ **Targets** – các phần tử HTML mà controller quản lý  
- ✔ **Actions** – event binding (click, input, submit…) khai báo ngay trong HTML  

## 🔗 Stimulus trong Rails làm gì?

Trong Rails, Stimulus giúp bạn:

- Thêm tương tác (ẩn/hiện, toggle class, xử lý form…) mà không cần rời HTML  
- Giảm viết JS rời rạc  
- Không cần build tool rườm rà (Rails 7 dùng importmap hoặc esbuild)  
- Tương thích hoàn hảo với Turbo (Hotwire)  

---

# 🔹 Stimulus vs React/Vue: Khác nhau thế nào?

## ⭐ Stimulus — “HTML first”

- HTML là trung tâm → **HTML-first**  
- JavaScript chỉ đóng vai trò tăng cường (progressive enhancement)  
- Gắn hành vi trực tiếp bằng `data-controller`, `data-action`, `data-target`  
- Không có cấu trúc SPA (không routing, không global state, không virtual DOM)  
- Phù hợp với các ứng dụng backend truyền thống: Rails, Laravel, Django…

## ⭐ React/Vue — “JavaScript first”

- JS là trung tâm, toàn bộ UI được render bởi JS  
- Có đầy đủ hệ thống:
  - Routing  
  - Component tree  
  - State management  
  - Virtual DOM  
- Phù hợp với ứng dụng phức tạp: dashboard, UI thay đổi liên tục, SPA…

---

# 🧩 Ví dụ Stimulus trong Rails

## 1. Tạo controller Stimulus

```bash
bin/rails generate stimulus hello
```

Rails tạo ra `app/javascript/controllers/hello_controller.js`:

```javascript
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["name"]

  greet() {
    alert(`Hello, ${this.nameTarget.value}!`)
  }
}
```

## 2. HTML sử dụng controller đó

```html
<div data-controller="hello">
  <input data-hello-target="name" type="text">
  <button data-action="click->hello#greet">Greet</button>
</div>
```

Khi bấm nút → hiện alert.

---

# 🎯 Ưu điểm Stimulus trong Rails

- Rất dễ học (JS cực ít)  
- Không phá cấu trúc MVC của Rails  
- Không cần SPA, vẫn tăng tính tương tác  
- Gọn nhẹ, tự động load controller theo DOM  
- Hoạt động rất tốt với Turbo Streams và Turbo Frames  

---

# 🕵️ Khi nào nên chọn Stimulus?

## ✅ 1. Khi backend render HTML (SSR truyền thống)

Nếu app của bạn tạo HTML từ server (Rails/Laravel/Django…), thì Stimulus phù hợp tự nhiên vì:

- Không phải viết lại frontend thành SPA  
- Gắn JS trực tiếp vào HTML đã render  
- Không cần build tool  
- Code cực nhẹ  

📌 **Backend render HTML → chọn Stimulus**

---

## ✅ 2. Khi chỉ cần tương tác nhỏ

Ví dụ các tác vụ:

- Toggle UI (show/hide)  
- Dropdown, modal, accordion  
- Form dynamic, auto-submit  
- Loading state  
- Search/pagination nhẹ  

→ Stimulus xử lý cực nhanh, không cần dựng SPA.

---

## ✅ 3. Khi muốn cải thiện UI mà không viết lại frontend

Nếu có web legacy, HTML sẵn rồi và chỉ muốn “bơm thêm JS” → **Stimulus là lý tưởng**.

- Không cần chuyển sang React/Vue  
- Không phá cấu trúc cũ  
- Dễ thêm từng tính năng nhỏ

---

## ✅ 4. Khi muốn code sạch, dễ tách logic

Stimulus tổ chức mã theo controller:

```html
<div data-controller="cart">
  <button data-action="click->cart#add" data-target="cart.item">Add</button>
</div>
```

→ Tách biệt từng phần UI thành module nhỏ  
→ Gọn, rõ ràng, không JS inline lộn xộn

---

## ✅ 5. Khi muốn dự án nhẹ, ít phụ thuộc

Stimulus:

- Chỉ **~8 KB**  
- Không virtual DOM  
- Không global state  
- Không routing  
- Không cần webpack/vite (nhưng hỗ trợ khi cần)

---

# 🎉 Kết luận

**Stimulus trong Rails là cách hiện đại và gọn nhẹ nhất để thêm JavaScript vào ứng dụng Rails**, đặc biệt khi kết hợp Turbo.  
Nó không thay thế các framework lớn, nhưng là lựa chọn hoàn hảo cho các ứng dụng server-rendered.
