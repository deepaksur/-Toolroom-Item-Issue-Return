@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Toolroom Issue Header Consumption View'
@Search.searchable: true
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCIT_TRH_C_22IT018
  provider contract transactional_query
  as projection on ZCIT_TRH_I_22IT018
{
  key IssueDocument,
  @Search.defaultSearchElement: true
  IssuedTo,
  Department,
  IssueDate,
  IssuedBy,
  Remarks,
  Status,
  LocalCreatedBy,
  LocalCreatedAt,
  LocalLastChangedBy,
  LocalLastChangedAt,
 
  /* Associations */
  _issueitem : redirected to composition child ZCIT_TRI_C_22IT018
}


