class User < ApplicationRecord
    has_secure_password
    validates :name, presence: true
    validates :student_num, presence: true, uniqueness: true
    validates :favorite_teacher, presence: true
end
