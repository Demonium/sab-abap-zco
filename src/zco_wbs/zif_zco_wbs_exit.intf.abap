*"* ZCO — WBS Element (BUS2054) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zco_wbs constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zco_wbs_exit PUBLIC.

  METHODS before_bus2054_getdetail.
  METHODS after_bus2054_getdetail.

  METHODS before_bus2054_create_multi
    CHANGING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_new.
  METHODS after_bus2054_create_multi
    CHANGING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_new.

  METHODS before_bus2054_change_multi
    CHANGING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_update_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_upd
      !it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_chg.
  METHODS after_bus2054_change_multi
    CHANGING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_update_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_upd
      !it_wbs_element TYPE zif_zco_types=>tt_bapi_bus2054_chg.

  METHODS before_bus2054_delete_multi
    CHANGING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_delete_wbs_element TYPE zif_zco_types=>tt_bapi_wbs_list.
  METHODS after_bus2054_delete_multi
    CHANGING
      !i_project_definition TYPE BAPI_BUS2001_NEW-PROJECT_DEFINITION
      !et_return TYPE zif_zco_types=>tt_bapiret2
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !it_delete_wbs_element TYPE zif_zco_types=>tt_bapi_wbs_list.

ENDINTERFACE.
