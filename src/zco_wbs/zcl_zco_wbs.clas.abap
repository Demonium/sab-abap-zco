*"* ZCO — WBS Element (BUS2054) adapter. Generated (phase 2).
*"* Optional zif_zco_wbs_exit runs before/after each FM call.
CLASS zcl_zco_wbs DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zco_wbs.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zco_wbs_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zco_wbs_exit.
ENDCLASS.

CLASS zcl_zco_wbs IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zco_wbs~bus2054_getdetail.
    " BAPI_BUS2054_GETDETAIL: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zco_error( ).
  ENDMETHOD.

  METHOD zif_zco_wbs~bus2054_create_multi.
    DATA l_i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION.
    DATA l_et_return TYPE zif_zco_types=>tt_bapiret2.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_new.
    l_i_project_definition = i_project_definition.
    l_et_return = et_return.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_it_wbs_element = it_wbs_element.

    IF mo_exit IS BOUND.
      mo_exit->before_bus2054_create_multi( CHANGING
        i_project_definition = l_i_project_definition
        et_return = l_et_return
        extensionin = l_extensionin
        extensionout = l_extensionout
        it_wbs_element = l_it_wbs_element ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUS2054_CREATE_MULTI'
      EXPORTING
        I_PROJECT_DEFINITION = l_i_project_definition
      TABLES
        ET_RETURN      = l_et_return
        EXTENSIONIN    = l_extensionin
        EXTENSIONOUT   = l_extensionout
        IT_WBS_ELEMENT = l_it_wbs_element.

    IF mo_exit IS BOUND.
      mo_exit->after_bus2054_create_multi( CHANGING
        i_project_definition = l_i_project_definition
        et_return = l_et_return
        extensionin = l_extensionin
        extensionout = l_extensionout
        it_wbs_element = l_it_wbs_element ).
    ENDIF.

    et_return = l_et_return.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    it_wbs_element = l_it_wbs_element.
  ENDMETHOD.

  METHOD zif_zco_wbs~bus2054_change_multi.
    DATA l_i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION.
    DATA l_et_return TYPE zif_zco_types=>tt_bapiret2.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_it_update_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_upd.
    DATA l_it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_chg.
    l_i_project_definition = i_project_definition.
    l_et_return = et_return.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_it_update_wbs_element = it_update_wbs_element.
    l_it_wbs_element = it_wbs_element.

    IF mo_exit IS BOUND.
      mo_exit->before_bus2054_change_multi( CHANGING
        i_project_definition = l_i_project_definition
        et_return = l_et_return
        extensionin = l_extensionin
        extensionout = l_extensionout
        it_update_wbs_element = l_it_update_wbs_element
        it_wbs_element = l_it_wbs_element ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUS2054_CHANGE_MULTI'
      EXPORTING
        I_PROJECT_DEFINITION = l_i_project_definition
      TABLES
        ET_RETURN             = l_et_return
        EXTENSIONIN           = l_extensionin
        EXTENSIONOUT          = l_extensionout
        IT_UPDATE_WBS_ELEMENT = l_it_update_wbs_element
        IT_WBS_ELEMENT        = l_it_wbs_element.

    IF mo_exit IS BOUND.
      mo_exit->after_bus2054_change_multi( CHANGING
        i_project_definition = l_i_project_definition
        et_return = l_et_return
        extensionin = l_extensionin
        extensionout = l_extensionout
        it_update_wbs_element = l_it_update_wbs_element
        it_wbs_element = l_it_wbs_element ).
    ENDIF.

    et_return = l_et_return.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    it_update_wbs_element = l_it_update_wbs_element.
    it_wbs_element = l_it_wbs_element.
  ENDMETHOD.

  METHOD zif_zco_wbs~bus2054_delete_multi.
    DATA l_i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION.
    DATA l_et_return TYPE zif_zco_types=>tt_bapiret2.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_it_delete_wbs_element TYPE zif_zco_types=>tt_bapi_wbs_list.
    l_i_project_definition = i_project_definition.
    l_et_return = et_return.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_it_delete_wbs_element = it_delete_wbs_element.

    IF mo_exit IS BOUND.
      mo_exit->before_bus2054_delete_multi( CHANGING
        i_project_definition = l_i_project_definition
        et_return = l_et_return
        extensionin = l_extensionin
        extensionout = l_extensionout
        it_delete_wbs_element = l_it_delete_wbs_element ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUS2054_DELETE_MULTI'
      EXPORTING
        I_PROJECT_DEFINITION = l_i_project_definition
      TABLES
        ET_RETURN             = l_et_return
        EXTENSIONIN           = l_extensionin
        EXTENSIONOUT          = l_extensionout
        IT_DELETE_WBS_ELEMENT = l_it_delete_wbs_element.

    IF mo_exit IS BOUND.
      mo_exit->after_bus2054_delete_multi( CHANGING
        i_project_definition = l_i_project_definition
        et_return = l_et_return
        extensionin = l_extensionin
        extensionout = l_extensionout
        it_delete_wbs_element = l_it_delete_wbs_element ).
    ENDIF.

    et_return = l_et_return.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    it_delete_wbs_element = l_it_delete_wbs_element.
  ENDMETHOD.

ENDCLASS.
