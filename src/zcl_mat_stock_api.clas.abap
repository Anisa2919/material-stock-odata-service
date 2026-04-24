CLASS zcl_mat_stock_api DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_mat_stock_api IMPLEMENTATION.

METHOD if_oo_adt_classrun~main.

    DATA wa TYPE zddic_mat_stock.

    wa-client      = sy-mandt.
    wa-material    = 'TG11'.
    wa-plant       = '1010'.
    wa-storageloc  = '0001'.
    wa-base_uom    = 'PC'.
    wa-quantity    = '50'.
    INSERT zddic_mat_stock FROM @wa.

    wa-material    = 'TG12'.
    wa-plant       = '1010'.
    wa-storageloc  = '0002'.
    wa-base_uom    = 'PC'.
    wa-quantity    = '120'.
    INSERT zddic_mat_stock FROM @wa.

    wa-material    = 'TG13'.
    wa-plant       = '1020'.
    wa-storageloc  = '0003'.
    wa-base_uom    = 'PC'.
    wa-quantity    = '80'.
    INSERT zddic_mat_stock FROM @wa.

    out->write( 'Data inserted successfully.' ).

  ENDMETHOD.
ENDCLASS.
