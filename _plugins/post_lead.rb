# frozen_string_literal: true

# 文章若只寫了 lead、沒寫 description，搜尋結果與 RSS 摘要就用這句話。
Jekyll::Hooks.register :posts, :post_init do |post|
  lead = post.data["lead"].to_s.strip
  next if lead.empty?

  description = post.data["description"].to_s.strip
  post.data["description"] = lead if description.empty?
end
