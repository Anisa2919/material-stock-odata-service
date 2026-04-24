@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Stock CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MATERAILSTOCKS
  as select from zddic_mat_stock
{
  key material,
  key plant,
  key storageloc,
      base_uom,
      quantity

}
