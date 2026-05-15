*"* ZCO — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_co_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_co_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType CostCenter ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'CostCenter' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Costcenter' iv_abap_fieldname = 'COSTCENTER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ValidFrom' iv_abap_fieldname = 'VALID_FROM' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ValidTo' iv_abap_fieldname = 'VALID_TO' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PersonInCharge' iv_abap_fieldname = 'PERSON_IN_CHARGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Department' iv_abap_fieldname = 'DEPARTMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CostcenterType' iv_abap_fieldname = 'COSTCENTER_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CostctrHierGrp' iv_abap_fieldname = 'COSTCTR_HIER_GRP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BusArea' iv_abap_fieldname = 'BUS_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Currency' iv_abap_fieldname = 'CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CurrencyIso' iv_abap_fieldname = 'CURRENCY_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProfitCtr' iv_abap_fieldname = 'PROFIT_CTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RecordQuantity' iv_abap_fieldname = 'RECORD_QUANTITY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndActualPrimaryCosts' iv_abap_fieldname = 'LOCK_IND_ACTUAL_PRIMARY_COSTS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndPlanPrimaryCosts' iv_abap_fieldname = 'LOCK_IND_PLAN_PRIMARY_COSTS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndActSecondaryCosts' iv_abap_fieldname = 'LOCK_IND_ACT_SECONDARY_COSTS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndPlanSecondaryCosts' iv_abap_fieldname = 'LOCK_IND_PLAN_SECONDARY_COSTS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndActualRevenues' iv_abap_fieldname = 'LOCK_IND_ACTUAL_REVENUES' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndPlanRevenues' iv_abap_fieldname = 'LOCK_IND_PLAN_REVENUES' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndCommitmentUpdate' iv_abap_fieldname = 'LOCK_IND_COMMITMENT_UPDATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ConditionTableUsage' iv_abap_fieldname = 'CONDITION_TABLE_USAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Application' iv_abap_fieldname = 'APPLICATION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CstgSheet' iv_abap_fieldname = 'CSTG_SHEET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActyIndepTemplate' iv_abap_fieldname = 'ACTY_INDEP_TEMPLATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActyDepTemplate' iv_abap_fieldname = 'ACTY_DEP_TEMPLATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrTitle' iv_abap_fieldname = 'ADDR_TITLE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrName1' iv_abap_fieldname = 'ADDR_NAME1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrName2' iv_abap_fieldname = 'ADDR_NAME2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrName3' iv_abap_fieldname = 'ADDR_NAME3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrName4' iv_abap_fieldname = 'ADDR_NAME4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrStreet' iv_abap_fieldname = 'ADDR_STREET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrCity' iv_abap_fieldname = 'ADDR_CITY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrDistrict' iv_abap_fieldname = 'ADDR_DISTRICT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrCountry' iv_abap_fieldname = 'ADDR_COUNTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrCountryIso' iv_abap_fieldname = 'ADDR_COUNTRY_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrTaxjurcode' iv_abap_fieldname = 'ADDR_TAXJURCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrPoBox' iv_abap_fieldname = 'ADDR_PO_BOX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrPostlCode' iv_abap_fieldname = 'ADDR_POSTL_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrPobxPcd' iv_abap_fieldname = 'ADDR_POBX_PCD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AddrRegion' iv_abap_fieldname = 'ADDR_REGION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoLangu' iv_abap_fieldname = 'TELCO_LANGU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoLanguIso' iv_abap_fieldname = 'TELCO_LANGU_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoTelephone' iv_abap_fieldname = 'TELCO_TELEPHONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoTelephone2' iv_abap_fieldname = 'TELCO_TELEPHONE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoTelebox' iv_abap_fieldname = 'TELCO_TELEBOX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoTelex' iv_abap_fieldname = 'TELCO_TELEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoFaxNumber' iv_abap_fieldname = 'TELCO_FAX_NUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoTeletex' iv_abap_fieldname = 'TELCO_TELETEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoPrinter' iv_abap_fieldname = 'TELCO_PRINTER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TelcoDataLine' iv_abap_fieldname = 'TELCO_DATA_LINE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvVenture' iv_abap_fieldname = 'JV_VENTURE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvRecInd' iv_abap_fieldname = 'JV_REC_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvEquityTyp' iv_abap_fieldname = 'JV_EQUITY_TYP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvOtype' iv_abap_fieldname = 'JV_OTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvJibcl' iv_abap_fieldname = 'JV_JIBCL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'JvJibsa' iv_abap_fieldname = 'JV_JIBSA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name' iv_abap_fieldname = 'NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Descript' iv_abap_fieldname = 'DESCRIPT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncArea' iv_abap_fieldname = 'FUNC_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActState' iv_abap_fieldname = 'ACT_STATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncAreaLong' iv_abap_fieldname = 'FUNC_AREA_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActyDepTemplateAllocCc' iv_abap_fieldname = 'ACTY_DEP_TEMPLATE_ALLOC_CC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActyIndepTemplateAllocCc' iv_abap_fieldname = 'ACTY_INDEP_TEMPLATE_ALLOC_CC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PersonInChargeUser' iv_abap_fieldname = 'PERSON_IN_CHARGE_USER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Logsystem' iv_abap_fieldname = 'LOGSYSTEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActyDepTemplateSk' iv_abap_fieldname = 'ACTY_DEP_TEMPLATE_SK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActyIndepTemplateSk' iv_abap_fieldname = 'ACTY_INDEP_TEMPLATE_SK' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'CostCenterSet' iv_entity_type_name = 'CostCenter' ).

    " --- EntityType InternalOrder ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'InternalOrder' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Order' iv_abap_fieldname = 'ORDER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrderType' iv_abap_fieldname = 'ORDER_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OrderName' iv_abap_fieldname = 'ORDER_NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ExtOrdNo' iv_abap_fieldname = 'EXT_ORD_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ObjectNo' iv_abap_fieldname = 'OBJECT_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CoArea' iv_abap_fieldname = 'CO_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BusArea' iv_abap_fieldname = 'BUS_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plant' iv_abap_fieldname = 'PLANT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProfitCtr' iv_abap_fieldname = 'PROFIT_CTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Respcctr' iv_abap_fieldname = 'RESPCCTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WbsElem' iv_abap_fieldname = 'WBS_ELEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WbsElementExt' iv_abap_fieldname = 'WBS_ELEMENT_EXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RequestCctr' iv_abap_fieldname = 'REQUEST_CCTR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RequCompCode' iv_abap_fieldname = 'REQU_COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SalesOrd' iv_abap_fieldname = 'SALES_ORD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'SOrdItem' iv_abap_fieldname = 'S_ORD_ITEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Taxjurcode' iv_abap_fieldname = 'TAXJURCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CctrPosted' iv_abap_fieldname = 'CCTR_POSTED' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Currency' iv_abap_fieldname = 'CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CstgSheet' iv_abap_fieldname = 'CSTG_SHEET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OverheadKey' iv_abap_fieldname = 'OVERHEAD_KEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ResAnalKey' iv_abap_fieldname = 'RES_ANAL_KEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'InterestProf' iv_abap_fieldname = 'INTEREST_PROF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Applicant' iv_abap_fieldname = 'APPLICANT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ApplicantPhone' iv_abap_fieldname = 'APPLICANT_PHONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PersonResp' iv_abap_fieldname = 'PERSON_RESP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PersonRespPhone' iv_abap_fieldname = 'PERSON_RESP_PHONE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'EstimatedCosts' iv_abap_fieldname = 'ESTIMATED_COSTS' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ApplicationDate' iv_abap_fieldname = 'APPLICATION_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Department' iv_abap_fieldname = 'DEPARTMENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DateWorkBegins' iv_abap_fieldname = 'DATE_WORK_BEGINS' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DateWorkEnds' iv_abap_fieldname = 'DATE_WORK_ENDS' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'WorkPermit' iv_abap_fieldname = 'WORK_PERMIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ProcessingGroup' iv_abap_fieldname = 'PROCESSING_GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlnRelease' iv_abap_fieldname = 'PLN_RELEASE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlnCompletion' iv_abap_fieldname = 'PLN_COMPLETION' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlnClose' iv_abap_fieldname = 'PLN_CLOSE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RequestOrder' iv_abap_fieldname = 'REQUEST_ORDER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncArea' iv_abap_fieldname = 'FUNC_AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FuncAreaLong' iv_abap_fieldname = 'FUNC_AREA_LONG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'InChargeUser' iv_abap_fieldname = 'IN_CHARGE_USER' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'InternalOrderSet' iv_entity_type_name = 'InternalOrder' ).

    " --- EntityType ActivityType ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ActivityType' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Acttype' iv_abap_fieldname = 'ACTTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ValidFrom' iv_abap_fieldname = 'VALID_FROM' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ValidTo' iv_abap_fieldname = 'VALID_TO' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActUnit' iv_abap_fieldname = 'ACT_UNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActUnitIso' iv_abap_fieldname = 'ACT_UNIT_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CostcenterCat' iv_abap_fieldname = 'COSTCENTER_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActivityCat' iv_abap_fieldname = 'ACTIVITY_CAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AllocCostElem' iv_abap_fieldname = 'ALLOC_COST_ELEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PriceIndicator' iv_abap_fieldname = 'PRICE_INDICATOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AveragePriceInd' iv_abap_fieldname = 'AVERAGE_PRICE_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PredisFxdCost' iv_abap_fieldname = 'PREDIS_FXD_COST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ManualActQty' iv_abap_fieldname = 'MANUAL_ACT_QTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActCatActual' iv_abap_fieldname = 'ACT_CAT_ACTUAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActPriceInd' iv_abap_fieldname = 'ACT_PRICE_IND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LockIndicator' iv_abap_fieldname = 'LOCK_INDICATOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OutputUnit' iv_abap_fieldname = 'OUTPUT_UNIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OutputUnitIso' iv_abap_fieldname = 'OUTPUT_UNIT_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OutputFactor' iv_abap_fieldname = 'OUTPUT_FACTOR' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Name' iv_abap_fieldname = 'NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Descript' iv_abap_fieldname = 'DESCRIPT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ManualPlanQty' iv_abap_fieldname = 'MANUAL_PLAN_QTY' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ActivityTypeSet' iv_entity_type_name = 'ActivityType' ).

    " --- EntityType WbsElement ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'WbsElement' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'WbsElementSet' iv_entity_type_name = 'WbsElement' ).

    " --- FunctionImport CostCenterCreate (BAPI_COSTCENTER_CREATEMULTIPLE) ---
    lo_action = model->create_action( iv_action_name = 'CostCenterCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Controllingarea' iv_abap_fieldname = 'CONTROLLINGAREA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Language' iv_abap_fieldname = 'LANGUAGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'MasterDataInactive' iv_abap_fieldname = 'MASTER_DATA_INACTIVE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport CostCenterChange (BAPI_COSTCENTER_CHANGEMULTIPLE) ---
    lo_action = model->create_action( iv_action_name = 'CostCenterChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Controllingarea' iv_abap_fieldname = 'CONTROLLINGAREA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Language' iv_abap_fieldname = 'LANGUAGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'MasterDataInactive' iv_abap_fieldname = 'MASTER_DATA_INACTIVE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ResetFilledFields' iv_abap_fieldname = 'RESET_FILLED_FIELDS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport InternalOrderCreate (BAPI_INTERNALORDER_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'InternalOrderCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IMasterData' iv_abap_fieldname = 'I_MASTER_DATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'IMasterDatb' iv_abap_fieldname = 'I_MASTER_DATB' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

    " --- FunctionImport WbsCreate (BAPI_BUS2054_CREATE_MULTI) ---
    lo_action = model->create_action( iv_action_name = 'WbsCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IProjectDefinition' iv_abap_fieldname = 'I_PROJECT_DEFINITION' )->set_type_edm_string( ).

    " --- FunctionImport WbsChange (BAPI_BUS2054_CHANGE_MULTI) ---
    lo_action = model->create_action( iv_action_name = 'WbsChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IProjectDefinition' iv_abap_fieldname = 'I_PROJECT_DEFINITION' )->set_type_edm_string( ).

    " --- FunctionImport WbsDelete (BAPI_BUS2054_DELETE_MULTI) ---
    lo_action = model->create_action( iv_action_name = 'WbsDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'IProjectDefinition' iv_abap_fieldname = 'I_PROJECT_DEFINITION' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
