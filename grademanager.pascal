program StudentGradeManager;
const
  MaxStudents = 50;
  MaxSubjects = 5;

type
  Student = record
    Name: string;
    Grades: array[1..MaxSubjects] of real;
    Average: real;
  end;

var
  Students: array[1..MaxStudents] of Student;
  StudentCount, i, j, Choice: integer;
  Total: real;
  BestStudent: integer;

begin
  StudentCount := 0;

  repeat
    writeln;
    writeln('===== STUDENT GRADE MANAGER =====');
    writeln('1. Add a student');
    writeln('2. Display all students');
    writeln('3. Find the best student');
    writeln('4. Exit');
    writeln;
    write('Choose an option: ');
    readln(Choice);

    case Choice of

      1: begin
           if StudentCount < MaxStudents then
           begin
             StudentCount := StudentCount + 1;

             writeln;
             write('Enter student name: ');
             readln(Students[StudentCount].Name);

             Total := 0;

             for j := 1 to MaxSubjects do
             begin
               write('Enter grade for subject ', j, ': ');
               readln(Students[StudentCount].Grades[j]);

               Total := Total + Students[StudentCount].Grades[j];
             end;

             Students[StudentCount].Average := Total / MaxSubjects;

             writeln;
             writeln('Student added successfully!');
             writeln('Average: ', Students[StudentCount].Average:0:2);

             if Students[StudentCount].Average >= 10 then
               writeln('Result: PASSED')
             else
               writeln('Result: FAILED');
           end
           else
             writeln('Maximum number of students reached!');
         end;

      2: begin
           if StudentCount = 0 then
             writeln('No students registered yet.')
           else
           begin
             writeln;
             writeln('===== STUDENT RESULTS =====');

             for i := 1 to StudentCount do
             begin
               writeln;
               writeln('Name: ', Students[i].Name);
               writeln('Average: ', Students[i].Average:0:2);

               if Students[i].Average >= 10 then
                 writeln('Result: PASSED')
               else
                 writeln('Result: FAILED');
             end;
           end;
         end;

      3: begin
           if StudentCount = 0 then
             writeln('No students registered yet.')
           else
           begin
             BestStudent := 1;

             for i := 2 to StudentCount do
             begin
               if Students[i].Average > Students[BestStudent].Average then
                 BestStudent := i;
             end;

             writeln;
             writeln('===== BEST STUDENT =====');
             writeln('Name: ', Students[BestStudent].Name);
             writeln('Average: ', Students[BestStudent].Average:0:2);
           end;
         end;

      4: writeln('Thank you for using Student Grade Manager!');

    else
      writeln('Invalid choice! Please try again.');

    end;

  until Choice = 4;

end.
