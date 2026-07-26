from data import students


def get_performance_status(student):
    attendance = student.get("attendance", 0)
    homework = student.get("homework_score", 0)
    if attendance >= 80 and homework >= 80:
        return "Strong"
    if attendance >= 60 and homework >= 60:
        return "Average"
    return "Needs Support"


def calculate_average_attendance(student_list):
    if not student_list:
        return 0.0
    total = 0
    for student in student_list:
        total += student.get("attendance", 0)
    return total / len(student_list)


def calculate_average_homework(student_list):
    if not student_list:
        return 0.0
    total = 0
    for student in student_list:
        total += student.get("homework_score", 0)
    return total / len(student_list)


def count_by_city(student_list):
    counts = {}
    for student in student_list:
        city = student.get("city")
        if city:
            counts[city] = counts.get(city, 0) + 1
    return counts


def count_by_course(student_list):
    counts = {}
    for student in student_list:
        course = student.get("course")
        if course:
            counts[course] = counts.get(course, 0) + 1
    return counts


def get_low_attendance(student_list):
    names = []
    for student in student_list:
        if student.get("attendance", 0) < 70:
            names.append(student.get("name"))
    return names


def get_strong_students(student_list):
    names = []
    for student in student_list:
        if get_performance_status(student) == "Strong":
            names.append(student.get("name"))
    return names


def get_needs_support(student_list):
    names = []
    for student in student_list:
        if get_performance_status(student) == "Needs Support":
            names.append(student.get("name"))
    return names


def generate_report(student_list):
    print("Student Report:")
    if not student_list:
        print("No student data available.")
        return

    print("\nTotal students:", len(student_list))
    print(f"Average attendance: {calculate_average_attendance(student_list):.2f}")
    print(f"Average homework score: {calculate_average_homework(student_list):.2f}")

    print("\nStudents by city:")
    for city, count in count_by_city(student_list).items():
        print(f"{city}: {count}")

    print("\nStudents by course:")
    for course, count in count_by_course(student_list).items():
        print(f"{course}: {count}")

    print("\nStudents with low attendance:")
    for name in get_low_attendance(student_list):
        print(name)

    print("\nStrong students:")
    for name in get_strong_students(student_list):
        print(name)

    print("\nStudents that need support:")
    for name in get_needs_support(student_list):
        print(name)


def add_student(student_list, student):
    student_list.append(student)


def sort_students_by_homework(student_list):
    if not student_list:
        return []
    return sorted(
        student_list,
        key=lambda s: s.get("homework_score", 0),
        reverse=True
    )


def get_top_three_students(student_list):
    if not student_list:
        return []
    sorted_list = sorted(
        student_list,
        key=lambda s: s.get("attendance", 0) + s.get("homework_score", 0),
        reverse=True
    )
    return sorted_list[:3]


def main():
    # Work on a copy so bonus add-student does not change imported data permanently
    working_students = [dict(s) for s in students]

    generate_report(working_students)

    print("\nStudents sorted by homework score:")
    for s in sort_students_by_homework(working_students):
        print(f"{s['name']}: {s['homework_score']}")

    print("\nTop 3 students by combined score:")
    for s in get_top_three_students(working_students):
        print(f"{s['name']}: {s['attendance'] + s['homework_score']}")

    new_student = {
        "student_id": 7,
        "name": "Valon",
        "city": "Prishtina",
        "course": "Python",
        "age": 20,
        "attendance": 95,
        "homework_score": 92
    }
    add_student(working_students, new_student)

    print("\nUpdated student report after adding Valon:")
    generate_report(working_students)

    print("\nReport with empty student list:")
    generate_report([])


if __name__ == "__main__":
    main()
