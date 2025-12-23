# Create Admin User
admin = User.create!(
  name: 'Admin User',
  email: 'admin@edukonnector.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: 'admin'
)

puts "Created Admin: #{admin.email}"

# Create Schools
school1 = School.create!(
  name: 'Greenwood High School',
  address: '123 Education Street, City, State 12345',
  phone: '+1-555-0101',
  email: 'info@greenwoodhigh.edu'
)

school2 = School.create!(
  name: 'Riverside Academy',
  address: '456 Learning Avenue, City, State 12345',
  phone: '+1-555-0102',
  email: 'contact@riversideacademy.edu'
)

puts "Created Schools: #{school1.name}, #{school2.name}"

# Create School Admins
school_admin1 = User.create!(
  name: 'School Admin 1',
  email: 'schooladmin1@edukonnector.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: 'school_admin',
  school: school1
)

school_admin2 = User.create!(
  name: 'School Admin 2',
  email: 'schooladmin2@edukonnector.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: 'school_admin',
  school: school2
)

puts "Created School Admins: #{school_admin1.email}, #{school_admin2.email}"

# Create Courses
course1 = Course.create!(
  name: 'Mathematics',
  description: 'Advanced mathematics course covering algebra, geometry, and calculus',
  school: school1
)

course2 = Course.create!(
  name: 'Science',
  description: 'Comprehensive science course covering physics, chemistry, and biology',
  school: school1
)

course3 = Course.create!(
  name: 'Computer Science',
  description: 'Introduction to programming and computer science fundamentals',
  school: school2
)

puts "Created Courses: #{course1.name}, #{course2.name}, #{course3.name}"

# Create Batches
batch1 = Batch.create!(
  name: 'Math Batch 2024',
  start_date: Date.today - 30.days,
  end_date: Date.today + 90.days,
  course: course1
)

batch2 = Batch.create!(
  name: 'Science Batch 2024',
  start_date: Date.today - 20.days,
  end_date: Date.today + 100.days,
  course: course2
)

batch3 = Batch.create!(
  name: 'CS Batch 2024',
  start_date: Date.today + 10.days,
  end_date: Date.today + 120.days,
  course: course3
)

puts "Created Batches: #{batch1.name}, #{batch2.name}, #{batch3.name}"

# Create Students
5.times do |i|
  student = User.create!(
    name: "Student #{i + 1}",
    email: "student#{i + 1}@edukonnector.com",
    password: 'password123',
    password_confirmation: 'password123',
    role: 'student',
    school: i < 3 ? school1 : school2
  )

  # Create enrollments
  if i < 2
    Enrollment.create!(
      user: student,
      batch: batch1,
      status: 'approved'
    )
  elsif i < 4
    Enrollment.create!(
      user: student,
      batch: batch2,
      status: 'approved'
    )
  else
    Enrollment.create!(
      user: student,
      batch: batch3,
      status: 'pending'
    )
  end
end

puts "Created 5 Students with enrollments"

puts "\n=== Seed Data Summary ==="
puts "Admin: #{User.where(role: 'admin').count}"
puts "School Admins: #{User.where(role: 'school_admin').count}"
puts "Students: #{User.where(role: 'student').count}"
puts "Schools: #{School.count}"
puts "Courses: #{Course.count}"
puts "Batches: #{Batch.count}"
puts "Enrollments: #{Enrollment.count}"
puts "\nDefault login credentials:"
puts "Admin: admin@edukonnector.com / password123"
puts "School Admin 1: schooladmin1@edukonnector.com / password123"
puts "Student 1: student1@edukonnector.com / password123"
