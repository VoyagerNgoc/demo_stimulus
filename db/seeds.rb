User.destroy_all
Employee.destroy_all

users_data = [
  { name: "Nguyễn Văn A", birth_date: Date.new(1990, 1, 15), address: "Hà Nội", phone: "0901 111 111" },
  { name: "Trần Thị B",  birth_date: Date.new(1992, 5, 20), address: "TP. Hồ Chí Minh", phone: "0902 222 222" },
  { name: "Lê Văn C",    birth_date: Date.new(1988, 9, 3),  address: "Đà Nẵng", phone: "0903 333 333" },
  { name: "Phạm Thị D",  birth_date: Date.new(2000, 12, 1), address: "Hải Phòng", phone: "0904 444 444" },
  { name: "Hoàng Văn E", birth_date: Date.new(1995, 7, 10), address: "Cần Thơ", phone: "0905 555 555" },
  { name: "Nguyễn Văn A1", birth_date: Date.new(1980, 3, 15), address: "Hà Giang", phone: "0901 122 451" },
  { name: "Trần Thị B2",  birth_date: Date.new(1991, 5, 22), address: "TP. Hồ Chí Minh", phone: "0932 232 232" },
  { name: "Lê Văn C3",    birth_date: Date.new(1998, 4, 3),  address: "Thanh Hóa", phone: "0923 333 321" },
  { name: "Phạm Thị D4",  birth_date: Date.new(2003, 10, 1), address: "Hải Dương", phone: "0914 344 492" },
  { name: "Hoàng Văn E5", birth_date: Date.new(1998, 10, 10), address: "Long An", phone: "0906 535 554" }
]

users_data.each do |attrs|
  User.find_or_create_by!(name: attrs[:name], birth_date: attrs[:birth_date]) do |user|
    user.address = attrs[:address]
    user.phone   = attrs[:phone]
  end
end

users_data.each do |attrs|
  Employee.find_or_create_by!(name: attrs[:name], birth_date: attrs[:birth_date]) do |employee|
    employee.address = attrs[:address]
    employee.phone   = attrs[:phone]
  end
end
