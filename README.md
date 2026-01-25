# RoleMate

RoleMate is a Flutter mobile application that demonstrates a complete authentication and role-based access control system using a Laravel backend.

The project focuses on backend integration, clean architecture, and secure authorization handling.

---

## Features

- User Registration and Login  
- Email Verification using Code  
- Forgot and Reset Password Flow  
- Role-Based Access Control (User / Manager / Admin)  
- Token-Based Authentication  
- Admin and Manager APIs  

---

## Tech Stack

### Frontend
- Flutter  
- Cubit (Bloc)  
- Dio  

### Backend
- Laravel REST API  
- Sanctum Authentication  
- Role Middleware  

---

## Backend Project

This Flutter application depends on a Laravel backend that runs on a **local development server**.

Backend files are available here:

**Backend Link (Google Drive):**  
https://drive.google.com/file/d/1aOkwGSXFERlWvRO-8DweiCie_XFhrYU7/view?usp=sharing  

---

## Backend Setup (Summary)

To run the backend locally:

- Download and extract the backend project  
- Install dependencies  
- Create and configure the `.env` file  
- Create the database  
- Run migrations  
- Start the local server  

API base URL: http://127.0.0.1:8000/api


---

## Flutter Setup

- Clone this repository  
- Install dependencies  
- Set the API base URL to the local server  
- Run the application  

---

## Roles

- User  
- Manager  
- Admin  

Access to APIs is controlled using role-based middleware.

---

## Main API Endpoints

### Authentication
- POST `/api/v1/register`  
- POST `/api/v1/login`  
- POST `/api/v1/verify`  
- POST `/api/v1/forgot-password`  
- POST `/api/v1/reset-password`  

### Protected
- GET `/api/v1/profile`  

### Admin / Manager
- GET `/api/v1/users`  
- DELETE `/api/v1/users/{id}`  
- POST `/api/v1/users/{id}/ban`  
- GET `/api/v1/stats`  

### Manager Only
- GET `/api/v1/reports`  

---

## App Flow

1. Register a new account  
2. Verify the account using a verification code  
3. Login and receive an access token  
4. Use the token for protected requests  
5. Access features based on user role  

---

## Notes

- Backend runs only on a local development server  
- Email sending is mocked for testing purposes  
- Reset codes are logged in backend logs  
- Social login is not fully implemented  

---

## Author

**Eslam Shaban**  
Flutter Developer  

GitHub: https://github.com/Islam-Shaaban-Ibrahim  


