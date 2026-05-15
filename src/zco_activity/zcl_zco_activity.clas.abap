*"* ZCO — Activity Type (BUS0024) adapter. Generated (phase 2).
*"* Optional zif_zco_activity_exit runs before/after each FM call.
CLASS zcl_zco_activity DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zco_activity.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zco_activity_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zco_activity_exit.
ENDCLASS.

CLASS zcl_zco_activity IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zco_activity~activitytype_getdetail.
    DATA l_activitytype TYPE BAPI1031_GEN-ACTTYPE.
    DATA l_controllingarea TYPE BAPI1031_GEN-CO_AREA.
    DATA l_keydate TYPE BAPI1031_GEN-SOME_DATE.
    DATA l_language TYPE BAPI0015_10.
    DATA l_acttypedetail TYPE BAPI1031_ATOUTPUTLIST.
    DATA l_return TYPE zif_zco_types=>tt_bapiret2.
    l_activitytype = activitytype.
    l_controllingarea = controllingarea.
    l_keydate = keydate.
    l_language = language.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_activitytype_getdetail( CHANGING
        activitytype = l_activitytype
        controllingarea = l_controllingarea
        keydate = l_keydate
        language = l_language
        acttypedetail = l_acttypedetail
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACTIVITYTYPE_GETDETAIL'
      EXPORTING
        ACTIVITYTYPE    = l_activitytype
        CONTROLLINGAREA = l_controllingarea
        KEYDATE         = l_keydate
        LANGUAGE        = l_language
      IMPORTING
        ACTTYPEDETAIL = l_acttypedetail
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_activitytype_getdetail( CHANGING
        activitytype = l_activitytype
        controllingarea = l_controllingarea
        keydate = l_keydate
        language = l_language
        acttypedetail = l_acttypedetail
        return = l_return ).
    ENDIF.

    acttypedetail = l_acttypedetail.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zco_activity~activitytype_getlist.
    DATA l_activitytype TYPE BAPI1031_1-ACTTYPE.
    DATA l_activitytype_category TYPE BAPI1031_3-CATEGORY.
    DATA l_activitytype_category_to TYPE BAPI1031_3-CATEGORY.
    DATA l_activitytype_to TYPE BAPI1031_1-ACTTYPE.
    DATA l_activitytype_unit TYPE BAPI1031_3-ACT_UNIT.
    DATA l_activitytype_unit_to TYPE BAPI1031_3-ACT_UNIT.
    DATA l_allocation_costelement TYPE BAPI1031_3-COST_ELEM.
    DATA l_allocation_costelement_to TYPE BAPI1031_3-COST_ELEM.
    DATA l_controllingarea TYPE BAPI1031_1-CO_AREA.
    DATA l_controllingarea_to TYPE BAPI1031_1-CO_AREA.
    DATA l_date TYPE BAPI1031_3-DATE.
    DATA l_dateto TYPE BAPI1031_3-DATE.
    DATA l_price_indicator TYPE BAPI1031_3-PRICE_IND.
    DATA l_price_indicator_to TYPE BAPI1031_3-PRICE_IND.
    DATA l_searchstring TYPE BAPI1031_2-DESCRIPT.
    DATA l_return TYPE BAPIRETURN.
    DATA l_activitytype_list TYPE zif_zco_types=>tt_bapi1031_2.
    l_activitytype = activitytype.
    l_activitytype_category = activitytype_category.
    l_activitytype_category_to = activitytype_category_to.
    l_activitytype_to = activitytype_to.
    l_activitytype_unit = activitytype_unit.
    l_activitytype_unit_to = activitytype_unit_to.
    l_allocation_costelement = allocation_costelement.
    l_allocation_costelement_to = allocation_costelement_to.
    l_controllingarea = controllingarea.
    l_controllingarea_to = controllingarea_to.
    l_date = date.
    l_dateto = dateto.
    l_price_indicator = price_indicator.
    l_price_indicator_to = price_indicator_to.
    l_searchstring = searchstring.
    l_activitytype_list = activitytype_list.

    IF mo_exit IS BOUND.
      mo_exit->before_activitytype_getlist( CHANGING
        activitytype = l_activitytype
        activitytype_category = l_activitytype_category
        activitytype_category_to = l_activitytype_category_to
        activitytype_to = l_activitytype_to
        activitytype_unit = l_activitytype_unit
        activitytype_unit_to = l_activitytype_unit_to
        allocation_costelement = l_allocation_costelement
        allocation_costelement_to = l_allocation_costelement_to
        controllingarea = l_controllingarea
        controllingarea_to = l_controllingarea_to
        date = l_date
        dateto = l_dateto
        price_indicator = l_price_indicator
        price_indicator_to = l_price_indicator_to
        searchstring = l_searchstring
        return = l_return
        activitytype_list = l_activitytype_list ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACTIVITYTYPE_GETLIST'
      EXPORTING
        ACTIVITYTYPE              = l_activitytype
        ACTIVITYTYPE_CATEGORY     = l_activitytype_category
        ACTIVITYTYPE_CATEGORY_TO  = l_activitytype_category_to
        ACTIVITYTYPE_TO           = l_activitytype_to
        ACTIVITYTYPE_UNIT         = l_activitytype_unit
        ACTIVITYTYPE_UNIT_TO      = l_activitytype_unit_to
        ALLOCATION_COSTELEMENT    = l_allocation_costelement
        ALLOCATION_COSTELEMENT_TO = l_allocation_costelement_to
        CONTROLLINGAREA           = l_controllingarea
        CONTROLLINGAREA_TO        = l_controllingarea_to
        DATE                      = l_date
        DATETO                    = l_dateto
        PRICE_INDICATOR           = l_price_indicator
        PRICE_INDICATOR_TO        = l_price_indicator_to
        SEARCHSTRING              = l_searchstring
      IMPORTING
        RETURN = l_return
      TABLES
        ACTIVITYTYPE_LIST = l_activitytype_list.

    IF mo_exit IS BOUND.
      mo_exit->after_activitytype_getlist( CHANGING
        activitytype = l_activitytype
        activitytype_category = l_activitytype_category
        activitytype_category_to = l_activitytype_category_to
        activitytype_to = l_activitytype_to
        activitytype_unit = l_activitytype_unit
        activitytype_unit_to = l_activitytype_unit_to
        allocation_costelement = l_allocation_costelement
        allocation_costelement_to = l_allocation_costelement_to
        controllingarea = l_controllingarea
        controllingarea_to = l_controllingarea_to
        date = l_date
        dateto = l_dateto
        price_indicator = l_price_indicator
        price_indicator_to = l_price_indicator_to
        searchstring = l_searchstring
        return = l_return
        activitytype_list = l_activitytype_list ).
    ENDIF.

    return = l_return.
    activitytype_list = l_activitytype_list.
  ENDMETHOD.

ENDCLASS.
