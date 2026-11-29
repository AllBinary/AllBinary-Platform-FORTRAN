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
module GeographicMapCellPositionEventUtil_m
  use JR_m
  use CellPositionFactory_m
  use GeographicMapCellPositionTracking_m
  use GeographicMapCellPositionEvent_m
  use GeographicMapCellPositionEventHandler_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionEventUtil
    class(GeographicMapCellPositionEvent), pointer :: f_geographicMapCellPositionEvent => null()
    class(GeographicMapCellPositionEventHandler), pointer :: f_geographicMapCellPositionEventHandler => null()
  contains
    procedure :: jm_update_1 => GeographicMapCellPositionEventUtil_jm_update_1
    procedure :: jm_remove_1 => GeographicMapCellPositionEventUtil_jm_remove_1
  end type


contains

  function GeographicMapCellPositionEventUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionEventUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionEventUtil)
      jresult => object
    end select
  end function

  recursive function GeographicMapCellPositionEventUtil_jnew_1(j_anyType) result(this)
    class(JObject), target, optional :: j_anyType
    class(GeographicMapCellPositionEventUtil), pointer :: this
    class(CellPositionFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GeographicMapCellPositionEventUtil'
    
    this%f_geographicMapCellPositionEventHandler => GeographicMapCellPositionEventHandler_jm_getInstance_0()
        jtemp1 => CellPositionFactory_jm_getInstance_0()
        this%f_geographicMapCellPositionEvent => GeographicMapCellPositionEvent_jnew_2(j_anyType, jtemp1%f_NONE)
  end function

  recursive subroutine GeographicMapCellPositionEventUtil_jm_update_1(this, j_geographicMapCellPositionTracking)
    class(GeographicMapCellPositionEventUtil), target :: this
    class(GeographicMapCellPositionTracking), target, optional :: j_geographicMapCellPositionTracking
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_geographicMapCellPositionEvent%jm_setGeographicMapCellPosition_1(j_geographicMapCellPositionTracking%jm_getCurrentGeographicMapCellPosition_0())
        call this%f_geographicMapCellPositionEventHandler%jm_fireEvent_1(this%f_geographicMapCellPositionEvent)
  end subroutine

  recursive subroutine GeographicMapCellPositionEventUtil_jm_remove_1(this, j_geographicMapCellPositionTracking)
    class(GeographicMapCellPositionEventUtil), target :: this
    class(GeographicMapCellPositionTracking), target, optional :: j_geographicMapCellPositionTracking
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_geographicMapCellPositionEvent%jm_setGeographicMapCellPosition_1(j_geographicMapCellPositionTracking%jm_getCurrentGeographicMapCellPosition_0())
        call this%f_geographicMapCellPositionEventHandler%jm_fireRemoveEvent_1(this%f_geographicMapCellPositionEvent)
  end subroutine
end module GeographicMapCellPositionEventUtil_m

