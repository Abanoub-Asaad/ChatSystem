namespace :db do
  desc "Setup database from SQL scripts"
  task setup: :environment do
    sql_file = Rails.root.join('db', 'scripts.sql')
    if File.exist?(sql_file)
      sql_content = File.read(sql_file)
      # Split by semicolon and execute each statement
      sql_content.split(';').each do |statement|
        statement = statement.strip
        next if statement.empty?
        begin
          ActiveRecord::Base.connection.execute(statement)
        rescue ActiveRecord::StatementInvalid => e
          # Skip if table/index already exists
          puts "Skipped: #{e.message}" if e.message.include?("already exists")
        end
      end
      puts "Database setup completed"
    else
      puts "scripts.sql not found"
    end
  end
end