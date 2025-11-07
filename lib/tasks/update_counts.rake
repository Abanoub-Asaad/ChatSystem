namespace :counts do
  desc "Update chats_count and messages_count from database"
  task update: :environment do
    # Update chats_count for all applications
    ApplicationRecord.connection.execute(<<~SQL)
      UPDATE applications SET chats_count = (
        SELECT COUNT(*) FROM chats WHERE chats.application_id = applications.id
      )
    SQL
    
    # Update messages_count for all chats
    ApplicationRecord.connection.execute(<<~SQL)
      UPDATE chats SET messages_count = (
        SELECT COUNT(*) FROM messages WHERE messages.chat_id = chats.id
      )
    SQL
    
    puts "Updated chats_count for #{ApplicationModel.count} applications"
    puts "Updated messages_count for #{Chat.count} chats"
  end
end