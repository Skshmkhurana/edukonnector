class School < ApplicationRecord
  # Associations
  has_many :school_admins, class_name: 'User', foreign_key: 'school_id', dependent: :nullify
  has_many :courses, dependent: :destroy
  has_many :batches, through: :courses
  has_many :students, -> { where(role: 'student') }, class_name: 'User', foreign_key: 'school_id'

  # Validations
  validates :name, presence: true
  validates :address, presence: true
  validates :phone, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end

