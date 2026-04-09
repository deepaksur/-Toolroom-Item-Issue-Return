CLASS lhc_IssueItm DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE IssueItm.
    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE IssueItm.
    METHODS read FOR READ
      IMPORTING keys FOR READ IssueItm RESULT result.
    METHODS rba_Issueheader FOR READ
      IMPORTING keys_rba FOR READ IssueItm\_Issueheader
      FULL result_requested RESULT result LINK association_links.
ENDCLASS.

CLASS lhc_IssueItm IMPLEMENTATION.
  METHOD update.
    DATA ls_itm TYPE zcit_tri_22it018.
    LOOP AT entities INTO DATA(ls_ent).
      ls_itm = CORRESPONDING #( ls_ent MAPPING FROM ENTITY ).
      IF ls_itm-issuedocument IS NOT INITIAL.
        SELECT FROM zcit_tri_22it018 FIELDS itemno
          WHERE issuedocument = @ls_itm-issuedocument
            AND itemno = @ls_itm-itemno
          INTO TABLE @DATA(lt_exist).
        IF sy-subrc EQ 0.
          DATA(lo_util) = zcl_trul_22it018=>get_instance( ).
          lo_util->set_itm_value(
            EXPORTING im_itm = ls_itm
            IMPORTING ex_created = DATA(lv_ok) ).
          IF lv_ok EQ abap_true.
            APPEND VALUE #( issuedocument = ls_itm-issuedocument
                            itemno = ls_itm-itemno ) TO mapped-issueitm.
            APPEND VALUE #( %key = ls_ent-%key
              %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
                number = '001' v1 = 'Tool Item Updated'
                severity = if_abap_behv_message=>severity-success ) )
              TO reported-issueitm.
          ENDIF.
        ELSE.
          APPEND VALUE #( %cid = ls_ent-%cid_ref
                          issuedocument = ls_itm-issuedocument
                          itemno = ls_itm-itemno ) TO failed-issueitm.
          APPEND VALUE #( %cid = ls_ent-%cid_ref
                          issuedocument = ls_itm-issuedocument
            %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
              number = '003' v1 = 'Tool Item Not Found'
              severity = if_abap_behv_message=>severity-error ) )
            TO reported-issueitm.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    DATA(lo_util) = zcl_trul_22it018=>get_instance( ).
    LOOP AT keys INTO DATA(ls_key).
      lo_util->set_itm_del(
        im_itm_key = VALUE #( issuedocument = ls_key-issuedocument
                              itemno        = ls_key-itemno ) ).
      APPEND VALUE #( %cid = ls_key-%cid_ref
                      issuedocument = ls_key-issuedocument
                      itemno = ls_key-itemno
        %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
          number = '001' v1 = 'Tool Item Deleted'
          severity = if_abap_behv_message=>severity-success ) )
        TO reported-issueitm.
    ENDLOOP.
  ENDMETHOD.

  METHOD read.   ENDMETHOD.
  METHOD rba_Issueheader. ENDMETHOD.
ENDCLASS.
