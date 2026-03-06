@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Driver Master Interface View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z22AD039_I_DRIVER
  as select from z22ad039_dri_ver
{
  key driver_id           as DriverId,
      driver_name         as DriverName,
      phone_number        as PhoneNumber,
      vehicle_number      as VehicleNumber,
      availability_status as AvailabilityStatus
}
