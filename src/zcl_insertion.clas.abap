CLASS zcl_insertion DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  TYPES : BEGIN OF TY_EMPLOYEE,
          EMPID TYPE CHAR10,
          NAME   TYPE STRING,
          DEPT   TYPE STRING,
        END OF TY_EMPLOYEE.

METHODS : display RETURNING VALUE(RV_INTERNAL) TYPE STRING,
ADD_EMPLOYEE IMPORTING iv_employee type ty_employee.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
  data : LT_EMPLOYEE TYPE STANDARD TABLE OF TY_EMPLOYEE,
         LS_EMPLOYEE TYPE TY_EMPLOYEE.
ENDCLASS.



CLASS zcl_insertion IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  data(lo_object) = new zcl_insertion( ).
  data(int_emp) = value ty_employee( empid = 'E001' name = 'John Doe' dept = 'IT' ).
  lo_object->add_employee( int_emp ).
  out->write( lo_object->display( ) ).
  ENDMETHOD.

  METHOD display.
  loop at lt_employee into ls_employee.
    rv_internal =  |{ ls_employee-empid } {  ls_employee-name } {  ls_employee-dept }|.
  endloop.
  ENDMETHOD.

  METHOD add_employee.
    append iv_employee to lt_employee.
  ENDMETHOD.

ENDCLASS.
