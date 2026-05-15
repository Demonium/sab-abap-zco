*"* ZCO — Internal Order (BUS2075) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zco_internalorder constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zco_internalorder_exit PUBLIC.

  METHODS before_internalorder_getdetail
    CHANGING
      !language TYPE BAPI0003_3-LANGU
      !orderid TYPE BAPI2075_2-ORDER
      !master_data TYPE BAPI2075_2
      !return TYPE BAPIRETURN
      !allowed_bus_tract TYPE zif_zco_types=>tt_bapi2075_5
      !system_status TYPE zif_zco_types=>tt_bapi2075_3
      !user_status TYPE zif_zco_types=>tt_bapi2075_4.
  METHODS after_internalorder_getdetail
    CHANGING
      !language TYPE BAPI0003_3-LANGU
      !orderid TYPE BAPI2075_2-ORDER
      !master_data TYPE BAPI2075_2
      !return TYPE BAPIRETURN
      !allowed_bus_tract TYPE zif_zco_types=>tt_bapi2075_5
      !system_status TYPE zif_zco_types=>tt_bapi2075_3
      !user_status TYPE zif_zco_types=>tt_bapi2075_4.

  METHODS before_internalorder_getlist
    CHANGING
      !controlling_area TYPE BAPI2075_2-CO_AREA
      !order TYPE BAPI2075_2-ORDER
      !order_external_no TYPE BAPI2075_2-EXT_ORD_NO
      !order_external_no_to TYPE BAPI2075_2-EXT_ORD_NO
      !order_to TYPE BAPI2075_2-ORDER
      !order_type TYPE BAPI2075_2-ORDER_TYPE
      !resp_cost_center TYPE BAPI2075_2-RESPCCTR
      !return TYPE BAPIRETURN
      !order_list TYPE zif_zco_types=>tt_bapi2075_1.
  METHODS after_internalorder_getlist
    CHANGING
      !controlling_area TYPE BAPI2075_2-CO_AREA
      !order TYPE BAPI2075_2-ORDER
      !order_external_no TYPE BAPI2075_2-EXT_ORD_NO
      !order_external_no_to TYPE BAPI2075_2-EXT_ORD_NO
      !order_to TYPE BAPI2075_2-ORDER
      !order_type TYPE BAPI2075_2-ORDER_TYPE
      !resp_cost_center TYPE BAPI2075_2-RESPCCTR
      !return TYPE BAPIRETURN
      !order_list TYPE zif_zco_types=>tt_bapi2075_1.

  METHODS before_internalorder_create
    CHANGING
      !i_master_data TYPE BAPI2075_7
      !i_master_datb TYPE BAPI2075_7B
      !testrun TYPE BAPI0012_GEN-TESTRUN
      !e_master_data TYPE BAPI2075_2
      !e_master_datb TYPE BAPI2075_7B
      !orderid TYPE BAPI2075_2-ORDER
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
      !srules TYPE zif_zco_types=>tt_bapi2075_6.
  METHODS after_internalorder_create
    CHANGING
      !i_master_data TYPE BAPI2075_7
      !i_master_datb TYPE BAPI2075_7B
      !testrun TYPE BAPI0012_GEN-TESTRUN
      !e_master_data TYPE BAPI2075_2
      !e_master_datb TYPE BAPI2075_7B
      !orderid TYPE BAPI2075_2-ORDER
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
      !srules TYPE zif_zco_types=>tt_bapi2075_6.

ENDINTERFACE.
