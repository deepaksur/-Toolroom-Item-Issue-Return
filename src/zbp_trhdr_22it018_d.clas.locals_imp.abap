CLASS lhc_IssueHdr DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR IssueHdr
      RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR IssueHdr
      RESULT result.
    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE IssueHdr.
    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE IssueHdr.
    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE IssueHdr.
    METHODS read FOR READ
      IMPORTING keys FOR READ IssueHdr RESULT result.
    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK IssueHdr.
    METHODS rba_Issueitem FOR READ
      IMPORTING keys_rba FOR READ IssueHdr\_Issueitem
      FULL result_requested RESULT result LINK association_links.
    METHODS cba_Issueitem FOR MODIFY
      IMPORTING entities_cba FOR CREATE IssueHdr\_Issueitem.
ENDCLASS.

CLASS lhc_IssueHdr IMPLEMENTATION.
  METHOD get_instance_authorizations. ENDMETHOD.
  METHOD get_global_authorizations.   ENDMETHOD.
  METHOD lock.                         ENDMETHOD.

  METHOD create.
    DATA ls_hdr TYPE zcit_trh_22it018.
    LOOP AT entities INTO DATA(ls_ent).
      ls_hdr = CORRESPONDING #( ls_ent MAPPING FROM ENTITY ).
      IF ls_hdr-issuedocument IS NOT INITIAL.
        SELECT FROM zcit_trh_22it018 FIELDS issuedocument
          WHERE issuedocument = @ls_hdr-issuedocument
          INTO TABLE @DATA(lt_exist).
        IF sy-subrc NE 0.
          DATA(lo_util) = zcl_trul_22it018=>get_instance( ).
          lo_util->set_hdr_value(
            EXPORTING im_hdr = ls_hdr
            IMPORTING ex_created = DATA(lv_ok) ).
          IF lv_ok EQ abap_true.
            APPEND VALUE #( %cid = ls_ent-%cid
                            issuedocument = ls_hdr-issuedocument )
              TO mapped-issuehdr.
            APPEND VALUE #( %cid = ls_ent-%cid
                            issuedocument = ls_hdr-issuedocument
              %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
                number = '001' v1 = 'Issue Doc Created'
                severity = if_abap_behv_message=>severity-success ) )
              TO reported-issuehdr.
          ENDIF.
        ELSE.
          APPEND VALUE #( %cid = ls_ent-%cid
                          issuedocument = ls_hdr-issuedocument )
            TO failed-issuehdr.
          APPEND VALUE #( %cid = ls_ent-%cid
                          issuedocument = ls_hdr-issuedocument
            %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
              number = '002' v1 = 'Duplicate Issue Document'
              severity = if_abap_behv_message=>severity-error ) )
            TO reported-issuehdr.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    DATA ls_hdr TYPE zcit_trh_22it018.
    LOOP AT entities INTO DATA(ls_ent).
      ls_hdr = CORRESPONDING #( ls_ent MAPPING FROM ENTITY ).
      IF ls_hdr-issuedocument IS NOT INITIAL.
        SELECT FROM zcit_trh_22it018 FIELDS issuedocument
          WHERE issuedocument = @ls_hdr-issuedocument
          INTO TABLE @DATA(lt_exist).
        IF sy-subrc EQ 0.
          DATA(lo_util) = zcl_trul_22it018=>get_instance( ).
          lo_util->set_hdr_value(
            EXPORTING im_hdr = ls_hdr
            IMPORTING ex_created = DATA(lv_ok) ).
          IF lv_ok EQ abap_true.
            APPEND VALUE #( issuedocument = ls_hdr-issuedocument )
              TO mapped-issuehdr.
            APPEND VALUE #( %key = ls_ent-%key
              %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
                number = '001' v1 = 'Issue Doc Updated'
                severity = if_abap_behv_message=>severity-success ) )
              TO reported-issuehdr.
          ENDIF.
        ELSE.
          APPEND VALUE #( %cid = ls_ent-%cid_ref
                          issuedocument = ls_hdr-issuedocument )
            TO failed-issuehdr.
          APPEND VALUE #( %cid = ls_ent-%cid_ref
                          issuedocument = ls_hdr-issuedocument
            %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
              number = '003' v1 = 'Issue Document Not Found'
              severity = if_abap_behv_message=>severity-error ) )
            TO reported-issuehdr.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    DATA(lo_util) = zcl_trul_22it018=>get_instance( ).
    LOOP AT keys INTO DATA(ls_key).
      lo_util->set_hdr_del(
        im_hdr_key = VALUE #( issuedocument = ls_key-issuedocument ) ).
      lo_util->set_hdr_del_flag( im_flag = abap_true ).
      APPEND VALUE #( %cid = ls_key-%cid_ref
                      issuedocument = ls_key-issuedocument
        %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
          number = '001' v1 = 'Issue Doc Deleted'
          severity = if_abap_behv_message=>severity-success ) )
        TO reported-issuehdr.
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    LOOP AT keys INTO DATA(ls_key).
      SELECT SINGLE FROM zcit_trh_22it018 FIELDS *
        WHERE issuedocument = @ls_key-issuedocument
        INTO @DATA(ls_hdr).
      IF sy-subrc = 0.
        APPEND CORRESPONDING #( ls_hdr ) TO result.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD rba_Issueitem.
    LOOP AT keys_rba INTO DATA(ls_key).
      SELECT FROM zcit_tri_22it018 FIELDS *
        WHERE issuedocument = @ls_key-issuedocument
        INTO TABLE @DATA(lt_items).
      LOOP AT lt_items INTO DATA(ls_item).
        APPEND CORRESPONDING #( ls_item ) TO result.
        APPEND VALUE #(
          source-issuedocument = ls_key-issuedocument
          target-issuedocument = ls_item-issuedocument
          target-itemno        = ls_item-itemno )
          TO association_links.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD cba_Issueitem.
    DATA ls_itm TYPE zcit_tri_22it018.
    LOOP AT entities_cba INTO DATA(ls_cba).
      ls_itm = CORRESPONDING #( ls_cba-%target[ 1 ] ).
      IF ls_itm-issuedocument IS NOT INITIAL
         AND ls_itm-itemno IS NOT INITIAL.
        SELECT FROM zcit_tri_22it018 FIELDS itemno
          WHERE issuedocument = @ls_itm-issuedocument
            AND itemno = @ls_itm-itemno
          INTO TABLE @DATA(lt_exist).
        IF sy-subrc NE 0.
          DATA(lo_util) = zcl_trul_22it018=>get_instance( ).
          lo_util->set_itm_value(
            EXPORTING im_itm = ls_itm
            IMPORTING ex_created = DATA(lv_ok) ).
          IF lv_ok EQ abap_true.
            APPEND VALUE #( %cid = ls_cba-%target[ 1 ]-%cid
                            issuedocument = ls_itm-issuedocument
                            itemno        = ls_itm-itemno )
              TO mapped-issueitm.
            APPEND VALUE #( %cid = ls_cba-%target[ 1 ]-%cid
                            issuedocument = ls_itm-issuedocument
              %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
                number = '001' v1 = 'Tool Item Added'
                severity = if_abap_behv_message=>severity-success ) )
              TO reported-issueitm.
          ENDIF.
        ELSE.
          APPEND VALUE #( %cid = ls_cba-%target[ 1 ]-%cid
                          issuedocument = ls_itm-issuedocument
                          itemno        = ls_itm-itemno )
            TO failed-issueitm.
          APPEND VALUE #( %cid = ls_cba-%target[ 1 ]-%cid
                          issuedocument = ls_itm-issuedocument
            %msg = new_message( id = 'ZCIT_TR_MSG_22IT018'
              number = '002' v1 = 'Duplicate Tool Item'
              severity = if_abap_behv_message=>severity-error ) )
            TO reported-issueitm.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
