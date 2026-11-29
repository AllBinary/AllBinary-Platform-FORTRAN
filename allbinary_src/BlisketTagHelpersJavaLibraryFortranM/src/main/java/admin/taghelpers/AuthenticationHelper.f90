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
module AuthenticationHelper_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use UserInterface_m
  use BasicUserRole_m
  use UserRole_m
  use UserRoleFactory_m
  use UserEntityFactory_m
  use UserEntityInterface_m
  use GLOBALS2_m
  use WeblisketSession_m
  use LogUtil_m
  use BooleanFactory_m
  use BooleanUtil_m
  use StringMaker_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Boolean_m
  use TagHelper_m
  use Boolean_m
  implicit none

  type, extends(TagHelper) :: AuthenticationHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    character(len=:), allocatable :: f_authenticated
    character(len=:), allocatable :: f_sessionUserName
    class(UserRole), pointer :: f_role => null()
    character(len=:), allocatable :: f_timeout
    integer(4) :: f_attemptsInteger = 0
  contains
    procedure :: jm_getFormData_0 => AuthenticationHelper_jm_getFormData_0
    procedure :: jm_invalidateSession_0 => AuthenticationHelper_jm_invalidateSession_0
    procedure :: jm_isSessionOld_0 => AuthenticationHelper_jm_isSessionOld_0
    procedure :: jm_isRarelyUsedSession_0 => AuthenticationHelper_jm_isRarelyUsedSession_0
    procedure :: jm_validRole_0 => AuthenticationHelper_jm_validRole_0
    procedure :: jm_invalidRole_0 => AuthenticationHelper_jm_invalidRole_0
    procedure :: jm_isAuthenticated_0 => AuthenticationHelper_jm_isAuthenticated_0
    procedure :: jm_isAuthenticationSessionValid_1 => AuthenticationHelper_jm_isAuthenticationSessionValid_1
    procedure :: jm_nextAttempt_0 => AuthenticationHelper_jm_nextAttempt_0
    procedure :: jm_processIfNewLogin_2 => AuthenticationHelper_jm_processIfNewLogin_2
    procedure :: jm_processInvalidation_0 => AuthenticationHelper_jm_processInvalidation_0
    procedure :: jm_outputSessionInfo_0 => AuthenticationHelper_jm_outputSessionInfo_0
    procedure :: jm_getRole_0 => AuthenticationHelper_jm_getRole_0
  end type


