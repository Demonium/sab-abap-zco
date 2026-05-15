*"* ZCO — Cost Center (BUS0012) adapter. Generated (phase 2).
*"* Optional zif_zco_costcenter_exit runs before/after each FM call.
CLASS zcl_zco_costcenter DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zco_costcenter.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zco_costcenter_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zco_costcenter_exit.
ENDCLASS.

CLASS zcl_zco_costcenter IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zco_costcenter~costcenter_getdetail1.
    DATA l_controllingarea TYPE BAPI0012_GEN-CO_AREA.
    DATA l_costcenter TYPE BAPI0012_GEN-COSTCENTER.
    DATA l_keydate TYPE BAPI0012_GEN-SOME_DATE.
    DATA l_language TYPE BAPI0015_10.
    DATA l_master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE.
    DATA l_costcenterdetail TYPE BAPI0012_CCOUTPUTLIST.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_return TYPE zif_zco_types=>tt_bapiret2.
    l_controllingarea = controllingarea.
    l_costcenter = costcenter.
    l_keydate = keydate.
    l_language = language.
    l_master_data_inactive = master_data_inactive.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_costcenter_getdetail1( CHANGING
        controllingarea = l_controllingarea
        costcenter = l_costcenter
        keydate = l_keydate
        language = l_language
        master_data_inactive = l_master_data_inactive
        costcenterdetail = l_costcenterdetail
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_COSTCENTER_GETDETAIL1'
      EXPORTING
        CONTROLLINGAREA      = l_controllingarea
        COSTCENTER           = l_costcenter
        KEYDATE              = l_keydate
        LANGUAGE             = l_language
        MASTER_DATA_INACTIVE = l_master_data_inactive
      IMPORTING
        COSTCENTERDETAIL = l_costcenterdetail
      TABLES
        EXTENSIONIN  = l_extensionin
        EXTENSIONOUT = l_extensionout
        RETURN       = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_costcenter_getdetail1( CHANGING
        controllingarea = l_controllingarea
        costcenter = l_costcenter
        keydate = l_keydate
        language = l_language
        master_data_inactive = l_master_data_inactive
        costcenterdetail = l_costcenterdetail
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    costcenterdetail = l_costcenterdetail.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zco_costcenter~costcenter_getlist1.
    DATA l_business_area_from TYPE BAPI0012_GEN-BUS_AREA.
    DATA l_business_area_to TYPE BAPI0012_GEN-BUS_AREA.
    DATA l_companycode_from TYPE BAPI0012_GEN-COMP_CODE.
    DATA l_companycode_to TYPE BAPI0012_GEN-COMP_CODE.
    DATA l_controllingarea TYPE BAPI0012_GEN-CO_AREA.
    DATA l_costcentergroup TYPE BAPI0012_GEN-COST_CTR_GRP.
    DATA l_costcenter_from TYPE BAPI0012_GEN-COSTCENTER.
    DATA l_costcenter_to TYPE BAPI0012_GEN-COSTCENTER.
    DATA l_date_from TYPE BAPI0012_GEN-SOME_DATE.
    DATA l_date_to TYPE BAPI0012_GEN-SOME_DATE.
    DATA l_master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE.
    DATA l_person_in_charge_from TYPE BAPI0012_GEN-PERS_IN_CHRG.
    DATA l_person_in_charge_to TYPE BAPI0012_GEN-PERS_IN_CHRG.
    DATA l_person_in_charge_user_from TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER.
    DATA l_person_in_charge_user_to TYPE BAPI0012_GEN-PERSON_IN_CHARGE_USER.
    DATA l_costcenterlist TYPE zif_zco_types=>tt_bapi0012_cclist.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_return TYPE zif_zco_types=>tt_bapiret2.
    l_business_area_from = business_area_from.
    l_business_area_to = business_area_to.
    l_companycode_from = companycode_from.
    l_companycode_to = companycode_to.
    l_controllingarea = controllingarea.
    l_costcentergroup = costcentergroup.
    l_costcenter_from = costcenter_from.
    l_costcenter_to = costcenter_to.
    l_date_from = date_from.
    l_date_to = date_to.
    l_master_data_inactive = master_data_inactive.
    l_person_in_charge_from = person_in_charge_from.
    l_person_in_charge_to = person_in_charge_to.
    l_person_in_charge_user_from = person_in_charge_user_from.
    l_person_in_charge_user_to = person_in_charge_user_to.
    l_costcenterlist = costcenterlist.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_costcenter_getlist1( CHANGING
        business_area_from = l_business_area_from
        business_area_to = l_business_area_to
        companycode_from = l_companycode_from
        companycode_to = l_companycode_to
        controllingarea = l_controllingarea
        costcentergroup = l_costcentergroup
        costcenter_from = l_costcenter_from
        costcenter_to = l_costcenter_to
        date_from = l_date_from
        date_to = l_date_to
        master_data_inactive = l_master_data_inactive
        person_in_charge_from = l_person_in_charge_from
        person_in_charge_to = l_person_in_charge_to
        person_in_charge_user_from = l_person_in_charge_user_from
        person_in_charge_user_to = l_person_in_charge_user_to
        costcenterlist = l_costcenterlist
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_COSTCENTER_GETLIST1'
      EXPORTING
        BUSINESS_AREA_FROM         = l_business_area_from
        BUSINESS_AREA_TO           = l_business_area_to
        COMPANYCODE_FROM           = l_companycode_from
        COMPANYCODE_TO             = l_companycode_to
        CONTROLLINGAREA            = l_controllingarea
        COSTCENTERGROUP            = l_costcentergroup
        COSTCENTER_FROM            = l_costcenter_from
        COSTCENTER_TO              = l_costcenter_to
        DATE_FROM                  = l_date_from
        DATE_TO                    = l_date_to
        MASTER_DATA_INACTIVE       = l_master_data_inactive
        PERSON_IN_CHARGE_FROM      = l_person_in_charge_from
        PERSON_IN_CHARGE_TO        = l_person_in_charge_to
        PERSON_IN_CHARGE_USER_FROM = l_person_in_charge_user_from
        PERSON_IN_CHARGE_USER_TO   = l_person_in_charge_user_to
      TABLES
        COSTCENTERLIST = l_costcenterlist
        EXTENSIONIN    = l_extensionin
        EXTENSIONOUT   = l_extensionout
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_costcenter_getlist1( CHANGING
        business_area_from = l_business_area_from
        business_area_to = l_business_area_to
        companycode_from = l_companycode_from
        companycode_to = l_companycode_to
        controllingarea = l_controllingarea
        costcentergroup = l_costcentergroup
        costcenter_from = l_costcenter_from
        costcenter_to = l_costcenter_to
        date_from = l_date_from
        date_to = l_date_to
        master_data_inactive = l_master_data_inactive
        person_in_charge_from = l_person_in_charge_from
        person_in_charge_to = l_person_in_charge_to
        person_in_charge_user_from = l_person_in_charge_user_from
        person_in_charge_user_to = l_person_in_charge_user_to
        costcenterlist = l_costcenterlist
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    costcenterlist = l_costcenterlist.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zco_costcenter~costcenter_createmultiple.
    DATA l_controllingarea TYPE BAPI0012_GEN-CO_AREA.
    DATA l_language TYPE BAPI0015_10.
    DATA l_master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE.
    DATA l_testrun TYPE BAPI0012_GEN-TESTRUN.
    DATA l_costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_return TYPE zif_zco_types=>tt_bapiret2.
    l_controllingarea = controllingarea.
    l_language = language.
    l_master_data_inactive = master_data_inactive.
    l_testrun = testrun.
    l_costcenterlist = costcenterlist.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_costcenter_createmultiple( CHANGING
        controllingarea = l_controllingarea
        language = l_language
        master_data_inactive = l_master_data_inactive
        testrun = l_testrun
        costcenterlist = l_costcenterlist
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_COSTCENTER_CREATEMULTIPLE'
      EXPORTING
        CONTROLLINGAREA      = l_controllingarea
        LANGUAGE             = l_language
        MASTER_DATA_INACTIVE = l_master_data_inactive
        TESTRUN              = l_testrun
      TABLES
        COSTCENTERLIST = l_costcenterlist
        EXTENSIONIN    = l_extensionin
        EXTENSIONOUT   = l_extensionout
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_costcenter_createmultiple( CHANGING
        controllingarea = l_controllingarea
        language = l_language
        master_data_inactive = l_master_data_inactive
        testrun = l_testrun
        costcenterlist = l_costcenterlist
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    costcenterlist = l_costcenterlist.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zco_costcenter~costcenter_changemultiple.
    DATA l_controllingarea TYPE BAPI0012_GEN-CO_AREA.
    DATA l_language TYPE BAPI0015_10.
    DATA l_master_data_inactive TYPE BAPI0012_GEN-MASTER_DATA_INACTIVE.
    DATA l_reset_filled_fields TYPE BAPIFLAG-BAPIFLAG.
    DATA l_testrun TYPE BAPI0012_GEN-TESTRUN.
    DATA l_costcenterlist TYPE zif_zco_types=>tt_bapi0012_ccinputlist.
    DATA l_extensionin TYPE zif_zco_types=>tt_bapiparex.
    DATA l_extensionout TYPE zif_zco_types=>tt_bapiparex.
    DATA l_return TYPE zif_zco_types=>tt_bapiret2.
    l_controllingarea = controllingarea.
    l_language = language.
    l_master_data_inactive = master_data_inactive.
    l_reset_filled_fields = reset_filled_fields.
    l_testrun = testrun.
    l_costcenterlist = costcenterlist.
    l_extensionin = extensionin.
    l_extensionout = extensionout.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_costcenter_changemultiple( CHANGING
        controllingarea = l_controllingarea
        language = l_language
        master_data_inactive = l_master_data_inactive
        reset_filled_fields = l_reset_filled_fields
        testrun = l_testrun
        costcenterlist = l_costcenterlist
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_COSTCENTER_CHANGEMULTIPLE'
      EXPORTING
        CONTROLLINGAREA      = l_controllingarea
        LANGUAGE             = l_language
        MASTER_DATA_INACTIVE = l_master_data_inactive
        RESET_FILLED_FIELDS  = l_reset_filled_fields
        TESTRUN              = l_testrun
      TABLES
        COSTCENTERLIST = l_costcenterlist
        EXTENSIONIN    = l_extensionin
        EXTENSIONOUT   = l_extensionout
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_costcenter_changemultiple( CHANGING
        controllingarea = l_controllingarea
        language = l_language
        master_data_inactive = l_master_data_inactive
        reset_filled_fields = l_reset_filled_fields
        testrun = l_testrun
        costcenterlist = l_costcenterlist
        extensionin = l_extensionin
        extensionout = l_extensionout
        return = l_return ).
    ENDIF.

    costcenterlist = l_costcenterlist.
    extensionin = l_extensionin.
    extensionout = l_extensionout.
    return = l_return.
  ENDMETHOD.

ENDCLASS.
