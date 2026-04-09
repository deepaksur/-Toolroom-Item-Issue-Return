CLASS lsc_ZCIT_TRH_I_22IT018 DEFINITION
  INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS finalize          REDEFINITION.
    METHODS check_before_save REDEFINITION.
    METHODS save              REDEFINITION.
    METHODS cleanup           REDEFINITION.
    METHODS cleanup_finalize  REDEFINITION.
ENDCLASS.

CLASS lsc_ZCIT_TRH_I_22IT018 IMPLEMENTATION.
  METHOD finalize.          ENDMETHOD.
  METHOD check_before_save. ENDMETHOD.
  METHOD cleanup_finalize.  ENDMETHOD.

  METHOD save.
    DATA(lo_util) = zcl_trul_22it018=>get_instance( ).

    lo_util->get_hdr_value( IMPORTING ex_hdr = DATA(ls_hdr) ).
    lo_util->get_itm_value( IMPORTING ex_itm = DATA(ls_itm) ).
    lo_util->get_hdr_del(   IMPORTING ex_hdr_keys = DATA(lt_hdel) ).
    lo_util->get_itm_del(   IMPORTING ex_itm_keys = DATA(lt_idel) ).
    lo_util->get_del_flags( IMPORTING ex_hdr_del = DATA(lv_hdr_del) ).

    " 1. Save / Update Header
    IF ls_hdr IS NOT INITIAL.
      MODIFY zcit_trh_22it018 FROM @ls_hdr.
    ENDIF.

    " 2. Save / Update Item
    IF ls_itm IS NOT INITIAL.
      MODIFY zcit_tri_22it018 FROM @ls_itm.
    ENDIF.

    " 3. Handle Deletions
    IF lv_hdr_del = abap_true.
      LOOP AT lt_hdel INTO DATA(ls_hk).
        DELETE FROM zcit_trh_22it018
          WHERE issuedocument = @ls_hk-issuedocument.
        DELETE FROM zcit_tri_22it018
          WHERE issuedocument = @ls_hk-issuedocument.
      ENDLOOP.
    ELSE.
      LOOP AT lt_hdel INTO DATA(ls_hk2).
        DELETE FROM zcit_trh_22it018
          WHERE issuedocument = @ls_hk2-issuedocument.
      ENDLOOP.
      LOOP AT lt_idel INTO DATA(ls_ik).
        DELETE FROM zcit_tri_22it018
          WHERE issuedocument = @ls_ik-issuedocument
            AND itemno        = @ls_ik-itemno.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
    zcl_trul_22it018=>get_instance( )->cleanup_buffer( ).
  ENDMETHOD.
ENDCLASS.
