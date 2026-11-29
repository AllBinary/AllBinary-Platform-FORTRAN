! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media.graphics.geography.map.topview
module BasicTopViewGeographicMapStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicTopViewGeographicMapStrings
    character(len=:), allocatable :: f_DEFAULT
    character(len=:), allocatable :: f_OTHER
    character(len=:), allocatable :: f_WALL
    character(len=:), allocatable :: f_OFF_MAP
    character(len=:), allocatable :: f_FLOOR
    character(len=:), allocatable :: f_DOOR
    character(len=:), allocatable :: f_STAIRS_UP
    character(len=:), allocatable :: f_STAIRS_DOWN
  end type

  class(BasicTopViewGeographicMapStrings), pointer, save :: BasicTopViewGeographicMapStrings_jcell_instance => null()
  logical, save :: BasicTopViewGeographicMapStrings_jset_instance = .false.

contains

  function BasicTopViewGeographicMapStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTopViewGeographicMapStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTopViewGeographicMapStrings)
      jresult => object
    end select
  end function

  function BasicTopViewGeographicMapStrings_jstatic_instance() result(jresult)
    class(BasicTopViewGeographicMapStrings), pointer :: jresult
    if (.not. BasicTopViewGeographicMapStrings_jset_instance) then
      BasicTopViewGeographicMapStrings_jset_instance = .true.
      BasicTopViewGeographicMapStrings_jcell_instance => BasicTopViewGeographicMapStrings_jnew_0()
    end if
    jresult => BasicTopViewGeographicMapStrings_jcell_instance
  end function

  subroutine BasicTopViewGeographicMapStrings_jsetstatic_instance(jvalue)
    class(BasicTopViewGeographicMapStrings), target, optional :: jvalue
    BasicTopViewGeographicMapStrings_jset_instance = .true.
    if (present(jvalue)) then
      BasicTopViewGeographicMapStrings_jcell_instance => jvalue
    else
      BasicTopViewGeographicMapStrings_jcell_instance => null()
    end if
  end subroutine

  function BasicTopViewGeographicMapStrings_jnew_0() result(this)
    class(BasicTopViewGeographicMapStrings), pointer :: this
    allocate(this)
    this%jclass = 'BasicTopViewGeographicMapStrings'
    this%f_DEFAULT = ''
    this%f_OTHER = ''
    this%f_WALL = ''
    this%f_OFF_MAP = ''
    this%f_FLOOR = ''
    this%f_DOOR = ''
    this%f_STAIRS_UP = ''
    this%f_STAIRS_DOWN = ''
    this%f_DEFAULT = 'Default'
    this%f_OTHER = 'Other'
    this%f_WALL = 'Wall'
    this%f_OFF_MAP = 'OffMap'
    this%f_FLOOR = 'Floor'
    this%f_DOOR = 'Door'
    this%f_STAIRS_UP = 'StairsUp'
    this%f_STAIRS_DOWN = 'StairsDown'
  end function

  recursive function BasicTopViewGeographicMapStrings_jm_getInstance_0() result(jresult)
    class(BasicTopViewGeographicMapStrings), pointer :: jresult
        jresult => BasicTopViewGeographicMapStrings_jstatic_instance()
        return
  end function
end module BasicTopViewGeographicMapStrings_m

