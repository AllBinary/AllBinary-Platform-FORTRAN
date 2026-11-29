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
module WeblisketSession_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use UserData_m
  use Basket_m
  use Order_m
  use OrderInterface_m
  use PaymentGatewayData_m
  use UserRole_m
  use UserRoleB_m
  use UserRoleData_m
  use BooleanFactory_m
  use StringValidationUtil_m
  use GLOBALS2_m
  use Integer_m
  use WeblisketSessionInterface_m
  use WeblisketSessionData_m
  use BasicUserRole_m
  implicit none

  type, extends(WeblisketSessionInterface) :: WeblisketSession
    class(HttpSession), pointer :: f_session => null()
  contains
    procedure :: jm_getId_0 => WeblisketSession_jm_getId_0
    procedure :: jm_setPassword_1 => WeblisketSession_jm_setPassword_1
    procedure :: jm_setUserName_1 => WeblisketSession_jm_setUserName_1
    procedure :: jm_setPaymentMethod_1 => WeblisketSession_jm_setPaymentMethod_1
    procedure :: jm_setAuthenticated_0 => WeblisketSession_jm_setAuthenticated_0
    procedure :: jm_setRole_1 => WeblisketSession_jm_setRole_1
    procedure :: jm_setAttempts_1 => WeblisketSession_jm_setAttempts_1
    procedure :: jm_setTimeout_1 => WeblisketSession_jm_setTimeout_1
    procedure :: jm_setStoreName_1 => WeblisketSession_jm_setStoreName_1
    procedure :: jm_getWebAppPath_0 => WeblisketSession_jm_getWebAppPath_0
    procedure :: jm_getUserName_0 => WeblisketSession_jm_getUserName_0
    procedure :: jm_getPassword_0 => WeblisketSession_jm_getPassword_0
    procedure :: jm_getPaymentMethod_0 => WeblisketSession_jm_getPaymentMethod_0
    procedure :: jm_getAuthentication_0 => WeblisketSession_jm_getAuthentication_0
    procedure :: jm_getAttempts_0 => WeblisketSession_jm_getAttempts_0
    procedure :: jm_getTimeout_0 => WeblisketSession_jm_getTimeout_0
    procedure :: jm_getStoreName_0 => WeblisketSession_jm_getStoreName_0
    procedure :: jm_getRole_0 => WeblisketSession_jm_getRole_0
    procedure :: jm_getOrder_0 => WeblisketSession_jm_getOrder_0
    procedure :: jm_setAuthenticated_1 => WeblisketSession_jm_setAuthenticated_1
    procedure :: jm_clear_0 => WeblisketSession_jm_clear_0
    procedure :: jm_getCreationTime_0 => WeblisketSession_jm_getCreationTime_0
    procedure :: jm_getLastAccessedTime_0 => WeblisketSession_jm_getLastAccessedTime_0
    procedure :: jm_removeBasket_0 => WeblisketSession_jm_removeBasket_0
  end type


