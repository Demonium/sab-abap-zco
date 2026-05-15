*"* ZCO — Internal Order (BUS2075) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zco_internalorder PUBLIC.

  "! Wraps BAPI_INTERNALORDER_GETDETAIL.
  METHODS internalorder_getdetail
    IMPORTING
      !language TYPE BAPI0003_3-LANGU OPTIONAL
      !orderid TYPE BAPI2075_2-ORDER
    EXPORTING
      !master_data TYPE BAPI2075_2
      !return TYPE BAPIRETURN
    CHANGING
      !allowed_bus_tract TYPE zif_zco_types=>tt_bapi2075_5
      !system_status TYPE zif_zco_types=>tt_bapi2075_3
      !user_status TYPE zif_zco_types=>tt_bapi2075_4
    RAISING zcx_zco_error.

  "! Wraps BAPI_INTERNALORDER_GETLIST.
  METHODS internalorder_getlist
    IMPORTING
      !controlling_area TYPE BAPI2075_2-CO_AREA OPTIONAL
      !order TYPE BAPI2075_2-ORDER OPTIONAL
      !order_external_no TYPE BAPI2075_2-EXT_ORD_NO OPTIONAL
      !order_external_no_to TYPE BAPI2075_2-EXT_ORD_NO OPTIONAL
      !order_to TYPE BAPI2075_2-ORDER OPTIONAL
      !order_type TYPE BAPI2075_2-ORDER_TYPE OPTIONAL
      !resp_cost_center TYPE BAPI2075_2-RESPCCTR OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !order_list TYPE zif_zco_types=>tt_bapi2075_1
    RAISING zcx_zco_error.

  "! Wraps BAPI_INTERNALORDER_CREATE.
  METHODS internalorder_create
    IMPORTING
      !i_master_data TYPE BAPI2075_7
      !i_master_datb TYPE BAPI2075_7B OPTIONAL
      !testrun TYPE BAPI0012_GEN-TESTRUN OPTIONAL
    EXPORTING
      !e_master_data TYPE BAPI2075_2
      !e_master_datb TYPE BAPI2075_7B
      !orderid TYPE BAPI2075_2-ORDER
    CHANGING
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
      !srules TYPE zif_zco_types=>tt_bapi2075_6
    RAISING zcx_zco_error.

ENDINTERFACE.
