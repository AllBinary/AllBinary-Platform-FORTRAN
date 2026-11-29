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
! package org.allbinary.logic.control.contraints.display.browser
module DisplayInBrowserContraintsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: DisplayInBrowserContraintsData
  end type

  character(len=:), allocatable, save :: DisplayInBrowserContraintsData_jcell_NAME
  logical, save :: DisplayInBrowserContraintsData_jset_NAME = .false.
  character(len=:), allocatable, save :: DisplayInBrowserContraintsData_jcell_FRAMEABLE
  logical, save :: DisplayInBrowserContraintsData_jset_FRAMEABLE = .false.
  character(len=:), allocatable, save :: DisplayInBrowserContraintsData_jcell_MOUNTABLE
  logical, save :: DisplayInBrowserContraintsData_jset_MOUNTABLE = .false.
  character(len=:), allocatable, save :: DisplayInBrowserContraintsData_jcell_QUICKFRAMEABLE
  logical, save :: DisplayInBrowserContraintsData_jset_QUICKFRAMEABLE = .false.
  character(len=:), allocatable, save :: DisplayInBrowserContraintsData_jcell_MOUNTABLELINK
  logical, save :: DisplayInBrowserContraintsData_jset_MOUNTABLELINK = .false.

contains

  function DisplayInBrowserContraintsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DisplayInBrowserContraintsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DisplayInBrowserContraintsData)
      jresult => object
    end select
  end function

  function DisplayInBrowserContraintsData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DisplayInBrowserContraintsData_jset_NAME) then
      DisplayInBrowserContraintsData_jset_NAME = .true.
      DisplayInBrowserContraintsData_jcell_NAME = 'DISPLAYBROWSERCONSTRAINTS_NAME'
    end if
    jresult = DisplayInBrowserContraintsData_jcell_NAME
  end function

  subroutine DisplayInBrowserContraintsData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DisplayInBrowserContraintsData_jset_NAME = .true.
    DisplayInBrowserContraintsData_jcell_NAME = jvalue
  end subroutine

  function DisplayInBrowserContraintsData_jstatic_FRAMEABLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DisplayInBrowserContraintsData_jset_FRAMEABLE) then
      DisplayInBrowserContraintsData_jset_FRAMEABLE = .true.
      DisplayInBrowserContraintsData_jcell_FRAMEABLE = 'DISPLAYBROWSERCONSTRAINTS_FRAMEABLE'
    end if
    jresult = DisplayInBrowserContraintsData_jcell_FRAMEABLE
  end function

  subroutine DisplayInBrowserContraintsData_jsetstatic_FRAMEABLE(jvalue)
    character(len=*), intent(in) :: jvalue
    DisplayInBrowserContraintsData_jset_FRAMEABLE = .true.
    DisplayInBrowserContraintsData_jcell_FRAMEABLE = jvalue
  end subroutine

  function DisplayInBrowserContraintsData_jstatic_MOUNTABLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DisplayInBrowserContraintsData_jset_MOUNTABLE) then
      DisplayInBrowserContraintsData_jset_MOUNTABLE = .true.
      DisplayInBrowserContraintsData_jcell_MOUNTABLE = 'DISPLAYBROWSERCONSTRAINTS_MOUNTABLE'
    end if
    jresult = DisplayInBrowserContraintsData_jcell_MOUNTABLE
  end function

  subroutine DisplayInBrowserContraintsData_jsetstatic_MOUNTABLE(jvalue)
    character(len=*), intent(in) :: jvalue
    DisplayInBrowserContraintsData_jset_MOUNTABLE = .true.
    DisplayInBrowserContraintsData_jcell_MOUNTABLE = jvalue
  end subroutine

  function DisplayInBrowserContraintsData_jstatic_QUICKFRAMEABLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DisplayInBrowserContraintsData_jset_QUICKFRAMEABLE) then
      DisplayInBrowserContraintsData_jset_QUICKFRAMEABLE = .true.
      DisplayInBrowserContraintsData_jcell_QUICKFRAMEABLE = 'DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE'
    end if
    jresult = DisplayInBrowserContraintsData_jcell_QUICKFRAMEABLE
  end function

  subroutine DisplayInBrowserContraintsData_jsetstatic_QUICKFRAMEABLE(jvalue)
    character(len=*), intent(in) :: jvalue
    DisplayInBrowserContraintsData_jset_QUICKFRAMEABLE = .true.
    DisplayInBrowserContraintsData_jcell_QUICKFRAMEABLE = jvalue
  end subroutine

  function DisplayInBrowserContraintsData_jstatic_MOUNTABLELINK() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DisplayInBrowserContraintsData_jset_MOUNTABLELINK) then
      DisplayInBrowserContraintsData_jset_MOUNTABLELINK = .true.
      DisplayInBrowserContraintsData_jcell_MOUNTABLELINK = 'DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK'
    end if
    jresult = DisplayInBrowserContraintsData_jcell_MOUNTABLELINK
  end function

  subroutine DisplayInBrowserContraintsData_jsetstatic_MOUNTABLELINK(jvalue)
    character(len=*), intent(in) :: jvalue
    DisplayInBrowserContraintsData_jset_MOUNTABLELINK = .true.
    DisplayInBrowserContraintsData_jcell_MOUNTABLELINK = jvalue
  end subroutine

  recursive function DisplayInBrowserContraintsData_jnew_0() result(this)
    class(DisplayInBrowserContraintsData), pointer :: this
    allocate(this)
    this%jclass = 'DisplayInBrowserContraintsData'
        continue
  end function
end module DisplayInBrowserContraintsData_m