contains

  function WeblisketSession_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WeblisketSession), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WeblisketSession)
      jresult => object
    end select
  end function

  recursive function WeblisketSession_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(WeblisketSession), pointer :: this
    allocate(this)
    this%jclass = 'WeblisketSession'
    
        this => WeblisketSession_jnew_2b(j_hashMap, HttpServletRequest_jcast(j_pageContext%jm_getRequest_0()))
  end function

  recursive function WeblisketSession_jnew_2b(j_hashMap, j_httpServletRequest) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(WeblisketSession), pointer :: this
    class(HashMap), pointer :: j_propertiesHashMap
    class(HttpServletRequest), pointer :: j_request
    class(StoreFrontData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WeblisketSession'
    
        j_propertiesHashMap => j_hashMap
        j_request => j_httpServletRequest
        this%f_session => j_request%jm_getSession_1(.true.)
        if ((.not. associated(this%jm_getStoreName_0()))) then
            jtemp1 => StoreFrontData_jm_getInstance_0()
            call this%jm_setStoreName_1(JR_toString(j_propertiesHashMap%jm_get_1(jtemp1%f_NAME)))
        end if
  end function

  recursive function WeblisketSession_jm_getId_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_session%jm_getId_0()
        return
  end function

  recursive subroutine WeblisketSession_jm_setPassword_1(this, j_password)
    class(WeblisketSession), target :: this
    character(len=*), intent(in) :: j_password
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_session%jm_setAttribute_2(UserData_jstatic_PASSWORD(), j_password)
  end subroutine

  recursive subroutine WeblisketSession_jm_setUserName_1(this, j_userName)
    class(WeblisketSession), target :: this
    character(len=*), intent(in) :: j_userName
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_session%jm_setAttribute_2(UserData_jstatic_USERNAME(), j_userName)
  end subroutine

  recursive subroutine WeblisketSession_jm_setPaymentMethod_1(this, j_value)
    class(WeblisketSession), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71261 => PaymentGatewayData_jstatic_NAME())
        call this%f_session%jm_setAttribute_2(JR_toString(jstatic_N71261), j_value)
        end associate
  end subroutine

  recursive subroutine WeblisketSession_jm_setAuthenticated_0(this)
    class(WeblisketSession), target :: this
    class(BooleanFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => BooleanFactory_jm_getInstance_0()
        call this%f_session%jm_setAttribute_2(WeblisketSessionData_jstatic_AUTHENTICATED(), jtemp2%f_TRUE_STRING)
  end subroutine

  recursive subroutine WeblisketSession_jm_setRole_1(this, j_aRole)
    class(WeblisketSession), target :: this
    class(UserRole), target, optional :: j_aRole
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71455 => UserRoleData_jstatic_NAME())
        call this%f_session%jm_setAttribute_2(JR_toString(jstatic_N71455), j_aRole)
        end associate
  end subroutine

  recursive subroutine WeblisketSession_jm_setAttempts_1(this, j_value)
    class(WeblisketSession), target :: this
    integer(4), value :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_session%jm_setAttribute_2(WeblisketSessionData_jstatic_ATTEMPTS(), j_value)
  end subroutine

  recursive subroutine WeblisketSession_jm_setTimeout_1(this, j_value)
    class(WeblisketSession), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_session%jm_setAttribute_2(WeblisketSessionData_jstatic_TIMEOUT(), j_value)
  end subroutine

  recursive subroutine WeblisketSession_jm_setStoreName_1(this, j_value)
    class(WeblisketSession), target :: this
    character(len=*), intent(in) :: j_value
    class(StoreFrontData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StoreFrontData_jm_getInstance_0()
        call this%f_session%jm_setAttribute_2(jtemp3%f_NAME, j_value)
  end subroutine

  recursive function WeblisketSession_jm_getWebAppPath_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(GLOBALS2_jstatic_WEBAPPPATH()))
        return
  end function

  recursive function WeblisketSession_jm_getUserName_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(UserData_jstatic_USERNAME()))
        return
  end function

  recursive function WeblisketSession_jm_getPassword_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(UserData_jstatic_PASSWORD()))
        return
  end function

  recursive function WeblisketSession_jm_getPaymentMethod_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        associate (jstatic_N72106 => PaymentGatewayData_jstatic_NAME())
        jresult = JR_toString(this%f_session%jm_getAttribute_1(JR_toString(jstatic_N72106)))
        return
        end associate
  end function

  recursive function WeblisketSession_jm_getAuthentication_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(WeblisketSessionData_jstatic_AUTHENTICATED()))
        return
  end function

  recursive function WeblisketSession_jm_getAttempts_0(this) result(jresult)
    class(WeblisketSession), target :: this
    integer(4) :: jresult
        jresult = JR_unboxInt(this%f_session%jm_getAttribute_1(WeblisketSessionData_jstatic_ATTEMPTS()))
        return
  end function

  recursive function WeblisketSession_jm_getTimeout_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(WeblisketSessionData_jstatic_TIMEOUT()))
        return
  end function

  recursive function WeblisketSession_jm_getStoreName_0(this) result(jresult)
    class(WeblisketSession), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontData), pointer :: jtemp4
        jtemp4 => StoreFrontData_jm_getInstance_0()
        jresult = JR_toString(this%f_session%jm_getAttribute_1(jtemp4%f_NAME))
        return
  end function

  recursive function WeblisketSession_jm_getRole_0(this) result(jresult)
    class(WeblisketSession), target :: this
    class(UserRole), pointer :: jresult
    class(UserRole), pointer :: j_userRole
    class(BasicUserRole), pointer :: jtemp5
        associate (jstatic_N72550 => UserRoleData_jstatic_NAME())
        j_userRole => UserRole_jcast(this%f_session%jm_getAttribute_1(JR_toString(jstatic_N72550)))
        end associate
        if (associated(j_userRole)) then
            jtemp5 => j_userRole%jm_getBasicUserRole_0()
            jresult => UserRoleB_jm_getRole_1(jtemp5%jm_getRole_0())
            return
        else
            jresult => null()
            return
        end if
  end function

  recursive function WeblisketSession_jm_getOrder_0(this) result(jresult)
    class(WeblisketSession), target :: this
    class(OrderInterface), pointer :: jresult
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_basketName
    class(OrderInterface), pointer :: j_orderInterface
    class(StringValidationUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(this%jm_getStoreName_0())
        j_basketName = j_storeFrontInterface%jm_getBasketName_0()
        jtemp6 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp6%jm_isEmpty_1(j_basketName))) then
            j_orderInterface => OrderInterface_jcast(this%f_session%jm_getAttribute_1(j_basketName))
            if ((.not. associated(j_orderInterface))) then
                j_orderInterface => OrderInterface_jcast(Order_jnew_1(Basket_jnew_0()))
            end if
            call this%f_session%jm_setAttribute_2(j_basketName, j_orderInterface)
            jresult => j_orderInterface
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive subroutine WeblisketSession_jm_setAuthenticated_1(this, j_value)
    class(WeblisketSession), target :: this
    logical, value :: j_value
    class(BooleanFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => BooleanFactory_jm_getInstance_0()
        call this%f_session%jm_setAttribute_2(WeblisketSessionData_jstatic_AUTHENTICATED(), jtemp7%f_FALSE_STRING)
  end subroutine

  recursive subroutine WeblisketSession_jm_clear_0(this)
    class(WeblisketSession), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_session%jm_removeAttribute_1(WeblisketSessionData_jstatic_AUTHENTICATED())
        call this%f_session%jm_removeAttribute_1(WeblisketSessionData_jstatic_TIMEOUT())
        associate (jstatic_N73384 => UserRoleData_jstatic_NAME())
        call this%f_session%jm_removeAttribute_1(JR_toString(jstatic_N73384))
        end associate
        call this%f_session%jm_removeAttribute_1(UserData_jstatic_USERNAME())
  end subroutine

  recursive function WeblisketSession_jm_getCreationTime_0(this) result(jresult)
    class(WeblisketSession), target :: this
    integer(8) :: jresult
        jresult = this%f_session%jm_getCreationTime_0()
        return
  end function

  recursive function WeblisketSession_jm_getLastAccessedTime_0(this) result(jresult)
    class(WeblisketSession), target :: this
    integer(8) :: jresult
        jresult = this%f_session%jm_getLastAccessedTime_0()
        return
  end function

  recursive subroutine WeblisketSession_jm_removeBasket_0(this)
    class(WeblisketSession), target :: this
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_basketName
    class(StringValidationUtil), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(this%jm_getStoreName_0())
        j_basketName = j_storeFrontInterface%jm_getBasketName_0()
        jtemp8 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp8%jm_isEmpty_1(j_basketName))) then
            call this%f_session%jm_removeAttribute_1(j_basketName)
        end if
  end subroutine
end module WeblisketSession_m

