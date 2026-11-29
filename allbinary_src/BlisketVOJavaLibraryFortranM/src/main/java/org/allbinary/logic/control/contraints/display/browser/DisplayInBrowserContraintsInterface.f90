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
module DisplayInBrowserContraintsInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: DisplayInBrowserContraintsInterface
  contains
    procedure :: jm_isMountable_0 => DisplayInBrowserContraintsInterface_jm_isMountable_0
    procedure :: jm_isFrameable_0 => DisplayInBrowserContraintsInterface_jm_isFrameable_0
    procedure :: jm_isQuickFrameable_0 => DisplayInBrowserContraintsInterface_jm_isQuickFrameable_0
    procedure :: jm_setMountable_1 => DisplayInBrowserContraintsInterface_jm_setMountable_1
    procedure :: jm_setFrameable_1 => DisplayInBrowserContraintsInterface_jm_setFrameable_1
    procedure :: jm_setQuickFrameable_1 => DisplayInBrowserContraintsInterface_jm_setQuickFrameable_1
    procedure :: jm_setMountedLink_1 => DisplayInBrowserContraintsInterface_jm_setMountedLink_1
    procedure :: jm_getMountedLink_0 => DisplayInBrowserContraintsInterface_jm_getMountedLink_0
  end type


contains

  function DisplayInBrowserContraintsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DisplayInBrowserContraintsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DisplayInBrowserContraintsInterface)
      jresult => object
    end select
  end function

  function DisplayInBrowserContraintsInterface_jnew_0() result(this)
    class(DisplayInBrowserContraintsInterface), pointer :: this
    allocate(this)
    this%jclass = 'DisplayInBrowserContraintsInterface'
  end function

  recursive function DisplayInBrowserContraintsInterface_jm_isMountable_0(this) result(jresult)
    class(DisplayInBrowserContraintsInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.isMountable'
  end function

  recursive function DisplayInBrowserContraintsInterface_jm_isFrameable_0(this) result(jresult)
    class(DisplayInBrowserContraintsInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.isFrameable'
  end function

  recursive function DisplayInBrowserContraintsInterface_jm_isQuickFrameable_0(this) result(jresult)
    class(DisplayInBrowserContraintsInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.isQuickFrameable'
  end function

  recursive subroutine DisplayInBrowserContraintsInterface_jm_setMountable_1(this, j_canBeMounted)
    class(DisplayInBrowserContraintsInterface), target :: this
    logical, value :: j_canBeMounted
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.setMountable'
  end subroutine

  recursive subroutine DisplayInBrowserContraintsInterface_jm_setFrameable_1(this, j_canBeFramed)
    class(DisplayInBrowserContraintsInterface), target :: this
    logical, value :: j_canBeFramed
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.setFrameable'
  end subroutine

  recursive subroutine DisplayInBrowserContraintsInterface_jm_setQuickFrameable_1(this, j_canBeQuickFramed)
    class(DisplayInBrowserContraintsInterface), target :: this
    logical, value :: j_canBeQuickFramed
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.setQuickFrameable'
  end subroutine

  recursive subroutine DisplayInBrowserContraintsInterface_jm_setMountedLink_1(this, j_mountedLink)
    class(DisplayInBrowserContraintsInterface), target :: this
    character(len=*), intent(in) :: j_mountedLink
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.setMountedLink'
  end subroutine

  recursive function DisplayInBrowserContraintsInterface_jm_getMountedLink_0(this) result(jresult)
    class(DisplayInBrowserContraintsInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DisplayInBrowserContraintsInterface.getMountedLink'
  end function
end module DisplayInBrowserContraintsInterface_m

