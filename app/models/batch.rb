class Batch < ApplicationRecord
  # Associations
  belongs_to :course
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments, source: :user

  # Validations
  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :course_id, presence: true
  validate :end_date_after_start_date

  # Scopes
  scope :active, -> { where('start_date <= ? AND end_date >= ?', Date.current, Date.current) }
  scope :upcoming, -> { where('start_date > ?', Date.current) }
  scope :completed, -> { where('end_date < ?', Date.current) }

  def active?
    start_date <= Date.current && end_date >= Date.current
  end

  private

  def end_date_after_start_date
    return unless start_date && end_date

    errors.add(:end_date, 'must be after start date') if end_date < start_date
  end
end

