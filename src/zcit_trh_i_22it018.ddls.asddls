@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Toolroom Issue Root Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCIT_TRH_I_22IT018
  as select from zcit_trh_22it018
  composition [0..*] of ZCIT_TRI_I_22IT018 as _issueitem
{
  key issuedocument         as IssueDocument,
  issuedto                  as IssuedTo,
  department                as Department,
  issuedate                 as IssueDate,
  issuedby                  as IssuedBy,
  remarks                   as Remarks,
  status                    as Status,
  @Semantics.user.createdBy: true
  local_created_by          as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at          as LocalCreatedAt,
  @Semantics.user.lastChangedBy: true
  local_last_changed_by     as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at     as LocalLastChangedAt,
 
  /* Associations */
  _issueitem
}


