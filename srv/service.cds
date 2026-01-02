using { demo as db } from '../db/schema';

service SchoolService {
  entity Students as projection on db.Students;
  entity Courses  as projection on db.Courses;


  action submitStudent(studentID : Integer) returns String;
}
