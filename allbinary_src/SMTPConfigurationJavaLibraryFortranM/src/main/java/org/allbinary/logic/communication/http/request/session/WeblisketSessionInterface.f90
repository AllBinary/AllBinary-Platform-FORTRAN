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
! package org.allbinary.logic.communication.http.request.session
module WeblisketSessionInterface_m
  use JR_m
  use OrderInterface_m
  use UserRole_m
  use Integer_m
  implicit none

  type, extends(JObject) :: WeblisketSessionInterface
  contains
    procedure :: jm_clear_0 => WeblisketSessionInterface_jm_clear_0
    procedure :: jm_getAttempts_0 => WeblisketSessionInterface_jm_getAttempts_0
    procedure :: jm_getAuthentication_0 => WeblisketSessionInterface_jm_getAuthentication_0
    procedure :: jm_getCreationTime_0 => WeblisketSessionInterface_jm_getCreationTime_0
    procedure :: jm_getId_0 => WeblisketSessionInterface_jm_getId_0
    procedure :: jm_getLastAccessedTime_0 => WeblisketSessionInterface_jm_getLastAccessedTime_0
    procedure :: jm_getOrder_0 => WeblisketSessionInterface_jm_getOrder_0
    procedure :: jm_getPassword_0 => WeblisketSessionInterface_jm_getPassword_0
    procedure :: jm_getPaymentMethod_0 => WeblisketSessionInterface_jm_getPaymentMethod_0
    procedure :: jm_getRole_0 => WeblisketSessionInterface_jm_getRole_0
    procedure :: jm_getStoreName_0 => WeblisketSessionInterface_jm_getStoreName_0
    procedure :: jm_getTimeout_0 => WeblisketSessionInterface_jm_getTimeout_0
    procedure :: jm_getUserName_0 => WeblisketSessionInterface_jm_getUserName_0
    procedure :: jm_getWebAppPath_0 => WeblisketSessionInterface_jm_getWebAppPath_0
    procedure :: jm_removeBasket_0 => WeblisketSessionInterface_jm_removeBasket_0
    procedure :: jm_setAttempts_1 => WeblisketSessionInterface_jm_setAttempts_1
    procedure :: jm_setAuthenticated_0 => WeblisketSessionInterface_jm_setAuthenticated_0
    procedure :: jm_setAuthenticated_1 => WeblisketSessionInterface_jm_setAuthenticated_1
    procedure :: jm_setPassword_1 => WeblisketSessionInterface_jm_setPassword_1
    procedure :: jm_setPaymentMethod_1 => WeblisketSessionInterface_jm_setPaymentMethod_1
    procedure :: jm_setRole_1 => WeblisketSessionInterface_jm_setRole_1
    procedure :: jm_setStoreName_1 => WeblisketSessionInterface_jm_setStoreName_1
    procedure :: jm_setTimeout_1 => WeblisketSessionInterface_jm_setTimeout_1
    procedure :: jm_setUserName_1 => WeblisketSessionInterface_jm_setUserName_1
  end type


contains

  function WeblisketSessionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WeblisketSessionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WeblisketSessionInterface)
      jresult => object
    end select
  end function

  function WeblisketSessionInterface_jnew_0() result(this)
    class(WeblisketSessionInterface), pointer :: this
    allocate(this)
    this%jclass = 'WeblisketSessionInterface'
  end function

  recursive subroutine WeblisketSessionInterface_jm_clear_0(this)
    class(WeblisketSessionInterface), target :: this
    error stop 'AbstractMethodError: WeblisketSessionInterface.clear'
  end subroutine

  recursive function WeblisketSessionInterface_jm_getAttempts_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getAttempts'
  end function

  recursive function WeblisketSessionInterface_jm_getAuthentication_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getAuthentication'
  end function

  recursive function WeblisketSessionInterface_jm_getCreationTime_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    integer(8) :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getCreationTime'
  end function

  recursive function WeblisketSessionInterface_jm_getId_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getId'
  end function

  recursive function WeblisketSessionInterface_jm_getLastAccessedTime_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    integer(8) :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getLastAccessedTime'
  end function

  recursive function WeblisketSessionInterface_jm_getOrder_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    class(OrderInterface), pointer :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getOrder'
  end function

  recursive function WeblisketSessionInterface_jm_getPassword_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getPassword'
  end function

  recursive function WeblisketSessionInterface_jm_getPaymentMethod_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getPaymentMethod'
  end function

  recursive function WeblisketSessionInterface_jm_getRole_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    class(UserRole), pointer :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getRole'
  end function

  recursive function WeblisketSessionInterface_jm_getStoreName_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getStoreName'
  end function

  recursive function WeblisketSessionInterface_jm_getTimeout_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getTimeout'
  end function

  recursive function WeblisketSessionInterface_jm_getUserName_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getUserName'
  end function

  recursive function WeblisketSessionInterface_jm_getWebAppPath_0(this) result(jresult)
    class(WeblisketSessionInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WeblisketSessionInterface.getWebAppPath'
  end function

  recursive subroutine WeblisketSessionInterface_jm_removeBasket_0(this)
    class(WeblisketSessionInterface), target :: this
    error stop 'AbstractMethodError: WeblisketSessionInterface.removeBasket'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setAttempts_1(this, j_value)
    class(WeblisketSessionInterface), target :: this
    integer(4), value :: j_value
    error stop 'AbstractMethodError: WeblisketSessionInterface.setAttempts'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setAuthenticated_0(this)
    class(WeblisketSessionInterface), target :: this
    error stop 'AbstractMethodError: WeblisketSessionInterface.setAuthenticated'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setAuthenticated_1(this, j_value)
    class(WeblisketSessionInterface), target :: this
    logical, value :: j_value
    error stop 'AbstractMethodError: WeblisketSessionInterface.setAuthenticated'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setPassword_1(this, j_password)
    class(WeblisketSessionInterface), target :: this
    character(len=*), intent(in) :: j_password
    error stop 'AbstractMethodError: WeblisketSessionInterface.setPassword'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setPaymentMethod_1(this, j_value)
    class(WeblisketSessionInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: WeblisketSessionInterface.setPaymentMethod'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setRole_1(this, j_aRole)
    class(WeblisketSessionInterface), target :: this
    class(UserRole), target, optional :: j_aRole
    error stop 'AbstractMethodError: WeblisketSessionInterface.setRole'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setStoreName_1(this, j_value)
    class(WeblisketSessionInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: WeblisketSessionInterface.setStoreName'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setTimeout_1(this, j_value)
    class(WeblisketSessionInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: WeblisketSessionInterface.setTimeout'
  end subroutine

  recursive subroutine WeblisketSessionInterface_jm_setUserName_1(this, j_userName)
    class(WeblisketSessionInterface), target :: this
    character(len=*), intent(in) :: j_userName
    error stop 'AbstractMethodError: WeblisketSessionInterface.setUserName'
  end subroutine
end module WeblisketSessionInterface_m

