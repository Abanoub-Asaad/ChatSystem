# For manual triggering & Testing
# USE COMMAND: rails counts:update
namespace :counts do
  desc "Update chats_count and messages_count from database"
  task update: :environment do
    UpdateCountsJob.perform_async
    puts "Count update job queued"
  end
end