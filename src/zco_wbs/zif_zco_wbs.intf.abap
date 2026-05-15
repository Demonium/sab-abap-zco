*"* ZCO — WBS Element (BUS2054) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zco_wbs PUBLIC.

  "! Wraps BAPI_BUS2054_GETDETAIL.
  "! No introspection JSON yet — stub signature.
  METHODS bus2054_getdetail RAISING zcx_zco_error.

  "! Wraps BAPI_BUS2054_CREATE_MULTI.
  METHODS bus2054_create_multi
    IMPORTING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
    CHANGING
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_new
    RAISING zcx_zco_error.

  "! Wraps BAPI_BUS2054_CHANGE_MULTI.
  METHODS bus2054_change_multi
    IMPORTING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
    CHANGING
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_update_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_upd
      !it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_chg
    RAISING zcx_zco_error.

  "! Wraps BAPI_BUS2054_DELETE_MULTI.
  METHODS bus2054_delete_multi
    IMPORTING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
    CHANGING
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_delete_wbs_element TYPE zif_zco_types=>tt_bapi_wbs_list
    RAISING zcx_zco_error.

ENDINTERFACE.
