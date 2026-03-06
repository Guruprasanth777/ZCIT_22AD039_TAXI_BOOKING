CLASS lhc_Booking DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Booking RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Booking RESULT result.

    METHODS assignDriver FOR MODIFY
      IMPORTING keys FOR ACTION Booking~assignDriver RESULT result.

    METHODS completeTrip FOR MODIFY
      IMPORTING keys FOR ACTION Booking~completeTrip RESULT result.

    METHODS startTrip FOR MODIFY
      IMPORTING keys FOR ACTION Booking~startTrip RESULT result.

    METHODS setInitialStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Booking~setInitialStatus.

ENDCLASS.

CLASS lhc_Booking IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

*  METHOD assignDriver.
*  ENDMETHOD.

*  METHOD completeTrip.
*  ENDMETHOD.

*  METHOD startTrip.
*  ENDMETHOD.

*  METHOD setInitialStatus.
*  ENDMETHOD.



  METHOD setInitialStatus.
    " Set status to 'Booked' upon creation [cite: 21]
    MODIFY ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'Booked' ) ).
  ENDMETHOD.

  METHOD assignDriver.
    " Update status to 'Driver Assigned' [cite: 22]
    MODIFY ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'Driver Assigned' ) ).

    " Read and return the result to the UI
    READ ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(bookings).
    result = VALUE #( FOR booking IN bookings ( %tky = booking-%tky %param = booking ) ).
  ENDMETHOD.

  METHOD startTrip.
    " Update status to 'Trip Started' [cite: 22]
    MODIFY ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'Trip Started' ) ).

    READ ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(bookings).
    result = VALUE #( FOR booking IN bookings ( %tky = booking-%tky %param = booking ) ).
  ENDMETHOD.

  METHOD completeTrip.
    " Update status to 'Completed' [cite: 23]
    MODIFY ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'Completed' ) ).

    READ ENTITIES OF Z22AD039_I_BOOKING IN LOCAL MODE
      ENTITY Booking ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(bookings).
    result = VALUE #( FOR booking IN bookings ( %tky = booking-%tky %param = booking ) ).
  ENDMETHOD.

ENDCLASS.
