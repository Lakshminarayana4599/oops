CLASS zcl_dummy DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_dummy IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  data(lo_obj) = new zcl_abap_oops( ).
  lo_obj->pub_attr = 100.
  lo_obj->set_priv_attr( '50' ).
  data(lv_res) = lo_obj->pub_method(  ).

  out->write( lv_res ).

  data(lv_priv_attr) = lo_obj->get_priv_attr( ).
  out->write( lv_priv_attr ).
  ENDMETHOD.
ENDCLASS.
