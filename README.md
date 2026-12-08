# FEDF Module 4 – Part 8: Database Integration

This project follows the Part 8 PDF example. The Express REST API stores student data in MySQL using `mysql2/promise`.

## 1. Create the database

Make sure MySQL Server is installed and running. Open MySQL Workbench or the MySQL command line and execute the contents of `database.sql`.

This creates:
- Database: `studentdb`
- Table: `students`
- Initial rows: `(101, 'ABC', 'CSE')` and `(102, 'DEF', 'ECE')`

## 2. Configure database credentials

In PowerShell, from this folder, copy the example environment file:

```powershell
Copy-Item .env.example .env
```

Open `.env` and replace `replace_with_your_mysql_password` with your actual MySQL password. Do not share or upload this file.

## 3. Install packages and run

```powershell
npm install
node app.js
```

Expected terminal message: `Server running on port 3000`

## 4. Test endpoints

Use Postman. For POST and PUT choose Body → raw → JSON.

### GET all students
`GET http://localhost:3000/students`

### GET one student
`GET http://localhost:3000/students/101`

### POST a student
`POST http://localhost:3000/students`

```json
{
  "id": 103,
  "name": "GHI",
  "branch": "CSE"
}
```

### PUT a student
`PUT http://localhost:3000/students/101`

```json
{
  "name": "XYZ",
  "branch": "CSE"
}
```

### DELETE a student
`DELETE http://localhost:3000/students/102`

## Important

- Stop the Part 7 server before starting Part 8 because both use port 3000.
- Part 7 uses a JavaScript array and its changes are temporary.
- Part 8 uses MySQL and its data remains stored in the database.
- Keep `.env` private. The `.env.example` file is only a template.
