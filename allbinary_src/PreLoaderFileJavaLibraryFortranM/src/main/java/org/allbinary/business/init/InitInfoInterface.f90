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
! package org.allbinary.business.init
module InitInfoInterface_m
  use JR_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: InitInfoInterface
  contains
    procedure :: jm_isTesting_0 => InitInfoInterface_jm_isTesting_0
    procedure :: jm_getTesting_0 => InitInfoInterface_jm_getTesting_0
    procedure :: jm_getTestHtmlPath_0 => InitInfoInterface_jm_getTestHtmlPath_0
    procedure :: jm_getMainPath_0 => InitInfoInterface_jm_getMainPath_0
    procedure :: jm_setTesting_1 => InitInfoInterface_jm_setTesting_1
    procedure :: jm_setTestHtmlPath_1 => InitInfoInterface_jm_setTestHtmlPath_1
    procedure :: jm_setMainPath_1 => InitInfoInterface_jm_setMainPath_1
    procedure :: jm_isTestingValid_1 => InitInfoInterface_jm_isTestingValid_1
    procedure :: jm_isTestHtmlPathValid_1 => InitInfoInterface_jm_isTestHtmlPathValid_1
    procedure :: jm_isMainPathValid_1 => InitInfoInterface_jm_isMainPathValid_1
  end type


contains

  function InitInfoInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitInfoInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitInfoInterface)
      jresult => object
    end select
  end function

  function InitInfoInterface_jnew_0() result(this)
    class(InitInfoInterface), pointer :: this
    allocate(this)
    this%jclass = 'InitInfoInterface'
  end function

  recursive function InitInfoInterface_jm_isTesting_0(this) result(jresult)
    class(InitInfoInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.isTesting'
  end function

  recursive function InitInfoInterface_jm_getTesting_0(this) result(jresult)
    class(InitInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.getTesting'
  end function

  recursive function InitInfoInterface_jm_getTestHtmlPath_0(this) result(jresult)
    class(InitInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.getTestHtmlPath'
  end function

  recursive function InitInfoInterface_jm_getMainPath_0(this) result(jresult)
    class(InitInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.getMainPath'
  end function

  recursive subroutine InitInfoInterface_jm_setTesting_1(this, j_value)
    class(InitInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: InitInfoInterface.setTesting'
  end subroutine

  recursive subroutine InitInfoInterface_jm_setTestHtmlPath_1(this, j_value)
    class(InitInfoInterface), target :: this
    class(AbPath), target, optional :: j_value
    error stop 'AbstractMethodError: InitInfoInterface.setTestHtmlPath'
  end subroutine

  recursive subroutine InitInfoInterface_jm_setMainPath_1(this, j_value)
    class(InitInfoInterface), target :: this
    class(AbPath), target, optional :: j_value
    error stop 'AbstractMethodError: InitInfoInterface.setMainPath'
  end subroutine

  recursive function InitInfoInterface_jm_isTestingValid_1(this, j_testing) result(jresult)
    class(InitInfoInterface), target :: this
    character(len=*), intent(in) :: j_testing
    logical :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.isTestingValid'
  end function

  recursive function InitInfoInterface_jm_isTestHtmlPathValid_1(this, j_value) result(jresult)
    class(InitInfoInterface), target :: this
    class(AbPath), target, optional :: j_value
    logical :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.isTestHtmlPathValid'
  end function

  recursive function InitInfoInterface_jm_isMainPathValid_1(this, j_value) result(jresult)
    class(InitInfoInterface), target :: this
    class(AbPath), target, optional :: j_value
    logical :: jresult
    error stop 'AbstractMethodError: InitInfoInterface.isMainPathValid'
  end function
end module InitInfoInterface_m

