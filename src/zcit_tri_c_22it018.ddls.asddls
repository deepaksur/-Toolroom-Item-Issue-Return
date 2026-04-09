@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Toolroom Issue Item Consumption View'
@Search.searchable: true
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZCIT_TRI_C_22IT018
  as projection on ZCIT_TRI_I_22IT018
{
  key IssueDocument,
  key ItemNo,
  @Search.defaultSearchElement: true
  ToolId,
  ToolDescription,
  @Semantics.quantity.unitOfMeasure: 'Qtyunit'
  Quantity,
  Qtyunit,
  ReturnByDate,
  ReturnedDate,
  ReturnStatus,
  LocalCreatedBy,
  LocalCreatedAt,
  LocalLastChangedBy,
  LocalLastChangedAt,
 
  /* Associations */
  _issueHeader : redirected to parent ZCIT_TRH_C_22IT018
}


