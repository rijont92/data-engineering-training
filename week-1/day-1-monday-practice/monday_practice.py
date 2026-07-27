from data import students


def get_performance_status(student):
    attendance = student.get("attendance", 0)
    homework = student.get("homework_score", 0)
    if attendance >= 80 and homework >= 80:
        return "Strong"
    if attendance >= 60 and homework >= 60:
        return "Average"
    return "Needs Support"


def print_basic_info(student_list):
    print("Total students:", len(student_list))
    print("Student names:")
    for student in student_list:
        print(student["name"])

    print("\nStudent details:")
    for student in student_list:
        print(
            f"{student['name']} is from {student['city']} "
            f"and is learning {student['course']}."
        )


def print_filtered_students(student_list):
    print("\nStudents from Vushtrri:")
    for student in student_list:
        if student["city"] == "Vushtrri":
            print(student["name"])

    print("\nStudents with low attendance:")
    for student in student_list:
        if student["attendance"] < 70:
            print(student["name"])

    print("\nStudents with homework score above 85:")
    for student in student_list:
        if student["homework_score"] > 85:
            print(student["name"])


def print_averages_and_groups(student_list):
    total_attendance = 0
    total_homework = 0
    for student in student_list:
        total_attendance += student["attendance"]
        total_homework += student["homework_score"]

    avg_attendance = total_attendance / len(student_list)
    avg_homework = total_homework / len(student_list)

    print(f"\nAverage attendance: {avg_attendance:.2f}")
    print(f"Average homework score: {avg_homework:.2f}")

    city_count = {}
    for student in student_list:
        city = student["city"]
        city_count[city] = city_count.get(city, 0) + 1

    print("\nStudents by city:")
    for city, count in city_count.items():
        print(f"{city}: {count}")

    course_count = {}
    for student in student_list:
        course = student["course"]
        course_count[course] = course_count.get(course, 0) + 1

    print("\nStudents by course:")
    for course, count in course_count.items():
        print(f"{course}: {count}")


def print_performance_status(student_list):
    print("\nPerformance status:")
    for student in student_list:
        status = get_performance_status(student)
        print(f"{student['name']}: {status}")


def build_clean_records(student_list):
    clean_records = []
    for student in student_list:
        clean_records.append({
            "student_id": student["student_id"],
            "name": student["name"],
            "course": student["course"],
            "performance_status": get_performance_status(student)
        })
    return clean_records


def print_clean_records(student_list):
    print("\nClean report records:")
    for record in build_clean_records(student_list):
        print(
            f"{record['student_id']} - {record['name']} - "
            f"{record['course']} - {record['performance_status']}"
        )


def main():
    print_basic_info(students)
    print_filtered_students(students)
    print_averages_and_groups(students)
    print_performance_status(students)
    print_clean_records(students)


if __name__ == "__main__":
    main()
