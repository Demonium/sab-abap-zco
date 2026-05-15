*"* ZCO — Internal Order (BUS2075) adapter. Generated (phase 2).
*"* Optional zif_zco_internalorder_exit runs before/after each FM call.
CLASS zcl_zco_internalorder DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zco_internalorder.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zco_internalorder_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zco_internalorder_exit.
ENDCLASS.

CLASS zcl_zco_internalorder IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zco_internalorder~internalorder_getdetail.
    DATA l_language TYPE BAPI0003_3-LANGU.
    DATA l_orderid TYPE BAPI2075_2-ORDER.
    DATA l_master_data TYPE BAPI2075_2.
    DATA l_return TYPE BAPIRETURN.
    DATA l_allowed_bus_tract TYPE zif_zco_types=>tt_bapi2075_5.
    DATA l_system_status TYPE zif_zco_types=>tt_bapi2075_3.
    DATA l_user_status TYPE zif_zco_types=>tt_bapi2075_4.
    l_language = language.
    l_orderid = orderid.
    l_allowed_bus_tract = allowed_bus_tract.
    l_system_status = system_status.
    l_user_status = user_status.

    IF mo_exit IS BOUND.
      mo_exit->before_internalorder_getdetail( CHANGING
        language = l_language
        orderid = l_orderid
        master_data = l_master_data
        return = l_return
        allowed_bus_tract = l_allowed_bus_tract
        system_status = l_system_status
        user_status = l_user_status ).
    ENDIF.

    CALL FUNCTION 'BAPI_INTERNALORDER_GETDETAIL'
      EXPORTING
        LANGUAGE = l_language
        ORDERID  = l_orderid
      IMPORTING
        MASTER_DATA = l_master_data
        RETURN      = l_return
      TABLES
        ALLOWED_BUS_TRACT = l_allowed_bus_tract
        SYSTEM_STATUS     = l_system_status
        USER_STATUS       = l_user_status.

    IF mo_exit IS BOUND.
      mo_exit->after_internalorder_getdetail( CHANGING
        language = l_language
        orderid = l_orderid
        master_data = l_master_data
        return = l_return
        allowed_bus_tract = l_allowed_bus_tract
        system_status = l_system_status
        user_status = l_user_status ).
    ENDIF.

    master_data = l_master_data.
    return = l_return.
    allowed_bus_tract = l_allowed_bus_tract.
    system_status = l_system_status.
    user_status = l_user_status.
  ENDMETHOD.

  METHOD zif_zco_internalorder~internalorder_getlist.
    DATA l_controlling_area TYPE BAPI2075_2-CO_AREA.
    DATA l_order TYPE BAPI2075_2-ORDER.
    DATA l_order_external_no TYPE BAPI2075_2-EXT_ORD_NO.
    DATA l_order_external_no_to TYPE BAPI2075_2-EXT_ORD_NO.
    DATA l_order_to TYPE BAPI2075_2-ORDER.
    DATA l_order_type TYPE BAPI2075_2-ORDER_TYPE.
    DATA l_resp_cost_center TYPE BAPI2075_2-RESPCCTR.
    DATA l_return TYPE BAPIRETURN.
    DATA l_order_list TYPE zif_zco_types=>tt_bapi2075_1.
    l_controlling_area = controlling_area.
    l_order = order.
    l_order_external_no = order_external_no.
    l_order_external_no_to = order_external_no_to.
    l_order_to = order_to.
    l_order_type = order_type.
    l_resp_cost_center = resp_cost_center.
    l_order_list = order_list.

    IF mo_exit IS BOUND.
      mo_exit->before_internalorder_getlist( CHANGING
        controlling_area = l_controlling_area
        order = l_order
        order_external_no = l_order_external_no
        order_external_no_to = l_order_external_no_to
        order_to = l_order_to
        order_type = l_order_type
        resp_cost_center = l_resp_cost_center
        return = l_return
        order_list = l_order_list ).
    ENDIF.

    CALL FUNCTION 'BAPI_INTERNALORDER_GETLIST'
      EXPORTING
        CONTROLLING_AREA     = l_controlling_area
        ORDER                = l_order
        ORDER_EXTERNAL_NO    = l_order_external_no
        ORDER_EXTERNAL_NO_TO = l_order_external_no_to
        ORDER_TO             = l_order_to
        ORDER_TYPE           = l_order_type
        RESP_COST_CENTER     = l_resp_cost_center
      IMPORTING
        RETURN = l_return
      TABLES
        ORDER_LIST = l_order_list.

    IF mo_exit IS BOUND.
      mo_exit->after_internalorder_getlist( CHANGING
        controlling_area = l_controlling_area
        order = l_order
        order_external_no = l_order_external_no
        order_external_no_to = l_order_external_no_to
        order_to = l_order_to
        order_type = l_order_type
        resp_cost_center = l_resp_cost_center
        return = l_return
        order_list = l_order_list ).
    ENDIF.

    return = l_return.
    order_list = l_order_list.
  ENDMETHOD.

  METHOD zif_zco_internalorder~internalorder_create.
    DATA l_i_master_data TYPE BAPI2075_7.
    DATA l_i_master_datb TYPE BAPI2075_7B.
    DATA l_testrun TYPE BAPI0012_GEN-TESTRUN.
    DATA l_e_master_data TYPE BAPI2075_2.
    DATA l_e_master_datb TYPE BAPI2075_7B.
    DATA l_orderid TYPE BAPI2075_2-ORDER.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_return TYPE zif_zco_types=>tt_bapiret2.
    DATA l_srules TYPE zif_zco_types=>tt_bapi2075_6.
    l_i_master_data = i_master_data.
    l_i_master_datb = i_master_datb.
    l_testrun = testrun.
    l_extensionin = extensionin.
    l_return = return.
    l_srules = srules.

    IF mo_exit IS BOUND.
      mo_exit->before_internalorder_create( CHANGING
        i_master_data = l_i_master_data
        i_master_datb = l_i_master_datb
        testrun = l_testrun
        e_master_data = l_e_master_data
        e_master_datb = l_e_master_datb
        orderid = l_orderid
        extensionin = l_extensionin
        return = l_return
        srules = l_srules ).
    ENDIF.

    CALL FUNCTION 'BAPI_INTERNALORDER_CREATE'
      EXPORTING
        I_MASTER_DATA = l_i_master_data
        I_MASTER_DATB = l_i_master_datb
        TESTRUN       = l_testrun
      IMPORTING
        E_MASTER_DATA = l_e_master_data
        E_MASTER_DATB = l_e_master_datb
        ORDERID       = l_orderid
      TABLES
        EXTENSIONIN = l_extensionin
        RETURN      = l_return
        SRULES      = l_srules.

    IF mo_exit IS BOUND.
      mo_exit->after_internalorder_create( CHANGING
        i_master_data = l_i_master_data
        i_master_datb = l_i_master_datb
        testrun = l_testrun
        e_master_data = l_e_master_data
        e_master_datb = l_e_master_datb
        orderid = l_orderid
        extensionin = l_extensionin
        return = l_return
        srules = l_srules ).
    ENDIF.

    e_master_data = l_e_master_data.
    e_master_datb = l_e_master_datb.
    orderid = l_orderid.
    extensionin = l_extensionin.
    return = l_return.
    srules = l_srules.
  ENDMETHOD.

ENDCLASS.
