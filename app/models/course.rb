class Course < ApplicationRecord
  # Associations
  belongs_to :school
  has_many :batches, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :description, presence: true
  validates :school_id, presence: true
end

