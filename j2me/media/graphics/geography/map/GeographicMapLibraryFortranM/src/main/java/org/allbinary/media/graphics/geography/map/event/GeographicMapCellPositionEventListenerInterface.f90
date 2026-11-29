!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.media.graphics.geography.map.event
module GeographicMapCellPositionEventListenerInterface_m
  use JR_m
  use EventListenerInterface_m
  use GeographicMapCellPositionEvent_m
  implicit none

  type, extends(EventListenerInterface) :: GeographicMapCellPositionEventListenerInterface
  contains
    procedure :: jm_onGeographicMapCellPositionEvent_1 => GeographicMapCellPositionEventListenerInterface_jm_onG_f1679e53
    procedure :: jm_onRemoveGeographicMapCellPositionEvent_1 => GeographicMapCellPositionEventListenerInterface_jm_onR_06e5edb7
  end type


contains

  function GeographicMapCellPositionEventListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionEventListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionEventListenerInterface)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionEventListenerInterface_jnew_0() result(this)
    class(GeographicMapCellPositionEventListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionEventListenerInterface'
  end function

  recursive subroutine GeographicMapCellPositionEventListenerInterface_jm_onG_f1679e53(this, j_geographicMapCellPositionEvent)
    class(GeographicMapCellPositionEventListenerInterface), target :: this
    class(GeographicMapCellPositionEvent), target, optional :: j_geographicMapCellPositionEvent
    error stop 'AbstractMethodError: GeographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent'
  end subroutine

  recursive subroutine GeographicMapCellPositionEventListenerInterface_jm_onR_06e5edb7(this, j_geographicMapCellPositionEvent)
    class(GeographicMapCellPositionEventListenerInterface), target :: this
    class(GeographicMapCellPositionEvent), target, optional :: j_geographicMapCellPositionEvent
    error stop 'AbstractMethodError: GeographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent'
  end subroutine
end module GeographicMapCellPositionEventListenerInterface_m

