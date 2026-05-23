class CreateApplications < ActiveRecord::Migration[7.1]
  def change
    create_table :applications do |t|
      t.text :cover_letter, null: false
      t.string :status, null: false, default: "pending"
      t.references :user, null: false, foreign_key: true
      t.references :job, null: false, foreign_key: true

      t.timestamps
    end

    add_index :applications, %i[user_id job_id], unique: true
    add_index :applications, :status
  end
end