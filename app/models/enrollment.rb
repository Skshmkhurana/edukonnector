class Enrollment < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :batch

  # Validations
  validates :user_id, presence: true, uniqueness: { scope: :batch_id }
  validates :batch_id, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending approved rejected] }

  # Scopes
  scope :pending, -> { where(status: 'pending') }
  scope :approved, -> { where(status: 'approved') }
  scope :rejected, -> { where(status: 'rejected') }

  # Enums
  enum status: {
    pending: 'pending',
    approved: 'approved',
    rejected: 'rejected'
  }
end

