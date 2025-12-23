# EduKonnector

A comprehensive educational management platform that allows for the creation and management of schools, courses, batches, and students by various user types including Admin, School Admin, and Student.

## Features

### User Types and Capabilities

#### Admin
- Full system control
- Create and manage schools
- Create and manage School Admins
- View and manage all users

#### School Admin
- Update school information
- Create and manage courses for their school
- Create and manage batches
- Add students to batches
- Approve or deny enrollment requests from students

#### Student
- Request enrollment in batches
- View classmates in the same batch
- View progress of classmates
- Manage their own profile

## Technology Stack

- **Ruby**: 3.0+
- **Rails**: 7.2.3
- **PostgreSQL**: Database
- **Devise**: Authentication
- **Devise-JWT**: JWT token authentication for API
- **CanCanCan**: Authorization and role-based access control
- **Active Model Serializers**: JSON serialization

## Prerequisites

- Ruby 3.0 or higher
- PostgreSQL 9.3 or higher
- Bundler gem
- Node.js and Yarn (for asset pipeline)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd edukonnector
   ```

2. **Install dependencies**
   ```bash
   bundle install
   ```

3. **Set up the database**
   ```bash
   # Create database
   rails db:create

   # Run migrations
   rails db:migrate

   # Seed the database with sample data
   rails db:seed
   ```

4. **Configure JWT Secret Key**
   
   For production, set the JWT secret key in your environment:
   ```bash
   export DEVISE_JWT_SECRET_KEY=your-secret-key-here
   ```
   
   Or add it to `config/credentials.yml.enc`:
   ```bash
   rails credentials:edit
   ```
   Add:
   ```yaml
   devise_jwt_secret_key: your-secret-key-here
   ```

5. **Start the server**
   ```bash
   rails server
   ```

   The application will be available at `http://localhost:3000`

## Default Credentials

After running `rails db:seed`, you can use these default credentials:

- **Admin**: 
  - Email: `admin@edukonnector.com`
  - Password: `password123`

- **School Admin 1**: 
  - Email: `schooladmin1@edukonnector.com`
  - Password: `password123`

- **Student 1**: 
  - Email: `student1@edukonnector.com`
  - Password: `password123`

## API Usage

The application provides JSON API endpoints. All controllers respond to both HTML and JSON formats.

### Authentication

#### Sign In
```bash
POST /users/sign_in
Content-Type: application/json

{
  "user": {
    "email": "user@example.com",
    "password": "password123"
  }
}
```

Response includes JWT token in the `Authorization` header.

#### Sign Up
```bash
POST /users/sign_up
Content-Type: application/json

{
  "user": {
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "password_confirmation": "password123",
    "role": "student"
  }
}
```

#### Sign Out
```bash
DELETE /users/sign_out
Authorization: Bearer <jwt_token>
```

### API Endpoints

#### Schools
- `GET /schools` - List all schools
- `GET /schools/:id` - Show school details
- `POST /schools` - Create school (Admin only)
- `PATCH /schools/:id` - Update school
- `DELETE /schools/:id` - Delete school (Admin only)

#### Courses
- `GET /courses` - List courses
- `GET /courses/:id` - Show course details
- `POST /courses` - Create course (School Admin only)
- `PATCH /courses/:id` - Update course
- `DELETE /courses/:id` - Delete course

#### Batches
- `GET /batches` - List batches
- `GET /batches/:id` - Show batch details
- `POST /batches` - Create batch (School Admin only)
- `PATCH /batches/:id` - Update batch
- `DELETE /batches/:id` - Delete batch
- `POST /batches/:id/add_student` - Add student to batch (School Admin only)
- `GET /batches/:id/classmates` - View classmates (Students in same batch)

#### Enrollments
- `GET /enrollments` - List enrollments
- `GET /enrollments/:id` - Show enrollment details
- `POST /enrollments` - Create enrollment request (Student only)
- `PATCH /enrollments/:id/approve` - Approve enrollment (School Admin only)
- `PATCH /enrollments/:id/reject` - Reject enrollment (School Admin only)
- `DELETE /enrollments/:id` - Delete enrollment

