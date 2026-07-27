"""
Day 16 - Python connection to SQL data maintenance

SQL UPDATE  ~= changing a dictionary value
SQL DELETE  ~= removing an item from a list
Soft delete ~= keep the item, change status to dropped/inactive
"""

students = [
    {"student_id": 1, "name": "Rijon", "city": "Vushtrri", "status": "active"},
    {"student_id": 2, "name": "Eljesa", "city": "Prishtina", "status": "active"},
    {"student_id": 3, "name": "Urim", "city": "Mitrovica", "status": "active"},
]


def print_students():
    print("\nCurrent students:")
    if not students:
        print("No students in the list.")
        return
    for student in students:
        print(
            f"ID {student['student_id']}: {student['name']} | "
            f"City: {student['city']} | Status: {student['status']}"
        )


def find_student(student_id):
    for student in students:
        if student["student_id"] == student_id:
            return student
    return None


def update_student_city(student_id, new_city):
    """Similar to SQL: UPDATE students SET city = ? WHERE student_id = ?"""
    student = find_student(student_id)
    if student is None:
        print(f"No student found with id {student_id}")
        return False
    print(f"Before update: {student}")
    student["city"] = new_city
    print(f"After update:  {student}")
    return True


def update_student_status(student_id, new_status):
    """Similar to SQL: UPDATE students SET status = ? WHERE student_id = ?"""
    student = find_student(student_id)
    if student is None:
        print(f"No student found with id {student_id}")
        return False
    print(f"Before update: {student}")
    student["status"] = new_status
    print(f"After update:  {student}")
    return True


def hard_delete_student(student_id):
    """Similar to SQL hard delete: DELETE FROM students WHERE student_id = ?"""
    student = find_student(student_id)
    if student is None:
        print(f"No student found with id {student_id}")
        return False
    students.remove(student)
    print(f"Hard deleted student_id={student_id}. Row removed completely.")
    return True


def soft_delete_student(student_id):
    """Safer than remove: keep history, mark as dropped."""
    student = find_student(student_id)
    if student is None:
        print(f"No student found with id {student_id}")
        return False
    print(f"Before soft delete: {student}")
    student["status"] = "dropped"
    print(f"After soft delete:  {student}")
    print("Student kept in list for history (soft delete).")
    return True


def main():
    print("=" * 60)
    print("Python Data Maintenance Demo")
    print("=" * 60)

    print_students()

    print("\n1) UPDATE city (like SQL UPDATE with WHERE)")
    update_student_city(1, "Prishtina")

    print("\n2) Soft delete (safer than removing the item)")
    soft_delete_student(3)

    print("\n3) Hard delete (removes the item completely)")
    hard_delete_student(2)

    print_students()

    print("\nKey idea:")
    print("- SQL UPDATE ~= change a dictionary value")
    print("- SQL DELETE ~= remove an item from a list")
    print("- Soft delete is often safer because history stays available")


if __name__ == "__main__":
    main()
