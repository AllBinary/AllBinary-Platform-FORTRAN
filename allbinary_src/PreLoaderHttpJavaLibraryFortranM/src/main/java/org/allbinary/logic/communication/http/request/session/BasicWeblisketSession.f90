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
module BasicWeblisketSession_m
  use JR_m
  use StoreFrontData_m
  use UserData_m
  use PaymentGatewayData_m
  use BasicUserRole_m
  use BasicUserRoleData_m
  use BooleanFactory_m
  use GLOBALS2_m
  use Integer_m
  use WeblisketSessionData_m
  implicit none

  type, extends(JObject) :: BasicWeblisketSession
    class(HttpSession), pointer :: f_session => null()
    class(PageContext), pointer :: f_pageContext => null()
  contains
    procedure :: jm_setRole_1 => BasicWeblisketSession_jm_setRole_1
    procedure :: jm_getRole_0 => BasicWeblisketSession_jm_getRole_0
    procedure :: jm_setPassword_1 => BasicWeblisketSession_jm_setPassword_1
    procedure :: jm_setUserName_1 => BasicWeblisketSession_jm_setUserName_1
    procedure :: jm_setPaymentMethod_1 => BasicWeblisketSession_jm_setPaymentMethod_1
    procedure :: jm_setAuthenticated_0 => BasicWeblisketSession_jm_setAuthenticated_0
    procedure :: jm_setAttempts_1 => BasicWeblisketSession_jm_setAttempts_1
    procedure :: jm_setTimeout_1 => BasicWeblisketSession_jm_setTimeout_1
    procedure :: jm_setStoreName_1 => BasicWeblisketSession_jm_setStoreName_1
    procedure :: jm_getWebAppPath_0 => BasicWeblisketSession_jm_getWebAppPath_0
    procedure :: jm_getUserName_0 => BasicWeblisketSession_jm_getUserName_0
    procedure :: jm_getPassword_0 => BasicWeblisketSession_jm_getPassword_0
    procedure :: jm_getPaymentMethod_0 => BasicWeblisketSession_jm_getPaymentMethod_0
    procedure :: jm_getAuthentication_0 => BasicWeblisketSession_jm_getAuthentication_0
    procedure :: jm_getAttempts_0 => BasicWeblisketSession_jm_getAttempts_0
    procedure :: jm_getTimeout_0 => BasicWeblisketSession_jm_getTimeout_0
    procedure :: jm_getStoreName_0 => BasicWeblisketSession_jm_getStoreName_0
    procedure :: jm_setAuthenticated_1 => BasicWeblisketSession_jm_setAuthenticated_1
    procedure :: jm_clear_0 => BasicWeblisketSession_jm_clear_0
    procedure :: jm_getCreationTime_0 => BasicWeblisketSession_jm_getCreationTime_0
    procedure :: jm_getLastAccessedTime_0 => BasicWeblisketSession_jm_getLastAccessedTime_0
  end type


