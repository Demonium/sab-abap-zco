*"* ZCO — Cost Center (BUS0012) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zco_costcenter constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zco_costcenter_exit PUBLIC.

  METHODS before_costcenter_getdetail1
    CHANGING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !costcenter TYPE BAPI0012_GEN-COSTCENTER
      !keydate TYPE BAPI0012_GEN-SOME_DATE
      !language TYPE BAPI0015_10
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !costcenterdetail TYPE BAPI0012_CCOUTPUTLIST
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.
  METHODS after_costcenter_getdetail1
    CHANGING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !costcenter TYPE BAPI0012_GEN-COSTCENTER
      !keydate TYPE BAPI0012_GEN-SOME_DATE
      !language TYPE BAPI0015_10
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !costcenterdetail TYPE BAPI0012_CCOUTPUTLIST
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.

  METHODS before_costcenter_getlist1
    CHANGING
      !business_area_from TYPE BAPI0012_GEN-BUS_AREA
      !business_area_to TYPE BAPI0012_GEN-BUS_AREA
      !companycode_from TYPE BAPI0012_GEN-COMP_CODE
      !companycode_to TYPE BAPI0012_GEN-COMP_CODE
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !costcentergroup TYPE BAPI0012_GEN-COST_CTR_GRP
      !costcenter_from TYPE BAPI0012_GEN-COSTCENTER
      !costcenter_to TYPE BAPI0012_GEN-COSTCENTER
      !date_from TYPE BAPI0012_GEN-SOME_DATE
      !date_to TYPE BAPI0012_GEN-SOME_DATE
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !person_in_charge_from TYPE BAPI0012_GEN-PERS_IN_CHRG
      !person_in_charge_to TYPE BAPI0012_GEN-PERS_IN_CHRG
      !person_in_charge_user_from TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER
      !person_in_charge_user_to TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_cclist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.
  METHODS after_costcenter_getlist1
    CHANGING
      !business_area_from TYPE BAPI0012_GEN-BUS_AREA
      !business_area_to TYPE BAPI0012_GEN-BUS_AREA
      !companycode_from TYPE BAPI0012_GEN-COMP_CODE
      !companycode_to TYPE BAPI0012_GEN-COMP_CODE
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !costcentergroup TYPE BAPI0012_GEN-COST_CTR_GRP
      !costcenter_from TYPE BAPI0012_GEN-COSTCENTER
      !costcenter_to TYPE BAPI0012_GEN-COSTCENTER
      !date_from TYPE BAPI0012_GEN-SOME_DATE
      !date_to TYPE BAPI0012_GEN-SOME_DATE
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !person_in_charge_from TYPE BAPI0012_GEN-PERS_IN_CHRG
      !person_in_charge_to TYPE BAPI0012_GEN-PERS_IN_CHRG
      !person_in_charge_user_from TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER
      !person_in_charge_user_to TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_cclist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.

  METHODS before_costcenter_createmultiple
    CHANGING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !language TYPE BAPI0015_10
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !testrun TYPE BAPI0012_GEN-TESTRUN
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.
  METHODS after_costcenter_createmultiple
    CHANGING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !language TYPE BAPI0015_10
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !testrun TYPE BAPI0012_GEN-TESTRUN
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.

  METHODS before_costcenter_changemultiple
    CHANGING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !language TYPE BAPI0015_10
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !reset_filled_fields TYPE BAPIFLAG-BAPIFLAG
      !testrun TYPE BAPI0012_GEN-TESTRUN
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.
  METHODS after_costcenter_changemultiple
    CHANGING
      !controllingarea TYPE BAPI0012_GEN-CO_AREA
      !language TYPE BAPI0015_10
      !master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE
      !reset_filled_fields TYPE BAPIFLAG-BAPIFLAG
      !testrun TYPE BAPI0012_GEN-TESTRUN
      !costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist
      !extensionin TYPE zif_zco_types=>tt_bapiparex
      !extensionout TYPE zif_zco_types=>tt_bapiparex
      !return TYPE zif_zco_types=>tt_bapiret2.

ENDINTERFACE.
