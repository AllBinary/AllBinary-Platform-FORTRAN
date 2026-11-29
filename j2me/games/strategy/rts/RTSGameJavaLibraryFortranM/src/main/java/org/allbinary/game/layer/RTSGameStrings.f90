! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer
module RTSGameStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: RTSGameStrings
    character(len=:), allocatable :: f_DRAG_TO_SPOT
    character(len=:), allocatable :: f_NOT_YOURS
    character(len=:), allocatable :: f_NEW_UNIT
    character(len=:), allocatable :: f_NEW_WAYPOINT
    character(len=:), allocatable :: f_BUILDING
    character(len=:), allocatable :: f_UPGRADE
    character(len=:), allocatable :: f_DOWNGRADE
    character(len=:), allocatable :: f_NO_MONEY
    character(len=:), allocatable :: f_SPOT_TAKEN
    character(len=:), allocatable :: f_BUILDING_COLLISION
    character(len=:), allocatable :: f_STRUCTURE_TO_CLOSE
    character(len=:), allocatable :: f_MAP_EDGE
    character(len=:), allocatable :: f_ROAD_COLLISION
    character(len=:), allocatable :: f_SELECT_BUILD_SPOT
    character(len=:), allocatable :: f_BUILD_ON_PATH
    character(len=:), allocatable :: f_DRAGGABLE
  end type

  class(RTSGameStrings), pointer, save :: RTSGameStrings_jcell_instance => null()
  logical, save :: RTSGameStrings_jset_instance = .false.

contains

  function RTSGameStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSGameStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSGameStrings)
      jresult => object
    end select
  end function

  function RTSGameStrings_jstatic_instance() result(jresult)
    class(RTSGameStrings), pointer :: jresult
    if (.not. RTSGameStrings_jset_instance) then
      RTSGameStrings_jset_instance = .true.
      RTSGameStrings_jcell_instance => RTSGameStrings_jnew_0()
    end if
    jresult => RTSGameStrings_jcell_instance
  end function

  subroutine RTSGameStrings_jsetstatic_instance(jvalue)
    class(RTSGameStrings), target, optional :: jvalue
    RTSGameStrings_jset_instance = .true.
    if (present(jvalue)) then
      RTSGameStrings_jcell_instance => jvalue
    else
      RTSGameStrings_jcell_instance => null()
    end if
  end subroutine

  function RTSGameStrings_jnew_0() result(this)
    class(RTSGameStrings), pointer :: this
    allocate(this)
    this%jclass = 'RTSGameStrings'
    this%f_DRAG_TO_SPOT = ''
    this%f_NOT_YOURS = ''
    this%f_NEW_UNIT = ''
    this%f_NEW_WAYPOINT = ''
    this%f_BUILDING = ''
    this%f_UPGRADE = ''
    this%f_DOWNGRADE = ''
    this%f_NO_MONEY = ''
    this%f_SPOT_TAKEN = ''
    this%f_BUILDING_COLLISION = ''
    this%f_STRUCTURE_TO_CLOSE = ''
    this%f_MAP_EDGE = ''
    this%f_ROAD_COLLISION = ''
    this%f_SELECT_BUILD_SPOT = ''
    this%f_BUILD_ON_PATH = ''
    this%f_DRAGGABLE = ''
    this%f_DRAG_TO_SPOT = 'Please Drag'
    this%f_NOT_YOURS = 'Not Yours'
    this%f_NEW_UNIT = 'New Unit'
    this%f_NEW_WAYPOINT = 'New Waypoint'
    this%f_BUILDING = 'Building'
    this%f_UPGRADE = 'Upgrading'
    this%f_DOWNGRADE = 'Downgrading'
    this%f_NO_MONEY = 'Not Enough Money'
    this%f_SPOT_TAKEN = 'Spot Taken'
    this%f_BUILDING_COLLISION = 'Building Collision'
    this%f_STRUCTURE_TO_CLOSE = 'Building To Close'
    this%f_MAP_EDGE = 'Map Edge'
    this%f_ROAD_COLLISION = 'Road Collision'
    this%f_SELECT_BUILD_SPOT = 'Select Build Spot'
    this%f_BUILD_ON_PATH = 'Not On Path'
    this%f_DRAGGABLE = 'Draggable'
  end function

  recursive function RTSGameStrings_jm_getInstance_0() result(jresult)
    class(RTSGameStrings), pointer :: jresult
        jresult => RTSGameStrings_jstatic_instance()
        return
  end function
end module RTSGameStrings_m