contains

  function BasicWeblisketSession_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicWeblisketSession), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicWeblisketSession)
      jresult => object
    end select
  end function

  recursive function BasicWeblisketSession_jnew_1(j_pageContext) result(this)
    class(PageContext), target, optional :: j_pageContext
    class(BasicWeblisketSession), pointer :: this
    class(HttpServletRequest), pointer :: j_request
    allocate(this)
    this%jclass = 'BasicWeblisketSession'
    
    
        this%f_pageContext => j_pageContext
        j_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        this%f_session => j_request%jm_getSession_1(.true.)
  end function

  recursive subroutine BasicWeblisketSession_jm_setRole_1(this, j_aRole)
    class(BasicWeblisketSession), target :: this
    class(BasicUserRole), target, optional :: j_aRole
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N67837 => BasicUserRoleData_jstatic_NAME())
        call this%f_session%jm_setAttribute_2(JR_toString(jstatic_N67837), j_aRole)
        end associate
  end subroutine

  recursive function BasicWeblisketSession_jm_getRole_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    class(BasicUserRole), pointer :: jresult
        associate (jstatic_N67943 => BasicUserRoleData_jstatic_NAME())
        jresult => BasicUserRole_jcast(this%f_session%jm_getAttribute_1(JR_toString(jstatic_N67943)))
        return
        end associate
  end function

  recursive subroutine BasicWeblisketSession_jm_setPassword_1(this, j_password)
    class(BasicWeblisketSession), target :: this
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

  recursive subroutine BasicWeblisketSession_jm_setUserName_1(this, j_userName)
    class(BasicWeblisketSession), target :: this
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

  recursive subroutine BasicWeblisketSession_jm_setPaymentMethod_1(this, j_value)
    class(BasicWeblisketSession), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N68222 => PaymentGatewayData_jstatic_NAME())
        call this%f_session%jm_setAttribute_2(JR_toString(jstatic_N68222), j_value)
        end associate
  end subroutine

  recursive subroutine BasicWeblisketSession_jm_setAuthenticated_0(this)
    class(BasicWeblisketSession), target :: this
    class(BooleanFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => BooleanFactory_jm_getInstance_0()
        call this%f_session%jm_setAttribute_2(WeblisketSessionData_jstatic_AUTHENTICATED(), jtemp1%f_TRUE_STRING)
  end subroutine

  recursive subroutine BasicWeblisketSession_jm_setAttempts_1(this, j_value)
    class(BasicWeblisketSession), target :: this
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

  recursive subroutine BasicWeblisketSession_jm_setTimeout_1(this, j_value)
    class(BasicWeblisketSession), target :: this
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

  recursive subroutine BasicWeblisketSession_jm_setStoreName_1(this, j_value)
    class(BasicWeblisketSession), target :: this
    character(len=*), intent(in) :: j_value
    class(StoreFrontData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => StoreFrontData_jm_getInstance_0()
        call this%f_session%jm_setAttribute_2(jtemp2%f_NAME, j_value)
  end subroutine

  recursive function BasicWeblisketSession_jm_getWebAppPath_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(GLOBALS2_jstatic_WEBAPPPATH()))
        return
  end function

  recursive function BasicWeblisketSession_jm_getUserName_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(UserData_jstatic_USERNAME()))
        return
  end function

  recursive function BasicWeblisketSession_jm_getPassword_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(UserData_jstatic_PASSWORD()))
        return
  end function

  recursive function BasicWeblisketSession_jm_getPaymentMethod_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        associate (jstatic_N68964 => PaymentGatewayData_jstatic_NAME())
        jresult = JR_toString(this%f_session%jm_getAttribute_1(JR_toString(jstatic_N68964)))
        return
        end associate
  end function

  recursive function BasicWeblisketSession_jm_getAuthentication_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(WeblisketSessionData_jstatic_AUTHENTICATED()))
        return
  end function

  recursive function BasicWeblisketSession_jm_getAttempts_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    integer(4) :: jresult
        jresult = JR_unboxInt(this%f_session%jm_getAttribute_1(WeblisketSessionData_jstatic_ATTEMPTS()))
        return
  end function

  recursive function BasicWeblisketSession_jm_getTimeout_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_session%jm_getAttribute_1(WeblisketSessionData_jstatic_TIMEOUT()))
        return
  end function

  recursive function BasicWeblisketSession_jm_getStoreName_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontData), pointer :: jtemp3
        jtemp3 => StoreFrontData_jm_getInstance_0()
        jresult = JR_toString(this%f_session%jm_getAttribute_1(jtemp3%f_NAME))
        return
  end function

  recursive subroutine BasicWeblisketSession_jm_setAuthenticated_1(this, j_value)
    class(BasicWeblisketSession), target :: this
    logical, value :: j_value
    class(BooleanFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => BooleanFactory_jm_getInstance_0()
        call this%f_session%jm_setAttribute_2(WeblisketSessionData_jstatic_AUTHENTICATED(), jtemp4%f_FALSE_STRING)
  end subroutine

  recursive subroutine BasicWeblisketSession_jm_clear_0(this)
    class(BasicWeblisketSession), target :: this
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
        associate (jstatic_N69588 => BasicUserRoleData_jstatic_NAME())
        call this%f_session%jm_removeAttribute_1(JR_toString(jstatic_N69588))
        end associate
        call this%f_session%jm_removeAttribute_1(UserData_jstatic_USERNAME())
  end subroutine

  recursive function BasicWeblisketSession_jm_getCreationTime_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    integer(8) :: jresult
        jresult = this%f_session%jm_getCreationTime_0()
        return
  end function

  recursive function BasicWeblisketSession_jm_getLastAccessedTime_0(this) result(jresult)
    class(BasicWeblisketSession), target :: this
    integer(8) :: jresult
    integer(8) :: j_lastAccessedTime
        j_lastAccessedTime = this%f_session%jm_getLastAccessedTime_0()
        jresult = j_lastAccessedTime
        return
  end function
end module BasicWeblisketSession_m

