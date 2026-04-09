@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Toolroom Issue Child Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}
define view entity ZCIT_TRI_I_22IT018
  as select from zcit_tri_22it018
  association to parent ZCIT_TRH_I_22IT018 as _issueHeader
    on $projection.IssueDocument = _issueHeader.IssueDocument
{
  key issuedocument         as IssueDocument,
  key itemno                as ItemNo,
  toolid                    as ToolId,
  tooldescription           as ToolDescription,
  @Semantics.quantity.unitOfMeasure: 'Qtyunit'
  quantity                  as Quantity,
  qtyunit                   as Qtyunit,
  returnbydate              as ReturnByDate,
  returneddate              as ReturnedDate,
  returnstatus              as ReturnStatus,
  @Semantics.user.createdBy: true
  local_created_by          as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at          as LocalCreatedAt,
  @Semantics.user.lastChangedBy: true
  local_last_changed_by     as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at     as LocalLastChangedAt,
 
  /* Associations */
  _issueHeader
}



