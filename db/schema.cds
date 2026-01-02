namespace demo;

entity Students {
  key ID   : Integer;
  name     : String(60);
  program  : String(40);

  courses : Composition of many Courses
              on courses.student = $self;
}

entity Courses {
  key ID   : Integer;
  title    : String(80);
  credits  : Integer;

  student  : Association to Students;
}
