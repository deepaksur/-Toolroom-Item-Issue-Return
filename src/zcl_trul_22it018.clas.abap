CLASS zcl_trul_22it018 DEFINITION
  PUBLIC FINAL CREATE PRIVATE.

  PUBLIC SECTION.
    TYPES: BEGIN OF ty_issue_hdr,
             issuedocument TYPE ztris_order,
           END OF ty_issue_hdr,
           BEGIN OF ty_issue_itm,
             issuedocument TYPE ztris_order,
             itemno        TYPE int2,
           END OF ty_issue_itm.
    TYPES: tt_issue_hdr TYPE STANDARD TABLE OF ty_issue_hdr
                        WITH EMPTY KEY,
           tt_issue_itm TYPE STANDARD TABLE OF ty_issue_itm
                        WITH EMPTY KEY.

    CLASS-METHODS get_instance
      RETURNING VALUE(ro_instance) TYPE REF TO zcl_trul_22it018.

    METHODS:
      set_hdr_value
        IMPORTING im_hdr     TYPE zcit_trh_22it018
        EXPORTING ex_created TYPE abap_boolean,
      get_hdr_value
        EXPORTING ex_hdr TYPE zcit_trh_22it018,
      set_itm_value
        IMPORTING im_itm     TYPE zcit_tri_22it018
        EXPORTING ex_created TYPE abap_boolean,
      get_itm_value
        EXPORTING ex_itm TYPE zcit_tri_22it018,
      set_hdr_del
        IMPORTING im_hdr_key TYPE ty_issue_hdr,
      set_itm_del
        IMPORTING im_itm_key TYPE ty_issue_itm,
      get_hdr_del
        EXPORTING ex_hdr_keys TYPE tt_issue_hdr,
      get_itm_del
        EXPORTING ex_itm_keys TYPE tt_issue_itm,
      set_hdr_del_flag
        IMPORTING im_flag TYPE abap_boolean,
      get_del_flags
        EXPORTING ex_hdr_del TYPE abap_boolean,
      cleanup_buffer.

  PRIVATE SECTION.
    CLASS-DATA gs_hdr_buff     TYPE zcit_trh_22it018.
    CLASS-DATA gs_itm_buff     TYPE zcit_tri_22it018.
    CLASS-DATA gt_hdr_del_buff TYPE tt_issue_hdr.
    CLASS-DATA gt_itm_del_buff TYPE tt_issue_itm.
    CLASS-DATA gv_hdr_del_flag TYPE abap_boolean.
    CLASS-DATA mo_instance     TYPE REF TO zcl_trul_22it018.
ENDCLASS.

CLASS zcl_trul_22it018 IMPLEMENTATION.
  METHOD get_instance.
    IF mo_instance IS INITIAL.
      CREATE OBJECT mo_instance.
    ENDIF.
    ro_instance = mo_instance.
  ENDMETHOD.

  METHOD set_hdr_value.
    IF im_hdr-issuedocument IS NOT INITIAL.
      gs_hdr_buff = im_hdr.
      ex_created  = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD get_hdr_value.
    ex_hdr = gs_hdr_buff.
  ENDMETHOD.

  METHOD set_itm_value.
    IF im_itm IS NOT INITIAL.
      gs_itm_buff = im_itm.
      ex_created  = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD get_itm_value.
    ex_itm = gs_itm_buff.
  ENDMETHOD.

  METHOD set_hdr_del.
    APPEND im_hdr_key TO gt_hdr_del_buff.
  ENDMETHOD.

  METHOD set_itm_del.
    APPEND im_itm_key TO gt_itm_del_buff.
  ENDMETHOD.

  METHOD get_hdr_del.
    ex_hdr_keys = gt_hdr_del_buff.
  ENDMETHOD.

  METHOD get_itm_del.
    ex_itm_keys = gt_itm_del_buff.
  ENDMETHOD.

  METHOD set_hdr_del_flag.
    gv_hdr_del_flag = im_flag.
  ENDMETHOD.

  METHOD get_del_flags.
    ex_hdr_del = gv_hdr_del_flag.
  ENDMETHOD.

  METHOD cleanup_buffer.
    CLEAR: gs_hdr_buff, gs_itm_buff,
           gt_hdr_del_buff, gt_itm_del_buff,
           gv_hdr_del_flag.
  ENDMETHOD.
ENDCLASS.

