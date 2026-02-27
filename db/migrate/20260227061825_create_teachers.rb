class CreateTeachers < ActiveRecord::Migration[8.1]
  def change
    create_table :teachers do |t|
      t.string :name
      t.string :teacher_number
      t.string :password_digest
      t.timestamps
    end
  end
end
