class Teacher < ApplicationRecord
    has_secure_password
    validates :name, presence: true
    validates :teacher_number, presence: true, uniqueness: true
end
