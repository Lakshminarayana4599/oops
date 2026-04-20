CLASS zcl_abap_oops DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC
  GLOBAL FRIENDS zcl_friends.

  PUBLIC SECTION.

  INTERFACES if_oo_adt_classrun .

  data : pub_attr type char10.
  methods : pub_method retURNING VALUE(rv_text) type string.




  METHODS : SET_PRIV_ATTR IMPORTING iv_priv_attr type char10,
  get_priv_attr RETURNING VALUE(rv_priv_attr) type char10,
  struct retURNING VALUE(rv_struct) type string.


  PROTECTED SECTION.
  data : pro_attr type char10.
  METHODS : pro_method returning value(rv_text) type string.
  PRIVATE SECTION.
  data:priv_attr type char10.
  methods : priv_method retURNING VALUE(rv_text) type string.

ENDCLASS.



CLASS zcl_abap_oops IMPLEMENTATION.


  METHOD pub_method.
*  pub_attr = 20.
*  priv_attr = 30.
    rv_text = |{ 'Public - Hello World' } / { pro_method(  ) } / { priv_attr + pub_attr }|.
  ENDMETHOD.

  METHOD pro_method.
*    pro_attr =  30.
*    pub_attr = 20.
*    rv_text = |{ 'Protected - Hello World' } / { pro_attr - pub_attr }|.
rv_text = 'Protected - Hello World'.
  ENDMETHOD.

  METHOD priv_method.
    rv_text = 'Private - Hello World'.

  ENDMETHOD.

METHOD if_oo_adt_classrun~main.
data(lo_object) = new zcl_abap_oops( ).

data(lv_pub) = lo_object->pub_method( ).
out->write( lv_pub ).

out->write( lo_object->struct(  ) ).



ENDMETHOD.

  METHOD set_priv_attr.
    priv_attr = iv_priv_attr.
  ENDMETHOD.

  METHOD get_priv_attr.
    rv_priv_attr = priv_attr.
  ENDMETHOD.

  METHOD struct.
    TYPES : BEGIN OF ty_struct,
            emp_id type char10,
            emp_name type char20,
            emp_dept type char10,
            END OF ty_struct.

     DATA : ls_struct type standard table of ty_struct,
            lw_struct type ty_struct.

            lw_struct-emp_id = 'E001'.
            lw_struct-emp_name = 'John Doe'.
            lw_struct-emp_dept = 'IT'.

            APPEND lw_struct TO ls_struct.

            loop at ls_struct into data(nit).
                rv_struct = |{ nit-emp_id } - { nit-emp_name } - { nit-emp_dept }|.
            endloop.
  ENDMETHOD.

ENDCLASS.



