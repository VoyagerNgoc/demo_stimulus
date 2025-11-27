## Demo Stimulus trong dự án
---

## 1. Cấu hình Stimulus

### 1.1. Entry point JavaScript

Trong `app/javascript/application.js`, Rails import Turbo, Stimulus controllers:

```1:4:app/javascript/application.js
import "@hotwired/turbo-rails"
import "controllers"
```

- `import "controllers"` sẽ load file `app/javascript/controllers/index.js` do Rails tạo sẵn.

### 1.2. Tự động load tất cả Stimulus controller

```1:4:app/javascript/controllers/index.js
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)
```

- `eagerLoadControllersFrom("controllers", application)` sẽ:
  - Quét thư mục `app/javascript/controllers`.
  - Tự động import mọi file `*_controller.js`.
  - Đăng ký chúng với `application` (instance Stimulus).

Kết quả: chỉ cần đặt file đúng tên, ví dụ `user_search_controller.js`, `user_row_controller.js`, là Stimulus tự nhận.

---

## 2. Cách triển khai Stimulus trong trang Users

### 2.1. HTML trang `users#index`

```11:52:app/views/users/index.html.erb
<div
  data-controller="user-search"
  data-user-search-target="container"
  class="user-search-box"
>
  <div class="filters">
    <div>
      <label for="name_query">Tìm theo tên</label>
      <input
        id="name_query"
        type="text"
        placeholder="Nhập tên..."
        data-user-search-target="nameQuery"
        data-action="input->user-search#filter"
      >
    </div>

    <div>
      <label for="year_query">Tìm theo năm sinh</label>
      <input
        id="year_query"
        type="number"
        min="1900"
        max="2100"
        placeholder="VD: 1990"
        data-user-search-target="yearQuery"
        data-action="input->user-search#filter"
      >
    </div>
  </div>

  <table class="users-table">
    <thead>
      <tr>
        <th>Tên</th>
        <th>Ngày sinh</th>
        <th>Địa chỉ</th>
        <th>Số điện thoại</th>
        <th></th>
      </tr>
    </thead>
    <tbody data-user-search-target="rows">
      <% @users.each do |user| %>
        <tr
          data-user-search-target="row"
          data-controller="user-row"
          data-user-row-name-value="<%= user.name %>"
          data-user-row-year-value="<%= user.birth_date&.year %>"
        >
          <td><%= user.name %></td>
          <td><%= user.birth_date&.strftime("%d/%m/%Y") %></td>
          <td><%= user.address %></td>
          <td><%= user.phone %></td>
          <td>
            <%= link_to "Sửa", edit_user_path(user) %> |
            <%= button_to "Xóa", user_path(user), method: :delete, data: { turbo_confirm: "Bạn có chắc muốn xóa?" } %>
          </td>
        </tr>
      <% end %>
    </tbody>
  </table>
</div>
```

**Ý nghĩa các attribute Stimulus:**

- `data-controller="user-search"`: gắn controller cha `user-search` vào `<div>` bao ngoài.
- `data-user-search-target="nameQuery"` / `yearQuery` / `row`:
  - Tạo các **targets** để trong JS có thể dùng `this.nameQueryTarget`, `this.yearQueryTarget`, `this.rowTargets`.
- `data-action="input->user-search#filter"`:
  - Khi event `input` xảy ra trên input, gọi method `filter` của controller `user-search`.
- Mỗi `<tr>`:
  - `data-user-search-target="row"` → để controller cha biết những dòng nào cần filter.
  - `data-controller="user-row"` + `data-user-row-*-value` → gắn controller con `user-row` và truyền `values`.

---

## 3. Controller con: `user-row` (values)

```1:9:app/javascript/controllers/user_row_controller.js
import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="user-row"
export default class extends Controller {
  static values = {
    name: String,
    year: Number
  }
}
```

**Cách hoạt động:**

