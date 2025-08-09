
import mysql.connector

conn = mysql.connector.connect(
    host="localhost",
    user="your_mysql_user",
    password="your_mysql_password",
    database="course_platform"
)

cursor = conn.cursor()

# 1. Average Rating per Course
cursor.execute("""
    SELECT c.title, ROUND(AVG(f.rating), 2) AS average_rating
    FROM Feedback f
    JOIN Courses c ON f.course_id = c.course_id
    GROUP BY c.title
    ORDER BY average_rating DESC;
""")
print("\nAverage Rating per Course:")
for row in cursor.fetchall():
    print(row)

# 2. Top Rated Instructors
cursor.execute("""
    SELECT i.name AS instructor, ROUND(AVG(f.rating), 2) AS avg_rating
    FROM Feedback f
    JOIN Courses c ON f.course_id = c.course_id
    JOIN Instructors i ON c.instructor_id = i.instructor_id
    GROUP BY i.name
    ORDER BY avg_rating DESC;
""")
print("\nTop Rated Instructors:")
for row in cursor.fetchall():
    print(row)

# 3. Students Enrolled in Multiple Courses
cursor.execute("""
    SELECT s.name, COUNT(e.course_id) AS courses_enrolled
    FROM Enrollments e
    JOIN Students s ON e.student_id = s.student_id
    GROUP BY s.name
    HAVING courses_enrolled > 1;
""")
print("\nStudents Enrolled in Multiple Courses:")
for row in cursor.fetchall():
    print(row)

cursor.close()
conn.close()
