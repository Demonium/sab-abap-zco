*"* ZCO — Activity Type (BUS0024) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zco_activity PUBLIC.

  "! Wraps BAPI_ACTIVITYTYPE_GETDETAIL.
  METHODS activitytype_getdetail
    IMPORTING
      !activitytype TYPE BAPI1031_GEN-ACTTYPE
      !controllingarea TYPE BAPI1031_GEN-CO_AREA
      !keydate TYPE BAPI1031_GEN-SOME_DATE OPTIONAL
      !language TYPE BAPI0015_10 OPTIONAL
    EXPORTING
      !acttypedetail TYPE BAPI1031_ATOUTPUTLIST
    CHANGING
      !return TYPE zif_zco_types=>tt_bapiret2
    RAISING zcx_zco_error.

  "! Wraps BAPI_ACTIVITYTYPE_GETLIST.
  METHODS activitytype_getlist
    IMPORTING
      !activitytype TYPE BAPI1031_1-ACTTYPE OPTIONAL
      !activitytype_category TYPE BAPI1031_3-CATEGORY OPTIONAL
      !activitytype_category_to TYPE BAPI1031_3-CATEGORY OPTIONAL
      !activitytype_to TYPE BAPI1031_1-ACTTYPE OPTIONAL
      !activitytype_unit TYPE BAPI1031_3-ACT_UNIT OPTIONAL
      !activitytype_unit_to TYPE BAPI1031_3-ACT_UNIT OPTIONAL
      !allocation_costelement TYPE BAPI1031_3-COST_ELEM OPTIONAL
      !allocation_costelement_to TYPE BAPI1031_3-COST_ELEM OPTIONAL
      !controllingarea TYPE BAPI1031_1-CO_AREA OPTIONAL
      !controllingarea_to TYPE BAPI1031_1-CO_AREA OPTIONAL
      !date TYPE BAPI1031_3-DATE OPTIONAL
      !dateto TYPE BAPI1031_3-DATE OPTIONAL
      !price_indicator TYPE BAPI1031_3-PRICE_IND OPTIONAL
      !price_indicator_to TYPE BAPI1031_3-PRICE_IND OPTIONAL
      !searchstring TYPE BAPI1031_2-DESCRIPT OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !activitytype_list TYPE zif_zco_types=>tt_bapi1031_2
    RAISING zcx_zco_error.

ENDINTERFACE.
