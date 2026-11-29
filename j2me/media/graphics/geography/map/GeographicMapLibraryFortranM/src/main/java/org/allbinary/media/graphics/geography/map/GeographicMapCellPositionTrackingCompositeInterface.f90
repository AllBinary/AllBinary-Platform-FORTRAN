! Generated Code Do Not Modify
! package org.allbinary.media.graphics.geography.map
module GeographicMapCellPositionTrackingCompositeInterface_m
  use JR_m
  use GeographicMapCellPositionTracking_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionTrackingCompositeInterface
  contains
    procedure :: jm_getGeographicMapCellPositionTracking_0 => GeographicMapCellPositionTrackingCompositeInterface_jm_7e38b638
  end type


contains

  function GeographicMapCellPositionTrackingCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionTrackingCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionTrackingCompositeInterface)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionTrackingCompositeInterface_jnew_0() result(this)
    class(GeographicMapCellPositionTrackingCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionTrackingCompositeInterface'
  end function

  recursive function GeographicMapCellPositionTrackingCompositeInterface_jm_7e38b638(this) result(jresult)
    class(GeographicMapCellPositionTrackingCompositeInterface), target :: this
    class(GeographicMapCellPositionTracking), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapCellPositionTrackingCompositeInterface.getGeographicMapCellPositionTracking'
  end function
end module GeographicMapCellPositionTrackingCompositeInterface_m

