CLASS zcl_friends DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_friends IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  data(lo_obj) = new zcl_abap_oops(  ).
  data(lv_priv) = lo_obj->priv_method(  ).
  data(lv_pro) = lo_obj->pro_method(  ).
  out->write( lv_priv ).
  out->write( lv_pro ).
  ENDMETHOD.
ENDCLASS.