- Với mỗi `<tr data-controller="user-row" ...>`, Stimulus tạo một instance `user-row`.
- Nhờ `static values`, các thuộc tính:

  - `data-user-row-name-value="Nguyễn Văn A"`
  - `data-user-row-year-value="1990"`

  sẽ được parse thành:

  - `controller.nameValue // "Nguyễn Văn A"`
  - `controller.yearValue // 1990 (Number)`

`values` giúp:

- Đóng gói dữ liệu/chữ số liên quan đến từng dòng vào controller con.
- Tái sử dụng logic dễ hơn (nếu sau này mỗi dòng có hành vi riêng).

---

## 4. Controller cha: `user-search` (targets + Element Controller API)

```1:36:app/javascript/controllers/user_search_controller.js
import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="user-search"
export default class extends Controller {
  static targets = ["nameQuery", "yearQuery", "row"]

  connect() {
    this.filter()
  }

  filter() {
    const nameQuery = (this.nameQueryTarget.value || "").toLowerCase().trim()
    const yearQuery = (this.yearQueryTarget.value || "").trim()

    this.rowTargets.forEach((row) => {
      const child = this.application.getControllerForElementAndIdentifier(
        row,
        "user-row"
      )

      if (!child) return

      const name = (child.nameValue || "").toLowerCase()
      const year = (child.yearValue ?? "").toString()

      const matchesName =
        nameQuery === "" || name.includes(nameQuery)
      const matchesYear =
        yearQuery === "" || year === yearQuery

      row.classList.toggle("hidden", !(matchesName && matchesYear))
    })
  }
}
```

**Các điểm quan trọng:**

- `static targets = ["nameQuery", "yearQuery", "row"]`:
  - `this.nameQueryTarget` → input tên.
  - `this.yearQueryTarget` → input năm sinh.
  - `this.rowTargets` → mảng các `<tr>`.

- `connect()`:
  - Được gọi khi controller gắn vào DOM → gọi `this.filter()` để áp dụng filter ban đầu.

- `this.application.getControllerForElementAndIdentifier(row, "user-row")`:
  - Lấy controller con `user-row` tương ứng với mỗi `<tr>`.
  - Từ đó đọc `child.nameValue` và `child.yearValue` (đã được khai báo trong `user_row_controller`).

- So sánh với input:
  - Nếu tên chứa chuỗi search và năm trùng với năm nhập (hoặc để trống) → hiển thị.
  - Ngược lại, thêm class `.hidden` để ẩn dòng:

```28:32:app/javascript/controllers/user_search_controller.js
      const matchesName =
        nameQuery === "" || name.includes(nameQuery)
      const matchesYear =
        yearQuery === "" || year === yearQuery

      row.classList.toggle("hidden", !(matchesName && matchesYear))
```

**Ý nghĩa:**

- Controller cha không cần biết chi tiết data nằm trong `dataset`, mà chỉ nói chuyện với controller con qua `values`.
- Đây là ví dụ rõ ràng về:
  - **Nested controllers** (`user-search` chứa nhiều `user-row`).
  - **Stimulus values** để model hóa dữ liệu.
  - **Element Controller API** (`getControllerForElementAndIdentifier`) để tương tác giữa controllers.

---

## 5. Tóm tắt flow hoạt động Stimulus trong phần Users

1. Rails render HTML:
   - `<div data-controller="user-search">` bao ngoài.
   - `<tr data-controller="user-row" ...>` cho mỗi user.
2. Stimulus bootstrap:
   - `eagerLoadControllersFrom` đăng ký `user-search` và `user-row`.
   - Gặp `data-controller="user-search"` / `"user-row"` → tạo instance tương ứng.
3. Người dùng gõ vào ô search:
   - Event `input` kích hoạt `user-search#filter`.
4. `user-search#filter`:
   - Đọc `this.nameQueryTarget` và `this.yearQueryTarget`.
   - Duyệt `this.rowTargets`.
   - Với mỗi row, lấy controller con `user-row` và đọc `nameValue`, `yearValue`.
   - So sánh và toggle class `hidden` để ẩn/hiện dòng.


