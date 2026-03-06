@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Taxi Booking Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
define root view entity Z22AD039_I_BOOKING
  as select from z22ad039_bo_ok
//  association [0..1] to Z22AD039_I_DRIVER as _Driver on $projection.DriverId = _Driver.DriverId
{
  key booking_uuid       as BookingUuid,
      customer_name      as CustomerName,
      pickup_location    as PickupLocation,
      drop_location      as DropLocation,
      driver_id          as DriverId,
      vehicle_number     as VehicleNumber,
      status             as Status,
      booking_date       as BookingDate,
      //@Semantics.amount.currencyCode: 'Currency' -- Note: Add a currency field if needed
      fare_amount        as FareAmount,
      created_by         as CreatedBy,
      created_at         as CreatedAt,
      last_changed_by    as LastChangedBy,
      last_changed_at    as LastChangedAt,
      local_last_changed as LocalLastChanged
      
      /* Associations */
//      _Driver
}
