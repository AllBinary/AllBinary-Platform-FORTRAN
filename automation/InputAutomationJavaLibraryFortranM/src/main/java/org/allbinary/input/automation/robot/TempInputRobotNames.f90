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
! package org.allbinary.input.automation.robot
module TempInputRobotNames_m
  use JR_m
  implicit none

  type, extends(JObject) :: TempInputRobotNames
  end type

  character(len=:), allocatable, save :: TempInputRobotNames_jcell_LOW_NAME
  logical, save :: TempInputRobotNames_jset_LOW_NAME = .false.
  character(len=:), allocatable, save :: TempInputRobotNames_jcell_SYS_NAME
  logical, save :: TempInputRobotNames_jset_SYS_NAME = .false.
  character(len=:), allocatable, save :: TempInputRobotNames_jcell_DX_NAME
  logical, save :: TempInputRobotNames_jset_DX_NAME = .false.

contains

  function TempInputRobotNames_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TempInputRobotNames), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TempInputRobotNames)
      jresult => object
    end select
  end function

  function TempInputRobotNames_jstatic_LOW_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TempInputRobotNames_jset_LOW_NAME) then
      TempInputRobotNames_jset_LOW_NAME = .true.
      TempInputRobotNames_jcell_LOW_NAME = 'Low Level'
    end if
    jresult = TempInputRobotNames_jcell_LOW_NAME
  end function

  subroutine TempInputRobotNames_jsetstatic_LOW_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TempInputRobotNames_jset_LOW_NAME = .true.
    TempInputRobotNames_jcell_LOW_NAME = jvalue
  end subroutine

  function TempInputRobotNames_jstatic_SYS_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TempInputRobotNames_jset_SYS_NAME) then
      TempInputRobotNames_jset_SYS_NAME = .true.
      TempInputRobotNames_jcell_SYS_NAME = 'System Drivers'
    end if
    jresult = TempInputRobotNames_jcell_SYS_NAME
  end function

  subroutine TempInputRobotNames_jsetstatic_SYS_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TempInputRobotNames_jset_SYS_NAME = .true.
    TempInputRobotNames_jcell_SYS_NAME = jvalue
  end subroutine

  function TempInputRobotNames_jstatic_DX_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TempInputRobotNames_jset_DX_NAME) then
      TempInputRobotNames_jset_DX_NAME = .true.
      TempInputRobotNames_jcell_DX_NAME = 'DirectX'
    end if
    jresult = TempInputRobotNames_jcell_DX_NAME
  end function

  subroutine TempInputRobotNames_jsetstatic_DX_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TempInputRobotNames_jset_DX_NAME = .true.
    TempInputRobotNames_jcell_DX_NAME = jvalue
  end subroutine

  recursive function TempInputRobotNames_jnew_0() result(this)
    class(TempInputRobotNames), pointer :: this
    allocate(this)
    this%jclass = 'TempInputRobotNames'
        continue
  end function
end module TempInputRobotNames_m

