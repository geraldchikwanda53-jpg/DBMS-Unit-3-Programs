--Program to demonstrate Divide_Zero program
set serveroutput on
clear screen

declare

num1 number(5):=&num1;
num2 number(5):=&num2;
result number;

begin

dbms_output.put_line('Num1:'|| num1);
dbms_output.put_line('Num2:'|| num2);

result:=num1/num2;
dbms_output.put_line ('Result= '|| result);

exception
when Zero_divide then

	dbms_output.put_line ('You cannot divide by Zero Sir/Ma');
	dbms_output.put_line ('Enter num1 >0');

end;
/





