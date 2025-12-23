class Ability
  include CanCan::Ability

  def initialize(user)
    return unless user

    case user.role
    when 'admin'
      admin_abilities(user)
    when 'school_admin'
      school_admin_abilities(user)
    when 'student'
      student_abilities(user)
    end
  end

  private

  def admin_abilities(user)
    # Admins can manage everything
    can :manage, :all
  end

  def school_admin_abilities(user)
    # School Admins can update their own school
    can :update, School, id: user.school_id

    # School Admins can manage courses for their school
    can :manage, Course, school_id: user.school_id

    # School Admins can manage batches for courses in their school
    can :manage, Batch, course: { school_id: user.school_id }

    # School Admins can manage enrollments for batches in their school
    can :manage, Enrollment, batch: { course: { school_id: user.school_id } }

    # School Admins can read students in their school
    can :read, User, school_id: user.school_id, role: 'student'

    # School Admins can add students to batches
    can :add_student, Batch, course: { school_id: user.school_id }

    # School Admins can approve/reject enrollment requests
    can :approve, Enrollment, batch: { course: { school_id: user.school_id } }
    can :reject, Enrollment, batch: { course: { school_id: user.school_id } }

    # School Admins can read their own profile
    can :read, User, id: user.id
    can :update, User, id: user.id
  end

  def student_abilities(user)
    # Students can read their own profile
    can :read, User, id: user.id
    can :update, User, id: user.id

    # Students can read schools
    can :read, School

    # Students can read courses
    can :read, Course

    # Students can read batches
    can :read, Batch

    # Students can create enrollment requests
    can :create, Enrollment, user_id: user.id

    # Students can read their own enrollments
    can :read, Enrollment, user_id: user.id

    # Students can see classmates (students in same batches)
    can :read_classmates, Batch do |batch|
      user.enrollments.approved.exists?(batch_id: batch.id)
    end

    # Students can see progress of classmates in their batches
    can :read_progress, User do |classmate|
      user.enrollments.approved.joins(:batch)
          .exists?(batches: { id: classmate.enrollments.approved.select(:batch_id) })
    end
  end
end

