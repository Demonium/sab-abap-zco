*"* ZCO — Cost Center (BUS0012) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zco_costcenter PUBLIC.

  "! Wraps BAPI_COSTCENTER_GETDETAIL1.
  METHODS costcenter_getdetail1
    IMPORTING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !costcenter TYPE BAPI0012_GEN-COSTCENTER
      !keydate TYPE BAPI0012_GEN-SOME_DATE OPTIONAL
      !language TYPE BAPI0015_10 OPTIONAL
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE OPTIONAL
    EXPORTING
      !costcenterdetail TYPE BAPI0012_CCOUTPUTLIST
    CHANGING
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
    RAISING zcx_zco_error.

  "! Wraps BAPI_COSTCENTER_GETLIST1.
  METHODS costcenter_getlist1
    IMPORTING
      !business_area_from TYPE BAPI0012_GEN-BUS_AREA OPTIONAL
      !business_area_to TYPE BAPI0012_GEN-BUS_AREA OPTIONAL
      !companycode_from TYPE BAPI0012_GEN-COMP_CODE OPTIONAL
      !companycode_to TYPE BAPI0012_GEN-COMP_CODE OPTIONAL
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !costcentergroup TYPE BAPI0012_GEN-COST_CTR_GRP OPTIONAL
      !costcenter_from TYPE BAPI0012_GEN-COSTCENTER OPTIONAL
      !costcenter_to TYPE BAPI0012_GEN-COSTCENTER OPTIONAL
      !date_from TYPE BAPI0012_GEN-SOME_DATE OPTIONAL
      !date_to TYPE BAPI0012_GEN-SOME_DATE OPTIONAL
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE OPTIONAL
      !person_in_charge_from TYPE BAPI0012_GEN-PERS_IN_CHRG OPTIONAL
      !person_in_charge_to TYPE BAPI0012_GEN-PERS_IN_CHRG OPTIONAL
      !person_in_charge_user_from TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER OPTIONAL
      !person_in_charge_user_to TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER OPTIONAL
    CHANGING
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_cclist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
    RAISING zcx_zco_error.

  "! Wraps BAPI_COSTCENTER_CREATEMULTIPLE.
  METHODS costcenter_createmultiple
    IMPORTING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !language TYPE BAPI0015_10 OPTIONAL
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE OPTIONAL
      !testrun TYPE BAPI0012_GEN-TESTRUN OPTIONAL
    CHANGING
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
    RAISING zcx_zco_error.

  "! Wraps BAPI_COSTCENTER_CHANGEMULTIPLE.
  METHODS costcenter_changemultiple
    IMPORTING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !language TYPE BAPI0015_10 OPTIONAL
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE OPTIONAL
      !reset_filled_fields TYPE BAPIFLAG-BAPIFLAG OPTIONAL
      !testrun TYPE BAPI0012_GEN-TESTRUN OPTIONAL
    CHANGING
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2
    RAISING zcx_zco_error.

ENDINTERFACE.
