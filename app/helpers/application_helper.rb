module ApplicationHelper
  def error_message_for(model, field)
    if model && model.errors.include?(field)
      # エラーメッセージを赤文字で返す
      content_tag(:p, model.errors.full_messages_for(field).first, class: "text-danger small mt-1 mb-0")
    end
  end
end