class CreateMessageJob
  include Sidekiq::Job

  def perform(chat_id, message_number, body)
    Message.create!(
      chat_id: chat_id,
      number: message_number,
      body: body
    )
  end
end