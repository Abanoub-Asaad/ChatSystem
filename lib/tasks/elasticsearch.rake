# For manual indexing to the elastic search
# USE COMMAND: rails elasticsearch:index_messages
namespace :elasticsearch do
  desc "Index all existing messages"
  task index_messages: :environment do
    Message.find_each do |message|
      message.send(:index_to_elasticsearch)
    end
    puts "Indexed #{Message.count} messages"
  end
end