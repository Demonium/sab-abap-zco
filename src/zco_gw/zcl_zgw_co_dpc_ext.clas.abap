*"* ZCO — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zco_<area>) and calls its port method.
CLASS zcl_zgw_co_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_co_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_activity TYPE REF TO zcl_zco_activity.
    DATA lo_costcenter TYPE REF TO zcl_zco_costcenter.
    DATA lo_internalorder TYPE REF TO zcl_zco_internalorder.
    DATA lo_wbs TYPE REF TO zcl_zco_wbs.
    CASE iv_entity_set_name.
      WHEN 'CostCenterSet'.
        CREATE OBJECT lo_costcenter.
        " assistance class: zcl_zco_costcenter ; read FM: BAPI_COSTCENTER_GETDETAIL1
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_costcenter->zif_zco_costcenter~costcenter_getdetail1( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'InternalOrderSet'.
        CREATE OBJECT lo_internalorder.
        " assistance class: zcl_zco_internalorder ; read FM: BAPI_INTERNALORDER_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_internalorder->zif_zco_internalorder~internalorder_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ActivityTypeSet'.
        CREATE OBJECT lo_activity.
        " assistance class: zcl_zco_activity ; read FM: BAPI_ACTIVITYTYPE_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_activity->zif_zco_activity~activitytype_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'WbsElementSet'.
        CREATE OBJECT lo_wbs.
        " assistance class: zcl_zco_wbs ; read FM: BAPI_BUS2054_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_wbs->zif_zco_wbs~bus2054_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_costcenter TYPE REF TO zcl_zco_costcenter.
    DATA lo_internalorder TYPE REF TO zcl_zco_internalorder.
    DATA lo_wbs TYPE REF TO zcl_zco_wbs.
    CASE iv_action_name.
      WHEN 'CostCenterCreate'.
        CREATE OBJECT lo_costcenter.
        " assistance class: zcl_zco_costcenter ; write FM: BAPI_COSTCENTER_CREATEMULTIPLE
        " TODO bind it_parameter -> adapter params
        " lo_costcenter->zif_zco_costcenter~costcenter_createmultiple( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'CostCenterChange'.
        CREATE OBJECT lo_costcenter.
        " assistance class: zcl_zco_costcenter ; write FM: BAPI_COSTCENTER_CHANGEMULTIPLE
        " TODO bind it_parameter -> adapter params
        " lo_costcenter->zif_zco_costcenter~costcenter_changemultiple( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'InternalOrderCreate'.
        CREATE OBJECT lo_internalorder.
        " assistance class: zcl_zco_internalorder ; write FM: BAPI_INTERNALORDER_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_internalorder->zif_zco_internalorder~internalorder_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'WbsCreate'.
        CREATE OBJECT lo_wbs.
        " assistance class: zcl_zco_wbs ; write FM: BAPI_BUS2054_CREATE_MULTI
        " TODO bind it_parameter -> adapter params
        " lo_wbs->zif_zco_wbs~bus2054_create_multi( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'WbsChange'.
        CREATE OBJECT lo_wbs.
        " assistance class: zcl_zco_wbs ; write FM: BAPI_BUS2054_CHANGE_MULTI
        " TODO bind it_parameter -> adapter params
        " lo_wbs->zif_zco_wbs~bus2054_change_multi( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'WbsDelete'.
        CREATE OBJECT lo_wbs.
        " assistance class: zcl_zco_wbs ; write FM: BAPI_BUS2054_DELETE_MULTI
        " TODO bind it_parameter -> adapter params
        " lo_wbs->zif_zco_wbs~bus2054_delete_multi( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
