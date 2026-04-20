CLASS zcl_insertion_dummy DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  methods : insert_employee returning value(rv_employee) type zcl_insertion=>ty_employee.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_insertion_dummy IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  data(lo_object) = new zcl_insertion( ).
  data(lo_employee) = new zcl_insertion_dummy(  ).
  lo_object->add_employee( lo_employee->insert_employee( ) ).
  out->write( lo_object->display(  ) ).
  ENDMETHOD.

  METHOD insert_employee.
    rv_employee = value #( empid = '2' name = 'mithin' dept = 'abap' ).
  ENDMETHOD.

ENDCLASS.
