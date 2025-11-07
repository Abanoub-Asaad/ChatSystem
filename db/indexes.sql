-- Index for applications table
-- CREATE INDEX idx_applications_on_token ON applications(token); 

-- Indexes for chats table  
CREATE INDEX idx_chats_on_application_id ON chats(application_id);
-- CREATE INDEX idx_chats_on_application_id_and_chat_number ON chats(application_id, number);


-- Indexes for messages table
CREATE INDEX idx_messages_on_chat_id ON messages(chat_id);
-- CREATE INDEX idx_messages_on_chat_id_and_number ON messages(chat_id, number); 