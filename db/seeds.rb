# db/seeds.rb

# 1. 新增關係類型
relationship_types = {
  '戶主本人' => nil, # 戶主通常不需要定義對自己的關係
  '配偶' => 'Spouse',
  '子女' => 'Child',
  '父母' => 'Parent',
  '其他' => 'Other'
}

relationship_objects = {}
relationship_types.each do |name_zh, name_en|
  type = RelationshipType.find_or_create_by!(name: name_zh)
  relationship_objects[name_zh] = type
end

puts "成功新增 #{RelationshipType.count} 個關係類型。"

# 2. 新增信徒 (需要引用關係類型物件)
# ... (使用您原有的戶主創建邏輯) ...

wang_da_ming = Believer.create!(
  name: "王大明",
  is_household_head: true,
  temple_id: 1,
  gender: '男',
  # 戶主本人，relationship_type_id 設為 nil
  relationship_type: nil
)

Believer.create!(
  name: "王小華",
  is_household_head: false,
  head: wang_da_ming,
  temple_id: 1,
  gender: '女',
  # 使用關聯物件
  relationship_type: relationship_objects['子女']
)

# ... (其他信徒) ...
