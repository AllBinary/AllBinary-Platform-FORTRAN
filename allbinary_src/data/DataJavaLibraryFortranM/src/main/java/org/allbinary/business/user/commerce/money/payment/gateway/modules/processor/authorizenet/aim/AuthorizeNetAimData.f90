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
! package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
module AuthorizeNetAimData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AuthorizeNetAimData
  end type

  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_DELIM_DATA
  logical, save :: AuthorizeNetAimData_jset_X_DELIM_DATA = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_DELIM_CHAR
  logical, save :: AuthorizeNetAimData_jset_X_DELIM_CHAR = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_ENCAP_CHAR
  logical, save :: AuthorizeNetAimData_jset_X_ENCAP_CHAR = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_AUTHENTICATION_INDICATOR
  logical, save :: AuthorizeNetAimData_jset_X_AUTHENTICATION_INDICATOR = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_CARDHOLDER_AUTHENTICATION_VALUE
  logical, save :: AuthorizeNetAimData_jset_X_CARDHOLDER_AUTHENTICATION_VALUE = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_NUM
  logical, save :: AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_NUM = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_STATE
  logical, save :: AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_STATE = .false.
  character(len=:), allocatable, save :: AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_DOB
  logical, save :: AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_DOB = .false.

contains

  function AuthorizeNetAimData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthorizeNetAimData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthorizeNetAimData)
      jresult => object
    end select
  end function

  function AuthorizeNetAimData_jstatic_X_DELIM_DATA() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_DELIM_DATA) then
      AuthorizeNetAimData_jset_X_DELIM_DATA = .true.
      AuthorizeNetAimData_jcell_X_DELIM_DATA = 'x_delim_data'
    end if
    jresult = AuthorizeNetAimData_jcell_X_DELIM_DATA
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_DELIM_DATA(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_DELIM_DATA = .true.
    AuthorizeNetAimData_jcell_X_DELIM_DATA = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_DELIM_CHAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_DELIM_CHAR) then
      AuthorizeNetAimData_jset_X_DELIM_CHAR = .true.
      AuthorizeNetAimData_jcell_X_DELIM_CHAR = 'x_delim_char'
    end if
    jresult = AuthorizeNetAimData_jcell_X_DELIM_CHAR
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_DELIM_CHAR(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_DELIM_CHAR = .true.
    AuthorizeNetAimData_jcell_X_DELIM_CHAR = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_ENCAP_CHAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_ENCAP_CHAR) then
      AuthorizeNetAimData_jset_X_ENCAP_CHAR = .true.
      AuthorizeNetAimData_jcell_X_ENCAP_CHAR = 'x_encap_char'
    end if
    jresult = AuthorizeNetAimData_jcell_X_ENCAP_CHAR
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_ENCAP_CHAR(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_ENCAP_CHAR = .true.
    AuthorizeNetAimData_jcell_X_ENCAP_CHAR = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_AUTHENTICATION_INDICATOR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_AUTHENTICATION_INDICATOR) then
      AuthorizeNetAimData_jset_X_AUTHENTICATION_INDICATOR = .true.
      AuthorizeNetAimData_jcell_X_AUTHENTICATION_INDICATOR = 'x_authentication_indicator'
    end if
    jresult = AuthorizeNetAimData_jcell_X_AUTHENTICATION_INDICATOR
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_AUTHENTICATION_INDICATOR(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_AUTHENTICATION_INDICATOR = .true.
    AuthorizeNetAimData_jcell_X_AUTHENTICATION_INDICATOR = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_CARDHOLDER_AUTHENTICATION_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_CARDHOLDER_AUTHENTICATION_VALUE) then
      AuthorizeNetAimData_jset_X_CARDHOLDER_AUTHENTICATION_VALUE = .true.
      AuthorizeNetAimData_jcell_X_CARDHOLDER_AUTHENTICATION_VALUE = 'x_cardholder_authentication_value'
    end if
    jresult = AuthorizeNetAimData_jcell_X_CARDHOLDER_AUTHENTICATION_VALUE
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_CARDHOLDER_AUTHENTICA_c3ab1d91(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_CARDHOLDER_AUTHENTICATION_VALUE = .true.
    AuthorizeNetAimData_jcell_X_CARDHOLDER_AUTHENTICATION_VALUE = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_DRIVERS_LICENSE_NUM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_NUM) then
      AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_NUM = .true.
      AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_NUM = 'x_drivers_license_num'
    end if
    jresult = AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_NUM
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_DRIVERS_LICENSE_NUM(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_NUM = .true.
    AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_NUM = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_DRIVERS_LICENSE_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_STATE) then
      AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_STATE = .true.
      AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_STATE = 'x_drivers_license_state'
    end if
    jresult = AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_STATE
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_DRIVERS_LICENSE_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_STATE = .true.
    AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_STATE = jvalue
  end subroutine

  function AuthorizeNetAimData_jstatic_X_DRIVERS_LICENSE_DOB() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_DOB) then
      AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_DOB = .true.
      AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_DOB = 'x_drivers_license_dob'
    end if
    jresult = AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_DOB
  end function

  subroutine AuthorizeNetAimData_jsetstatic_X_DRIVERS_LICENSE_DOB(jvalue)
    character(len=*), intent(in) :: jvalue
    AuthorizeNetAimData_jset_X_DRIVERS_LICENSE_DOB = .true.
    AuthorizeNetAimData_jcell_X_DRIVERS_LICENSE_DOB = jvalue
  end subroutine

  recursive function AuthorizeNetAimData_jnew_0() result(this)
    class(AuthorizeNetAimData), pointer :: this
    allocate(this)
    this%jclass = 'AuthorizeNetAimData'
        continue
  end function
end module AuthorizeNetAimData_m