contains

  function AuthenticationHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthenticationHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthenticationHelper)
      jresult => object
    end select
  end function

  recursive function AuthenticationHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(AuthenticationHelper), pointer :: this
    allocate(this)
    this%jclass = 'AuthenticationHelper'
    this%f_authenticated = ''
    this%f_sessionUserName = ''
    this%f_timeout = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        this => AuthenticationHelper_jnew_2b(j_hashMap, HttpServletRequest_jcast(j_pageContext%jm_getRequest_0()))
  end function

  recursive function AuthenticationHelper_jnew_2b(j_hashMap, j_httpServletRequest) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(AuthenticationHelper), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AuthenticationHelper'
    this%f_authenticated = ''
    this%f_sessionUserName = ''
    this%f_timeout = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_httpServletRequest)
        call this%jm_getFormData_0()
        associate (jstatic_N72885 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72885%jm_contains_1(jtemp1%f_AUTHENTICATION)) then
            call this%f_logUtil%jm_putF_3(this%jm_outputSessionInfo_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive subroutine AuthenticationHelper_jm_getFormData_0(this)
    class(AuthenticationHelper), target :: this
        this%f_authenticated = this%f_weblisketSession%jm_getAuthentication_0()
        this%f_sessionUserName = this%f_weblisketSession%jm_getUserName_0()
        this%f_role => this%f_weblisketSession%jm_getRole_0()
        this%f_attemptsInteger = this%f_weblisketSession%jm_getAttempts_0()
        this%f_timeout = this%f_weblisketSession%jm_getTimeout_0()
  end subroutine

  recursive function AuthenticationHelper_jm_invalidateSession_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_weblisketSession%jm_clear_0()
            jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
            return
  end function

  recursive function AuthenticationHelper_jm_isSessionOld_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    logical :: jresult
    integer(8) :: j_timeCreated
    integer(8) :: j_sessionTimout
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_timeFirst
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (associated(this%f_role)) then
            j_timeCreated = this%f_weblisketSession%jm_getCreationTime_0()
            j_sessionTimout = this%f_role%jm_getSessionTimeout_0()
            j_calendar => Calendar_jm_getInstance_0()
            j_timeFirst = (j_calendar%jm_getTimeInMillis_0() - j_sessionTimout)
            if ((j_timeFirst > j_timeCreated)) then
                associate (jstatic_N73922 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73922%jm_contains_1(jtemp4%f_AUTHENTICATION)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Session Is Old - Timeout: ')
                    jdiscardRef => j_stringBuffer%jm_appendlong_1(j_sessionTimout)
                    jdiscardRef => j_stringBuffer%jm_append_1(' Eval: ')
                    jdiscardRef => j_stringBuffer%jm_appendlong_1(j_timeFirst)
                    jdiscardRef => j_stringBuffer%jm_append_1(' > ')
                    jdiscardRef => j_stringBuffer%jm_appendlong_1(j_timeCreated)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'isSessionOld()')
                end if
                end associate
                jresult = .true.
                return
            end if
        else
            associate (jstatic_N73608 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73608%jm_contains_1(jtemp3%f_AUTHENTICATION)) then
                call this%f_logUtil%jm_putF_3('Role Is Not In Session', this, 'isSessionOld()')
            end if
            end associate
        end if
        jresult = this%jm_isRarelyUsedSession_0()
        return
  end function

  recursive function AuthenticationHelper_jm_isRarelyUsedSession_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    logical :: jresult
    integer(8) :: j_timeCreated
    integer(8) :: j_lastAccess
    integer(8) :: j_inactivityAllowed
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_timeFirst
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (associated(this%f_role)) then
            j_timeCreated = this%f_weblisketSession%jm_getCreationTime_0()
            j_lastAccess = this%f_weblisketSession%jm_getLastAccessedTime_0()
            j_inactivityAllowed = this%f_role%jm_getSessionInactivityTimeout_0()
            j_calendar => Calendar_jm_getInstance_0()
            j_timeFirst = (j_calendar%jm_getTimeInMillis_0() - j_lastAccess)
            associate (jstatic_N74671 => LogConfigTypes_jstatic_LOGGING())
            jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74671%jm_contains_1(jtemp6%f_AUTHENTICATION)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Session Is Rarely Used - Timeout: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_lastAccess)
                jdiscardRef => j_stringBuffer%jm_append_1(' Eval: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_timeFirst)
                jdiscardRef => j_stringBuffer%jm_append_1(' > ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_inactivityAllowed)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'isRarelyUsedSession()')
            end if
            end associate
        else
            associate (jstatic_N74344 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74344%jm_contains_1(jtemp5%f_AUTHENTICATION)) then
                call this%f_logUtil%jm_putF_3('Role Is Not In Session', this, 'isRarelyUsedSession()')
            end if
            end associate
        end if
        jresult = .false.
        return
  end function

  recursive function AuthenticationHelper_jm_validRole_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Trying New login<p/>')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AuthenticationHelper_jm_invalidRole_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_weblisketSession%jm_setAuthenticated_1(.false.)
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Sorry your username and password is invalid on this page. ')
            jdiscardRef => j_stringBuffer%jm_append_1('Trying New login<p/>')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AuthenticationHelper_jm_isAuthenticated_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    logical :: jresult
    class(BooleanUtil), pointer :: jtemp9
        jtemp9 => BooleanUtil_jm_getInstance_0()
        if (jtemp9%jm_getFromString_1(this%f_authenticated)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function AuthenticationHelper_jm_isAuthenticationSessionValid_1(this, j_roles) result(jresult)
    class(AuthenticationHelper), target :: this
    class(BasicArrayList), target, optional :: j_roles
    logical :: jresult
    class(BasicUserRole), pointer :: j_basicUserRole
    type(JRef), allocatable :: j_basicUserRoleArray(:)
    integer(4) :: j_size
    class(BasicUserRole), pointer :: j_mustBeOfRole
    class(UserEntityInterface), pointer :: j_userEntityInterface
    class(UserInterface), pointer :: j_userInterface
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(UserRoleFactory), pointer :: jtemp11
    logical :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (associated(this%f_role)) then
                if (this%jm_isAuthenticated_0()) then
                    if (.true.) then
                        j_basicUserRole => this%f_role%jm_getBasicUserRole_0()
                        j_basicUserRoleArray = j_roles%jm_toArray_0()
                        j_size = size(j_basicUserRoleArray, 1)
                        j_index = 0
                        do while ((j_index < j_size))
                            j_mustBeOfRole => BasicUserRole_jcast(j_basicUserRoleArray((j_index) + 1)%v)
                            if (j_basicUserRole%jm_equals_1(j_mustBeOfRole)) then
                                jtemp11 => UserRoleFactory_jm_getInstance_0()
                                if (j_basicUserRole%jm_equals_1(jtemp11%f_CUSTOMER)) then
                                    j_userEntityInterface => UserEntityFactory_jm_getInstance_0()
                                    j_userInterface => j_userEntityInterface%jm_getUser_1(this%f_sessionUserName)
                                    jtemp12 = j_userInterface%jm_isSessionValid_0()
                                    if ((.not. jtemp12)) then
                                        jresult = .false.
                                        return
                                    end if
                                end if
                                jresult = .true.
                                return
                            end if
                            j_index = j_index + 1
                        end do
                    end if
                    jresult = .false.
                    return
                end if
            else
                associate (jstatic_N75903 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75903%jm_contains_1(jtemp10%f_AUTHENTICATION)) then
                    call this%f_logUtil%jm_putF_3('Role Is Not In Session', this, 'isAuthenticationSessionValid()')
                end if
                end associate
            end if
            jresult = .false.
            return
  end function

  recursive subroutine AuthenticationHelper_jm_nextAttempt_0(this)
    class(AuthenticationHelper), target :: this
    logical :: jsc_N76879
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N76879 = .true.
        if (jsc_N76879) then
            jsc_N76879 = (int(this%f_attemptsInteger, 4) > 0)
        end if
        if (jsc_N76879) then
            call this%f_weblisketSession%jm_setAttempts_1((int(this%f_attemptsInteger, 4) + 1))
        else
            call this%f_weblisketSession%jm_setAttempts_1(1)
        end if
  end subroutine

  recursive function AuthenticationHelper_jm_processIfNewLogin_2(this, j_userName, j_password) result(jresult)
    class(AuthenticationHelper), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_password
    logical :: jresult
    character(len=:), allocatable :: j_login
    class(UserEntityInterface), pointer :: j_userEntityInterface
    class(UserInterface), pointer :: j_userInterface
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(StringUtil), pointer :: jtemp15
    class(StringUtil), pointer :: jtemp16
    logical :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    logical :: jsc_N77208
    logical :: jsc_N77216
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N77103 => LogConfigTypes_jstatic_LOGGING())
            jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77103%jm_contains_1(jtemp14%f_AUTHENTICATIONERROR)) then
                call this%f_logUtil%jm_putF_3(('Starting: ' // j_userName), this, 'processIfNewLogin()')
            end if
            end associate
            jsc_N77216 = .true.
            if (jsc_N77216) then
                jtemp15 => StringUtil_jm_getInstance_0()
                jsc_N77216 = (JR_compareTo(j_userName, jtemp15%f_EMPTY_STRING) /= 0)
            end if
            jsc_N77208 = (jsc_N77216 .and. .true.)
            if (jsc_N77208) then
                jtemp16 => StringUtil_jm_getInstance_0()
                jsc_N77208 = (JR_compareTo(j_password, jtemp16%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N77208) then
                continue
                j_userEntityInterface => UserEntityFactory_jm_getInstance_0()
                j_login = j_userEntityInterface%jm_login_2(j_userName, j_password)
                if ((JR_compareTo(j_login, GLOBALS2_jstatic_LOGINSUCCESS()) == 0)) then
                    j_userInterface => j_userEntityInterface%jm_getUser_1(j_userName)
                    jtemp17 = j_userInterface%jm_isSessionValid_0()
                    if (jtemp17) then
                        call this%f_weblisketSession%jm_setAttempts_1(0)
                        jresult = .true.
                        return
                    end if
                end if
                call this%jm_nextAttempt_0()
                jresult = .false.
                return
            end if
            call this%jm_nextAttempt_0()
            jresult = .false.
            return
  end function

  recursive function AuthenticationHelper_jm_processInvalidation_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    logical :: jresult
    class(BooleanUtil), pointer :: jtemp19
    class(BooleanFactory), pointer :: jtemp20
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp19 => BooleanUtil_jm_getInstance_0()
            if (jtemp19%jm_getFromString_1(this%f_timeout)) then
                jdiscardRef => this%jm_invalidateSession_0()
                jresult = .true.
                return
            end if
            block
                jtemp20 => BooleanFactory_jm_getInstance_0()
                call this%f_weblisketSession%jm_setTimeout_1(jtemp20%f_TRUE_STRING)
                jresult = .false.
                return
            end block
  end function

  recursive function AuthenticationHelper_jm_outputSessionInfo_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    character(len=:), allocatable :: jresult
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_timeCreated
    class(StringMaker), pointer :: j_stringBuffer
    integer(8) :: j_lastAccess
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_calendar => Calendar_jm_getInstance_0()
            j_timeCreated = this%f_weblisketSession%jm_getCreationTime_0()
            j_stringBuffer => StringMaker_jnew_0()
            j_lastAccess = this%f_weblisketSession%jm_getLastAccessedTime_0()
            jdiscardRef => j_stringBuffer%jm_append_1((('Time Since Last Access: ' // JR_longString(((j_calendar%jm_getTimeInMillis_0() - j_lastAccess)))) // JR_unescape('<br/>\n')))
            if (associated(this%f_role)) then
                jdiscardRef => j_stringBuffer%jm_append_1('Auth: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_authenticated)
                jdiscardRef => j_stringBuffer%jm_append_1(' UserName: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_sessionUserName)
                jdiscardRef => j_stringBuffer%jm_append_1(' Role: ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_role%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('<br/>\n'))
                jdiscardRef => j_stringBuffer%jm_append_1('Time Left: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(((this%f_role%jm_getSessionTimeout_0() - ((j_calendar%jm_getTimeInMillis_0() - j_timeCreated)))))
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('<br/>\n'))
                jdiscardRef => j_stringBuffer%jm_append_1('Inactivity Time Allowed: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(this%f_role%jm_getSessionTimeout_0())
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('<br/>\n'))
                jdiscardRef => j_stringBuffer%jm_append_1('Inactivity Time Allowed: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(this%f_role%jm_getSessionInactivityTimeout_0())
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('<br/>\n'))
            else
                jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('Role Is Not Set<br/>\n'))
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AuthenticationHelper_jm_getRole_0(this) result(jresult)
    class(AuthenticationHelper), target :: this
    class(UserRole), pointer :: jresult
        jresult => this%f_role
        return
  end function
end module AuthenticationHelper_m

