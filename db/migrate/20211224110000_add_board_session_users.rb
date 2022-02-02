class AddBoardSessionUsers < ActiveRecord::Migration[6.1]
  def change
    create_table :board_session_users do |t|
      t.integer :board_session_id
      t.integer :user_id

      t.timestamps
    end
  end
end
