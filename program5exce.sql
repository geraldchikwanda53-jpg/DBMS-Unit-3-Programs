--block using a cursor to insert the records of employee in emp_backup table
set serveroutput on
clear screen

DECLARE
       CURSOR emp_cursor IS
        SELECT EMPID, ENAME, DEPTNO, DESIG, SALARY
        FROM EMP
        WHERE DEPTNO = &Enter_Dept_No;

       v_empid   EMP.EMPID%TYPE;
    v_ename   EMP.ENAME%TYPE;
    v_deptno  EMP.DEPTNO%TYPE;
    v_desig   EMP.DESIG%TYPE;
    v_salary  EMP.SALARY%TYPE;

        NO_DEPT_FOUND EXCEPTION;

    v_count NUMBER := 0;

BEGIN
    OPEN emp_cursor;

    LOOP
        FETCH emp_cursor INTO v_empid, v_ename, v_deptno, v_desig, v_salary;
        EXIT WHEN emp_cursor%NOTFOUND;

                INSERT INTO EMP_BACKUP
        VALUES (v_empid, v_ename, v_deptno, v_desig, v_salary);

        v_count := v_count + 1;
    END LOOP;

    CLOSE emp_cursor;

       IF v_count = 0 THEN
        RAISE NO_DEPT_FOUND;
    ELSE
        DBMS_OUTPUT.PUT_LINE(v_count || ' record(s) inserted into EMP_BACKUP.');
    END IF;

EXCEPTION
    WHEN NO_DEPT_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No employees found for given department.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred.');
END;
/