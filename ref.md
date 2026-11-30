<!-- Kept for reference: this is the book's university schema.
     The chapter 3 labs use their own real-world schemas instead;
     see chapter3/README.md. -->

Reference schema
department(dept_name, building, budget)

course(course_id, title, dept_name, credits)

instructor(ID, name, dept_name, salary)

section(course_id, sec_id, semester, year, building, room_number, time_slot_id)

teaches(ID, course_id, sec_id, semester, year)
