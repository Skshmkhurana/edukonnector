module Roleable
  extend ActiveSupport::Concern

  ROLES = %w[admin school_admin student].freeze

  included do
    enum role: {
      admin: 'admin',
      school_admin: 'school_admin',
      student: 'student'
    }

    validates :role, presence: true, inclusion: { in: ROLES }
  end

  def admin?
    role == 'admin'
  end

  def school_admin?
    role == 'school_admin'
  end

  def student?
    role == 'student'
  end
end

