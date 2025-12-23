class User < ApplicationRecord
  include Roleable

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: JwtDenylist

  # Associations
  belongs_to :school, optional: true
  has_many :enrollments, dependent: :destroy
  has_many :batches, through: :enrollments
  has_many :courses, through: :batches

  # Validations
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  # Scopes
  scope :school_admins, -> { where(role: 'school_admin') }
  scope :students, -> { where(role: 'student') }
  scope :admins, -> { where(role: 'admin') }
end

