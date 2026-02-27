class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :student_num
      t.string :favorite_teacher
      t.string :password_digest

      t.timestamps
    end
    add_index :users, :student_num, unique: true
  end
end
