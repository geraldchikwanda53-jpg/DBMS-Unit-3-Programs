--Program to demonstrate no data_found program
set serveroutput on

declare

xempno number (4):=&xempno;
xjob  varchar2(9);
xsal number(7,2);

begin
select Job,Sal into xjob,xsal from emp where empno=xempno;

dbms_output.put_line('Employee no'||xempno);
dbms_output.put_line('Employee Job'||xjob);
dbms_output.put_line('Employee Salary'||xsal);

exception
when No_Data_found then

dbms_output.put_line('No Data was found Sir');

end;
/

