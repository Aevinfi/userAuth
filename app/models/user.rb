class User < ApplicationRecord
  has_secure_password

  has_many :todos, dependent: :destroy
  has_one :personal_detail, dependent: :destroy
  validates :email,
            presence: true,
            uniqueness: { case_sensitive: false }

  validates :password,
            format: {
              with: /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).+\z/,
              message: "must include uppercase, lowercase, number, and special character"
            },
            allow_nil: true
end
