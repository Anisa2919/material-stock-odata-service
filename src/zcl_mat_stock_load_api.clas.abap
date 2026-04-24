CLASS zcl_mat_stock_load_api DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_mat_stock_load_api IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
   TRY.

        DATA(url) = |https://sandbox.api.sap.com/s4hanacloud/sap/opu/odata/sap/API_MATERIAL_STOCK_SRV/A_MaterialStock?$top=5&$format=json|.

        " Create HTTP destination from URL
        DATA(lo_dest) = cl_http_destination_provider=>create_by_url(
                          i_url = url ).

        " Create HTTP client
        DATA(lo_client) = cl_web_http_client_manager=>create_by_http_destination(
                            i_destination = lo_dest ).

        " Add API Key header
        lo_client->get_http_request( )->set_header_field(
          i_name  = 'APIKey'
          i_value = 'xrDeoIa1QXpzTXl7V2FuhVivcCWGbKGk' ).

        " Execute GET request
        DATA(lo_response) = lo_client->execute(
                              i_method = if_web_http_client=>get ).

        " Output response
        out->write( lo_response->get_text( ) ).

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest).
        out->write( |Destination error: { lx_dest->get_text( ) }| ).

      CATCH cx_web_http_client_error INTO DATA(lx_client).
        out->write( |HTTP client error: { lx_client->get_text( ) }| ).

      CATCH cx_web_message_error INTO DATA(lx_msg).
        out->write( |Message error: { lx_msg->get_text( ) }| ).

    ENDTRY.
  ENDMETHOD.

ENDCLASS.
