# Machine Maintenance Scheduler Microservice

A comprehensive web application for managing machine maintenance tasks in manufacturing plants, built with modern microservice architecture.

## 🚀 Features

### Core Functionality
- **Machine Management**: Add, view, and monitor machines with real-time status updates
- **Maintenance Scheduling**: Schedule routine, repair, inspection, and emergency maintenance tasks
- **Task Management**: Track upcoming, overdue, and completed maintenance tasks
- **Dashboard Analytics**: Real-time statistics and visual status indicators
- **Priority System**: Categorize tasks by priority (Low, Medium, High, Critical)
- **Technician Assignment**: Assign specific technicians to maintenance tasks

### Advanced Features
- **Automated Status Updates**: Machine status automatically updates based on maintenance schedules
- **Overdue Task Alerts**: Visual indicators and notifications for overdue maintenance
- **Maintenance History**: Complete audit trail of all maintenance activities
- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile devices
- **Real-time Data**: Live updates without page refresh

## 🏗️ Architecture

### Microservice Design
- **Backend API**: RESTful Node.js/Express microservice
- **Database**: MySQL with normalized schema
- **Frontend**: React SPA with modern UI/UX
- **Communication**: HTTP/JSON API with CORS support

### Database Schema
```sql
machines (id, name, type, location, status, last_maintenance, created_at, updated_at)
maintenance_tasks (id, machine_id, type, description, scheduled_date, completed_date, status, priority, estimated_duration, assigned_technician, created_at, updated_at)
maintenance_history (id, machine_id, task_id, action_type, description, performed_by, performed_at, cost, notes)
```

## 📋 Prerequisites

- **Node.js** (v14 or higher)
- **MySQL** (v8.0 or higher)
- **npm** (comes with Node.js)

## 🛠️ Installation & Setup

### 1. Database Setup
```sql
-- Create database (optional - will be created automatically)
CREATE DATABASE maintenance_scheduler;

-- Ensure MySQL user has proper permissions
GRANT ALL PRIVILEGES ON maintenance_scheduler.* TO 'root'@'localhost';
FLUSH PRIVILEGES;
```

### 2. Backend Setup
```bash
cd backend
npm install
# or run install.bat on Windows
```

### 3. Client Setup
```bash
cd client
npm install
# or run install.bat on Windows
```

### 4. Environment Configuration
The backend uses the following database configuration (already set in `.env`):
- **Host**: localhost
- **User**: root
- **Password**: Prashanth@2
- **Database**: maintenance_scheduler

## 🚀 Running the Application

### Start Backend (Port 3001)
```bash
cd backend
npm start
```

### Start Frontend (Port 3000)
```bash
cd client
npm start
```

The application will be available at: `http://localhost:3000`

## 📊 API Endpoints

### Machines
- `GET /api/machines` - Get all machines with status
- `GET /api/machines/:id` - Get machine details with tasks and history
- `POST /api/machines` - Create new machine

### Maintenance Tasks
- `GET /api/tasks` - Get all maintenance tasks
- `GET /api/tasks/upcoming` - Get upcoming scheduled tasks
- `GET /api/tasks/overdue` - Get overdue tasks
- `POST /api/tasks` - Create new maintenance task
- `PUT /api/tasks/:id` - Update task status

### Analytics
- `GET /api/dashboard/stats` - Get dashboard statistics
- `GET /api/history` - Get maintenance history

## 🎯 Usage Guide

### Adding Machines
1. Navigate to "Add Machine" tab
2. Fill in machine details (name, type, location)
3. Submit to add machine to the system

### Scheduling Maintenance
1. Go to "Schedule Task" tab
2. Select machine from dropdown
3. Choose task type (routine, repair, inspection, emergency)
4. Set priority level and estimated duration
5. Assign technician (optional)
6. Add detailed description
7. Set scheduled date

### Managing Tasks
- **Dashboard**: View all machines and their current status
- **Upcoming Tasks**: See all scheduled maintenance tasks
- **Overdue Tasks**: Critical view of overdue maintenance
- **Task Actions**: Mark tasks as "In Progress" or "Completed"

### Status Indicators
- 🟢 **Operational**: Machine running normally
- 🟡 **Maintenance Due**: Scheduled maintenance pending
- 🔴 **Maintenance Overdue**: Critical - maintenance past due
- ⚫ **Down**: Machine not operational

## 🔧 Technical Details

### Backend Technologies
- **Express.js**: Web framework
- **MySQL2**: Database driver with Promise support
- **UUID**: Unique identifier generation
- **CORS**: Cross-origin resource sharing
- **dotenv**: Environment variable management

### Frontend Technologies
- **React 18**: Modern React with hooks
- **Axios**: HTTP client for API calls
- **CSS3**: Modern styling with gradients and animations
- **Responsive Design**: Mobile-first approach

### Key Features Implementation
- **Real-time Status Updates**: Automatic machine status calculation based on task schedules
- **Priority System**: Color-coded priority badges and urgent animations
- **Responsive UI**: Grid layouts that adapt to screen size
- **Loading States**: User feedback during API operations
- **Error Handling**: Graceful error handling with user notifications

## 🔒 Security Considerations

- Input validation on both client and server
- SQL injection prevention using parameterized queries
- CORS configuration for secure cross-origin requests
- Environment variable protection for sensitive data

## 📈 Scalability Features

- **Microservice Architecture**: Easy to scale individual components
- **Database Indexing**: Optimized queries for large datasets
- **Modular Code Structure**: Easy to extend and maintain
- **API-First Design**: Can support multiple frontends

## 🚀 Future Enhancements

- **Authentication & Authorization**: User management system
- **Email Notifications**: Automated alerts for overdue tasks
- **Mobile App**: Native mobile application
- **IoT Integration**: Direct machine sensor integration
- **Predictive Maintenance**: AI-powered maintenance scheduling
- **Reporting**: Advanced analytics and reporting features
- **Multi-tenant Support**: Support for multiple facilities

## 🐛 Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Ensure MySQL is running
   - Verify credentials in `.env` file
   - Check if database exists

2. **Port Already in Use**
   - Backend: Change PORT in `.env` file
   - Frontend: React will prompt to use different port

3. **CORS Errors**
   - Ensure backend is running on port 3001
   - Check proxy setting in client `package.json`

## 📝 Sample Data

The application automatically creates sample data on first run:
- 4 sample machines (CNC, Conveyor, Press, Lathe)
- Multiple maintenance tasks with different priorities
- Various task types and schedules

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Support

For support and questions:
- Create an issue in the repository
- Check the troubleshooting section
- Review the API documentation

---

**Built with ❤️ for efficient manufacturing maintenance management**