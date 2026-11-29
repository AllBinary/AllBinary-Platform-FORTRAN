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
! package admin.taghelpers
module AuthenticationRequestHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use UserData_m
  use UserInterface_m
  use Password_m
  use BasicUserRole_m
  use UserEntityFactory_m
  use UserEntityInterface_m
  use GLOBALS2_m
  use WeblisketSession_m
  use WeblisketSessionData_m
  use WeblisketSessionInterface_m
  use LogUtil_m
  use NewPasswordEmail_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TagHelper_m
  use String_m
  use UserEntity_m
  use Boolean_m
  use UserRole_m
  implicit none

  type, extends(TagHelper) :: AuthenticationRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(HttpServletRequest), pointer :: f_request => null()
  contains
    procedure :: jm_generateNewPassword_0 => AuthenticationRequestHelper_jm_generateNewPassword_0
    procedure :: jm_newPassword_0 => AuthenticationRequestHelper_jm_newPassword_0
    procedure :: jm_changePassword_0 => AuthenticationRequestHelper_jm_changePassword_0
    procedure :: jm_isRoleValid_3 => AuthenticationRequestHelper_jm_isRoleValid_3
  end type


contains

  function AuthenticationRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthenticationRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthenticationRequestHelper)
      jresult => object
    end select
  end function

  recursive function AuthenticationRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(AuthenticationRequestHelper), pointer :: this
    allocate(this)
    this%jclass = 'AuthenticationRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
  end function

  recursive function AuthenticationRequestHelper_jnew_2b(j_hashMap, j_httpServletRequest) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(AuthenticationRequestHelper), pointer :: this
    allocate(this)
    this%jclass = 'AuthenticationRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_httpServletRequest)
        this%f_request => j_httpServletRequest
  end function

  recursive function AuthenticationRequestHelper_jm_generateNewPassword_0(this) result(jresult)
    class(AuthenticationRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    integer(4) :: j_startIndex
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    logical :: jsc_N72935
        jsc_N72935 = associated(this%f_weblisketSession)
        if (jsc_N72935) then
            jsc_N72935 = .true.
        end if
        if (jsc_N72935) then
            jtemp1 = this%f_weblisketSession%jm_getId_0()
            j_startIndex = len(jtemp1)
            if ((j_startIndex >= 8)) then
                jtemp2 = this%f_weblisketSession%jm_getId_0()
                jresult = JR_substring(jtemp2, (j_startIndex - 8))
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function AuthenticationRequestHelper_jm_newPassword_0(this) result(jresult)
    class(AuthenticationRequestHelper), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_userName
    character(len=:), allocatable :: j_email
    class(UserEntityInterface), pointer :: j_userEntityInterface
    class(UserInterface), pointer :: j_userInterface
    character(len=:), allocatable :: j_newPassword
    class(HashMap), pointer :: j_newPasswordHashMap
    class(LogConfigTypeFactory), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(UserEntity), pointer :: jtemp7
    class(NewPasswordEmail), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    logical :: jsc_N73634
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_userName = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())
            j_email = this%f_request%jm_getParameter_1(UserData_jstatic_MAINEMAIL())
            associate (jstatic_N73376 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73376%jm_contains_1(jtemp3%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3(('Generating New Password For: ' // j_userName), this, 'newPassword()')
            end if
            end associate
            j_userEntityInterface => UserEntityFactory_jm_getInstance_0()
            j_userInterface => j_userEntityInterface%jm_getUser_1(j_userName)
            jtemp4 = j_userInterface%jm_getMainEmail_0()
            if ((JR_compareTo(jtemp4, j_email) /= 0)) then
                jsc_N73634 = .true.
                if (jsc_N73634) then
                    jtemp5 = j_userInterface%jm_getSecondaryEmail_0()
                    jsc_N73634 = (JR_compareTo(jtemp5, j_email) /= 0)
                end if
                if (jsc_N73634) then
                    associate (jstatic_N73722 => LogConfigTypes_jstatic_LOGGING())
                    jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N73722%jm_contains_1(jtemp6%f_TAGHELPER)) then
                        call this%f_logUtil%jm_putF_3('Requested Email Is Not In User Profile', this, 'newPassword()')
                    end if
                    end associate
                    jresult = .false.
                    return
                end if
            end if
            j_newPassword = this%jm_generateNewPassword_0()
            call j_userInterface%jm_setPassword_1(j_newPassword)
            j_newPasswordHashMap => j_userInterface%jm_toPasswordHashMap_0()
            jtemp7 => UserEntityFactory_jm_getInstance_0()
            call jtemp7%jm_update_2(j_userName, j_newPasswordHashMap)
            jtemp8 => NewPasswordEmail_jnew_3(this%f_abeClientInformation, j_userInterface, j_newPassword)
            call jtemp8%jm_process_0()
            associate (jstatic_N74068 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74068%jm_contains_1(jtemp9%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3(('Generated New Password For: ' // j_userName), this, 'newPassword()')
            end if
            end associate
            jresult = .true.
            return
  end function

  recursive function AuthenticationRequestHelper_jm_changePassword_0(this) result(jresult)
    class(AuthenticationRequestHelper), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_userName
    character(len=:), allocatable :: j_passwordString
    character(len=:), allocatable :: j_newPassword
    character(len=:), allocatable :: j_newReenteredPassword
    class(Password), pointer :: j_password
    character(len=:), allocatable :: j_sessionPassword
    class(UserEntityInterface), pointer :: j_userEntityInterface
    class(UserInterface), pointer :: j_userInterface
    character(len=:), allocatable :: j_login
    class(HashMap), pointer :: j_newPasswordHashMap
    class(LogConfigTypeFactory), pointer :: jtemp11
    logical :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(UserEntity), pointer :: jtemp16
    class(NewPasswordEmail), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_userName = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())
            j_passwordString = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEPASSWORD())
            j_newPassword = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLENEWPASSWORD())
            j_newReenteredPassword = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEREENTERNEWPASSWORD())
            associate (jstatic_N74674 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74674%jm_contains_1(jtemp11%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3(('Changing Password For User: ' // j_userName), this, 'changePassword()')
            end if
            end associate
            j_password => Password_jnew_1(j_newPassword)
            jtemp12 = j_password%jm_isValid_0()
            if ((.not. jtemp12)) then
                associate (jstatic_N74877 => LogConfigTypes_jstatic_LOGGING())
                jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N74877%jm_contains_1(jtemp13%f_TAGHELPER)) then
                    call this%f_logUtil%jm_putF_3('New Password Is Not Valid', this, 'changePassword()')
                end if
                end associate
                jresult = .false.
                return
            end if
            if ((JR_compareTo(j_newPassword, j_newReenteredPassword) /= 0)) then
                associate (jstatic_N75043 => LogConfigTypes_jstatic_LOGGING())
                jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75043%jm_contains_1(jtemp14%f_TAGHELPER)) then
                    call this%f_logUtil%jm_putF_3('New Password Fields Do Not Match', this, 'changePassword()')
                end if
                end associate
                jresult = .false.
                return
            end if
            j_sessionPassword = this%f_weblisketSession%jm_getPassword_0()
            j_userEntityInterface => UserEntityFactory_jm_getInstance_0()
            j_userInterface => j_userEntityInterface%jm_getUser_1(j_userName)
            j_login = j_userEntityInterface%jm_login_2(j_userName, j_passwordString)
            if ((JR_compareTo(j_login, GLOBALS2_jstatic_LOGINSUCCESS()) == 0)) then
                associate (jstatic_N75422 => LogConfigTypes_jstatic_LOGGING())
                jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75422%jm_contains_1(jtemp15%f_TAGHELPER)) then
                    call this%f_logUtil%jm_putF_3('Authentication Successful', this, 'changePassword()')
                end if
                end associate
                j_newPasswordHashMap => j_password%jm_toHashMap_1(null())
                jtemp16 => UserEntityFactory_jm_getInstance_0()
                call jtemp16%jm_update_2(j_userName, j_newPasswordHashMap)
                jtemp17 => NewPasswordEmail_jnew_3(this%f_abeClientInformation, j_userInterface, j_newPassword)
                call jtemp17%jm_process_0()
                jresult = .true.
                return
            end if
            associate (jstatic_N75698 => LogConfigTypes_jstatic_LOGGING())
            jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75698%jm_contains_1(jtemp18%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3('Authentication Failed', this, 'changePassword()')
            end if
            end associate
            jresult = .false.
            return
  end function

  recursive function AuthenticationRequestHelper_jm_isRoleValid_3(this, j_userName, j_password, j_roles) result(jresult)
    class(AuthenticationRequestHelper), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    class(BasicArrayList), target, optional :: j_roles
    logical :: jresult
    class(UserEntityInterface), pointer :: j_userEntityInterface
    class(UserInterface), pointer :: j_userInterface
    type(JRef), allocatable :: j_basicUserRoleArray(:)
    integer(4) :: j_size
    class(BasicUserRole), pointer :: j_nextRole
    integer(4) :: j_index
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(BasicUserRole), pointer :: jtemp21
    class(UserRole), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(UserRole), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_userEntityInterface => UserEntityFactory_jm_getInstance_0()
            j_userInterface => j_userEntityInterface%jm_getUser_1(j_userName)
            if ((.not. associated(j_userInterface%jm_getRole_0()))) then
                associate (jstatic_N76145 => LogConfigTypes_jstatic_LOGGING())
                jtemp20 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76145%jm_contains_1(jtemp20%f_TAGHELPER)) then
                    call this%f_logUtil%jm_putF_3(((('Role is null: ' // j_userInterface%jm_getRole_0()) // ' Valid Roles: ') // j_roles%jm_toString_0()), this, 'isRoleValid()')
                end if
                end associate
                jresult = .false.
                return
            end if
            j_basicUserRoleArray = j_roles%jm_toArray_0()
            j_size = size(j_basicUserRoleArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_nextRole => BasicUserRole_jcast(j_basicUserRoleArray((j_index) + 1)%v)
                jtemp22 => j_userInterface%jm_getRole_0()
                jtemp21 => jtemp22%jm_getBasicUserRole_0()
                if (jtemp21%jm_equals_1(j_nextRole)) then
                    call j_userInterface%jm_validateSession_1(WeblisketSessionInterface_jcast(this%f_weblisketSession))
                    call this%f_request%jm_removeAttribute_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())
                    call this%f_request%jm_removeAttribute_1(WeblisketSessionData_jstatic_REMOVABLEPASSWORD())
                    jresult = .true.
                    return
                end if
                j_index = j_index + 1
            end do
            associate (jstatic_N76760 => LogConfigTypes_jstatic_LOGGING())
            jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76760%jm_contains_1(jtemp23%f_TAGHELPER)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Role is not valid: ')
                jtemp24 => j_userInterface%jm_getRole_0()
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp24%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' Valid Roles: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_roles%jm_toString_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'isRoleValid()')
            end if
            end associate
            jresult = .false.
            return
  end function
end module AuthenticationRequestHelper_m

