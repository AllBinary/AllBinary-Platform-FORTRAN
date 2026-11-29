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
! package org.allbinary.business.user.username
module UserName_m
  use JR_m
  use HashMap_m
  use UserData_m
  use LogUtil_m
  use BooleanFactory_m
  use StringUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: UserName
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_userName
  contains
    procedure :: jm_isValid_0 => UserName_jm_isValid_0
    procedure :: jm_get_0 => UserName_jm_get_0
    procedure :: jm_isValid_1 => UserName_jm_isValid_1
  end type

  class(UserName), pointer, save :: UserName_jcell_instance => null()
  logical, save :: UserName_jset_instance = .false.

contains

  function UserName_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserName), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserName)
      jresult => object
    end select
  end function

  function UserName_jstatic_instance() result(jresult)
    class(UserName), pointer :: jresult
    if (.not. UserName_jset_instance) then
      UserName_jset_instance = .true.
      UserName_jcell_instance => UserName_jnew_0()
    end if
    jresult => UserName_jcell_instance
  end function

  subroutine UserName_jsetstatic_instance(jvalue)
    class(UserName), target, optional :: jvalue
    UserName_jset_instance = .true.
    if (present(jvalue)) then
      UserName_jcell_instance => jvalue
    else
      UserName_jcell_instance => null()
    end if
  end subroutine

  recursive function UserName_jnew_0() result(this)
    class(UserName), pointer :: this
    allocate(this)
    this%jclass = 'UserName'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue
  end function

  recursive function UserName_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(UserName), pointer :: this
    allocate(this)
    this%jclass = 'UserName'
    this%f_userName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_userName = JR_toString(j_hashMap%jm_get_1(UserData_jstatic_USERNAME()))
  end function

  recursive function UserName_jm_getInstance_0() result(jresult)
    class(UserName), pointer :: jresult
        jresult => UserName_jstatic_instance()
        return
  end function

  recursive function UserName_jm_isValid_0(this) result(jresult)
    class(UserName), target :: this
    logical :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult = this%jm_isValid_1(this%f_userName)
            return
  end function

  recursive function UserName_jm_get_0(this) result(jresult)
    class(UserName), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userName
        return
  end function

  recursive function UserName_jm_isValid_1(this, j_aUserName) result(jresult)
    class(UserName), target :: this
    character(len=*), intent(in) :: j_aUserName
    logical :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(BooleanFactory), pointer :: j_booleanFactory
    logical :: j_valid
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StringValidationUtil), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            j_booleanFactory => BooleanFactory_jm_getInstance_0()
            j_valid = j_booleanFactory%f_TRUE
            associate (jstatic_N69547 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69547%jm_contains_1(jtemp2%f_VALIDATION)) then
                call this%f_logUtil%jm_putF_3(('UserName: ' // j_aUserName), this, j_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp3 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp3%jm_isValidRequired_3(j_aUserName, 5, UserData_jstatic_MAXLEN()))) then
                associate (jstatic_N69739 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N69739%jm_contains_1(jtemp4%f_VALIDATION)) then
                    call this%f_logUtil%jm_putF_3('UserName is invalid', this, j_commonStrings%f_IS_VALID)
                end if
                end associate
                j_valid = j_booleanFactory%f_FALSE
            end if
            jresult = j_valid
            return
  end function

  recursive function UserName_jm_getValidationInfo_1(j_aUserName) result(jresult)
    character(len=*), intent(in) :: j_aUserName
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
        jtemp6 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp6%jm_isValidRequired_3(j_aUserName, 5, UserData_jstatic_MAXLEN()))) then
            jresult = 'Please enter a User Name with more than 5 characters.<br/>'
            return
        end if
        jtemp7 => StringUtil_jm_getInstance_0()
        jresult = jtemp7%f_EMPTY_STRING
        return
  end function
end module UserName_m

