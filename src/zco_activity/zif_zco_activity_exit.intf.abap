*"* ZCO — Activity Type (BUS0024) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zco_activity constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zco_activity_exit PUBLIC.

  METHODS before_activitytype_getdetail
    CHANGING
      !activitytype TYPE BAPI1031_GEN-ACTTYPE
      !controllingarea TYPE BAPI1031_GEN-CO_AREA
      !keydate TYPE BAPI1031_GEN-SOME_DATE
      !language TYPE BAPI0015_10
      !acttypedetail TYPE BAPI1031_ATOUTPUTLIST
      !return TYPE zif_zco_types=>tt_bapiret2.
  METHODS after_activitytype_getdetail
    CHANGING
      !activitytype TYPE BAPI1031_GEN-ACTTYPE
      !controllingarea TYPE BAPI1031_GEN-CO_AREA
      !keydate TYPE BAPI1031_GEN-SOME_DATE
      !language TYPE BAPI0015_10
      !acttypedetail TYPE BAPI1031_ATOUTPUTLIST
      !return TYPE zif_zco_types=>tt_bapiret2.

  METHODS before_activitytype_getlist
    CHANGING
      !activitytype TYPE BAPI1031_1-ACTTYPE
      !activitytype_category TYPE BAPI1031_3-CATEGORY
      !activitytype_category_to TYPE BAPI1031_3-CATEGORY
      !activitytype_to TYPE BAPI1031_1-ACTTYPE
      !activitytype_unit TYPE BAPI1031_3-ACT_UNIT
      !activitytype_unit_to TYPE BAPI1031_3-ACT_UNIT
      !allocation_costelement TYPE BAPI1031_3-COST_ELEM
      !allocation_costelement_to TYPE BAPI1031_3-COST_ELEM
      !controllingarea TYPE BAPI1031_1-CO_AREA
      !controllingarea_to TYPE BAPI1031_1-CO_AREA
      !date TYPE BAPI1031_3-DATE
      !dateto TYPE BAPI1031_3-DATE
      !price_indicator TYPE BAPI1031_3-PRICE_IND
      !price_indicator_to TYPE BAPI1031_3-PRICE_IND
      !searchstring TYPE BAPI1031_2-DESCRIPT
      !return TYPE BAPIRETURN
      !activitytype_list TYPE zif_zco_types=>tt_bapi1031_2.
  METHODS after_activitytype_getlist
    CHANGING
      !activitytype TYPE BAPI1031_1-ACTTYPE
      !activitytype_category TYPE BAPI1031_3-CATEGORY
      !activitytype_category_to TYPE BAPI1031_3-CATEGORY
      !activitytype_to TYPE BAPI1031_1-ACTTYPE
      !activitytype_unit TYPE BAPI1031_3-ACT_UNIT
      !activitytype_unit_to TYPE BAPI1031_3-ACT_UNIT
      !allocation_costelement TYPE BAPI1031_3-COST_ELEM
      !allocation_costelement_to TYPE BAPI1031_3-COST_ELEM
      !controllingarea TYPE BAPI1031_1-CO_AREA
      !controllingarea_to TYPE BAPI1031_1-CO_AREA
      !date TYPE BAPI1031_3-DATE
      !dateto TYPE BAPI1031_3-DATE
      !price_indicator TYPE BAPI1031_3-PRICE_IND
      !price_indicator_to TYPE BAPI1031_3-PRICE_IND
      !searchstring TYPE BAPI1031_2-DESCRIPT
      !return TYPE BAPIRETURN
      !activitytype_list TYPE zif_zco_types=>tt_bapi1031_2.

ENDINTERFACE.
