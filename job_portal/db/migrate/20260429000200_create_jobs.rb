class CreateJobs < ActiveRecord::Migration[7.1]
  def change
    create_table :jobs do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :company, null: false
      t.string :location, null: false
      t.string :salary
      t.string :job_type
      t.string :status, null: false, default: "open"
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :jobs, :status
    add_index :jobs, :job_type
    add_index :jobs, :location
  end
end