#### Users
- `GET /users` - List users
- `GET /users/:id` - Show user details
- `GET /users/:id/progress` - View user progress
- `PATCH /users/:id` - Update user
- `DELETE /users/:id` - Delete user (Admin only)

### Example API Request

```bash
# Get all schools
curl -H "Authorization: Bearer <jwt_token>" \
     -H "Content-Type: application/json" \
     http://localhost:3000/schools.json

# Create a course (as School Admin)
curl -X POST \
     -H "Authorization: Bearer <jwt_token>" \
     -H "Content-Type: application/json" \
     -d '{
       "course": {
         "name": "Mathematics",
         "description": "Advanced math course"
       }
     }' \
     http://localhost:3000/courses.json
```

## Testing

Run the test suite:

```bash
# Run all tests
rails test

# Run specific test file
rails test test/models/user_test.rb

# Run with verbose output
rails test --verbose
```

### Test Coverage

The test suite includes:
- Model validations and associations
- Controller actions and authorization
- Integration tests for user flows
- Authorization tests for different user roles

## Project Structure

```
edukonnector/
├── app/
│   ├── controllers/
│   │   ├── concerns/
│   │   │   └── api_response.rb      # JSON response helpers
│   │   ├── schools_controller.rb
│   │   ├── courses_controller.rb
│   │   ├── batches_controller.rb
│   │   ├── enrollments_controller.rb
│   │   └── users_controller.rb
│   ├── models/
│   │   ├── concerns/
│   │   │   └── roleable.rb          # Role management concern
│   │   ├── user.rb
│   │   ├── school.rb
│   │   ├── course.rb
│   │   ├── batch.rb
│   │   ├── enrollment.rb
│   │   └── ability.rb               # CanCanCan abilities
│   └── views/                       # Frontend views
├── config/
│   ├── initializers/
│   │   ├── devise.rb
│   │   └── devise_jwt.rb
│   └── routes.rb
├── db/
│   ├── migrate/                     # Database migrations
│   └── seeds.rb                     # Seed data
└── test/                            # Test suite
```

## Key Design Decisions

### DRY Principles
- Used concerns for shared functionality (`Roleable`, `ApiResponse`)
- Reusable form partials
- Centralized authorization logic in `Ability` class

### Security
- JWT-based authentication for API access
- Role-based authorization using CanCanCan
- Password encryption via Devise
- CSRF protection for web requests

### API-First Design
- All controllers respond to both HTML and JSON
- Consistent JSON response format via `ApiResponse` concern
- JWT tokens for stateless authentication

## Database Schema

### Users
- id, email, encrypted_password, name, role, school_id, timestamps

### Schools
- id, name, address, phone, email, timestamps

### Courses
- id, name, description, school_id, timestamps

### Batches
- id, name, start_date, end_date, course_id, timestamps

### Enrollments
- id, user_id, batch_id, status (pending/approved/rejected), timestamps

### JWT Denylists
- id, jti, exp (for token revocation)

## Common Tasks

### Create a new School Admin

1. Sign in as Admin
2. Create or select a school
3. Go to Users → New User
4. Fill in details with role "School Admin"
5. Assign to the school

### Create a Course

1. Sign in as School Admin
2. Go to Courses → New Course
3. Fill in course details
4. Save

### Create a Batch

1. Sign in as School Admin
2. Go to Batches → New Batch
3. Select a course
4. Fill in batch details (name, start date, end date)
5. Save

### Student Enrollment Flow

1. Student signs in
2. Student browses batches
3. Student requests enrollment in a batch
4. School Admin reviews enrollment requests
5. School Admin approves or rejects the request

## Troubleshooting

### Database Connection Issues
- Ensure PostgreSQL is running
- Check `config/database.yml` for correct credentials
- Run `rails db:create` if database doesn't exist

### JWT Token Issues
- Ensure `DEVISE_JWT_SECRET_KEY` is set
- Check token expiration time in `config/initializers/devise_jwt.rb`
- Verify token is included in request headers

### Authorization Errors
- Check user role matches required permissions
- Verify `Ability` class has correct rules
- Ensure user is signed in

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new features
5. Ensure all tests pass
6. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For issues and questions, please open an issue on the repository.
