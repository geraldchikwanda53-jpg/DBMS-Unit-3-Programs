--block to display the salary of that employee whose age is 50 year

set serveroutput on
clear screen

DECLARE
    v_fname   VARCHAR2(50);
    v_lname   VARCHAR2(50);
    v_age     NUMBER(38);

BEGIN
        SELECT FIRSTNAME, LASTNAME, AGE
    INTO v_fname, v_lname, v_age
    FROM PATIENTS
    WHERE AGE = 50;

       DBMS_OUTPUT.PUT_LINE('Record Found!');
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_fname || ' ' || v_lname);
    DBMS_OUTPUT.PUT_LINE('Age: ' || v_age);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No patient found with age 50.');

    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Multiple patients found with age 50.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred.');
END;
/