! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.game.layer.unit
module UnitWaypointStrings_m
  use JR_m
  use CommonLabels_m
  implicit none

  type, extends(JObject) :: UnitWaypointStrings
    character(len=:), allocatable :: f_PATHING
    character(len=:), allocatable :: f_WANDERING
    character(len=:), allocatable :: f_THINKING
    character(len=:), allocatable :: f_THINKING_ABOUT_TARGET
    character(len=:), allocatable :: f_TARGET
    character(len=:), allocatable :: f_KILL
    character(len=:), allocatable :: f_STOP
    character(len=:), allocatable :: f_WAYPOINT_DESTROYED_SHORT
    character(len=:), allocatable :: f_WAYPOINT_DESTROYED
    character(len=:), allocatable :: f_ALL_VISITED_SHORT
    character(len=:), allocatable :: f_ALL_VISITED
    character(len=:), allocatable :: f_ALREADY_THERE_SHORT
    character(len=:), allocatable :: f_ALREADY_THERE
    character(len=:), allocatable :: f_NEXT_PATH_NODE
    character(len=:), allocatable :: f__ALL_VISITED_SHORT
    character(len=:), allocatable :: f__ALREADY_THERE_SHORT
    character(len=:), allocatable :: f_VISITED_MOST_OF_THE_PATH
    character(len=:), allocatable :: f_RETURNING_AS_WAYPOINT_PATH_LIST
  end type

  class(UnitWaypointStrings), pointer, save :: UnitWaypointStrings_jcell_instance => null()
  logical, save :: UnitWaypointStrings_jset_instance = .false.

contains

  function UnitWaypointStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitWaypointStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitWaypointStrings)
      jresult => object
    end select
  end function

  function UnitWaypointStrings_jstatic_instance() result(jresult)
    class(UnitWaypointStrings), pointer :: jresult
    if (.not. UnitWaypointStrings_jset_instance) then
      UnitWaypointStrings_jset_instance = .true.
      UnitWaypointStrings_jcell_instance => UnitWaypointStrings_jnew_0()
    end if
    jresult => UnitWaypointStrings_jcell_instance
  end function

  subroutine UnitWaypointStrings_jsetstatic_instance(jvalue)
    class(UnitWaypointStrings), target, optional :: jvalue
    UnitWaypointStrings_jset_instance = .true.
    if (present(jvalue)) then
      UnitWaypointStrings_jcell_instance => jvalue
    else
      UnitWaypointStrings_jcell_instance => null()
    end if
  end subroutine

  function UnitWaypointStrings_jnew_0() result(this)
    class(UnitWaypointStrings), pointer :: this
    class(CommonLabels), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UnitWaypointStrings'
    this%f_PATHING = ''
    this%f_WANDERING = ''
    this%f_THINKING = ''
    this%f_THINKING_ABOUT_TARGET = ''
    this%f_TARGET = ''
    this%f_KILL = ''
    this%f_STOP = ''
    this%f_WAYPOINT_DESTROYED_SHORT = ''
    this%f_WAYPOINT_DESTROYED = ''
    this%f_ALL_VISITED_SHORT = ''
    this%f_ALL_VISITED = ''
    this%f_ALREADY_THERE_SHORT = ''
    this%f_ALREADY_THERE = ''
    this%f_NEXT_PATH_NODE = ''
    this%f__ALL_VISITED_SHORT = ''
    this%f__ALREADY_THERE_SHORT = ''
    this%f_VISITED_MOST_OF_THE_PATH = ''
    this%f_RETURNING_AS_WAYPOINT_PATH_LIST = ''
    this%f_PATHING = 'Pathing'
    this%f_WANDERING = 'Order?'
    this%f_THINKING = 'Thinking'
    this%f_THINKING_ABOUT_TARGET = 'Hmmm'
    this%f_TARGET = 'Target'
    this%f_KILL = 'Kill!'
    this%f_STOP = 'Stop'
    this%f_WAYPOINT_DESTROYED_SHORT = 'Uh Oh'
    this%f_WAYPOINT_DESTROYED = 'Waypoint Destroyed'
    this%f_ALL_VISITED_SHORT = 'Arrived'
    this%f_ALL_VISITED = 'All Visited'
    this%f_ALREADY_THERE_SHORT = 'Again?'
    this%f_ALREADY_THERE = 'Already There'
    jtemp1 => CommonLabels_jm_getInstance_0()
    this%f_NEXT_PATH_NODE = (jtemp1%f_NEXT // ' Path Node')
    this%f__ALL_VISITED_SHORT = ' Arrived'
    this%f__ALREADY_THERE_SHORT = ' Again?'
    this%f_VISITED_MOST_OF_THE_PATH = ' visited most of the path'
    this%f_RETURNING_AS_WAYPOINT_PATH_LIST = ' returning as waypointPathsList was runningWaypointPathList'
  end function

  recursive function UnitWaypointStrings_jm_getInstance_0() result(jresult)
    class(UnitWaypointStrings), pointer :: jresult
        jresult => UnitWaypointStrings_jstatic_instance()
        return
  end function
end module UnitWaypointStrings_m

