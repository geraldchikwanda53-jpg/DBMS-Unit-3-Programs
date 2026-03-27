--Display existing employee details exceptions
set serveroutput on
declare

xempid number(4):=&xempid;
xsal number (7,2);

begin

select  Sal into xsal from emp where empno=xempid;

dbms_output.put_line('Salary'|| xsal);

Exception
WHEN NO_DATA_FOUND THEN

dbms_output.put_line('Enter the Correct id');

end;
/