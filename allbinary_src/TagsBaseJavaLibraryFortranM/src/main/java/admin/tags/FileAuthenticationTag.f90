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
! package admin.tags
module FileAuthenticationTag_m
  use JR_m
  use Calendar_m
  use BasicArrayList_m
  use InstallerInfo_m
  use BasicUserRole_m
  use BasicUserRoleFactory_m
  use AbResponseHandler_m
  use BasicWeblisketSession_m
  use WeblisketSessionData_m
  use LogUtil_m
  use BooleanFactory_m
  use BooleanUtil_m
  use StringMaker_m
  use StringUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Boolean_m
  use Integer_m
  use Boolean_m
  implicit none

  type, extends(CustomTagSupport) :: FileAuthenticationTag
    class(LogUtil), pointer :: f_logUtil => null()
    integer(4) :: f_attemptsInteger = 0
    class(BasicWeblisketSession), pointer :: f_weblisketSession => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_password
    character(len=:), allocatable :: f_newPassword
    character(len=:), allocatable :: f_authenticated
    character(len=:), allocatable :: f_sessionUserName
    class(BasicUserRole), pointer :: f_role => null()
    character(len=:), allocatable :: f_timeout
    class(BasicArrayList), pointer :: f_roles => null()
  contains
    procedure :: jm_setCommand_1 => FileAuthenticationTag_jm_setCommand_1
    procedure :: jm_setUserName_1 => FileAuthenticationTag_jm_setUserName_1
    procedure :: jm_setPassword_1 => FileAuthenticationTag_jm_setPassword_1
    procedure :: jm_setNewPassword_1 => FileAuthenticationTag_jm_setNewPassword_1
    procedure :: jm_setRoles_1 => FileAuthenticationTag_jm_setRoles_1
    procedure :: jm_makeSessionValid_2 => FileAuthenticationTag_jm_makeSessionValid_2
    procedure :: jm_getFormData_0 => FileAuthenticationTag_jm_getFormData_0
    procedure :: jm_nextAttempt_0 => FileAuthenticationTag_jm_nextAttempt_0
    procedure :: jm_changePassword_0 => FileAuthenticationTag_jm_changePassword_0
    procedure :: jm_invalidateSession_0 => FileAuthenticationTag_jm_invalidateSession_0
    procedure :: jm_isSessionOld_0 => FileAuthenticationTag_jm_isSessionOld_0
    procedure :: jm_isRarelyUsedSession_0 => FileAuthenticationTag_jm_isRarelyUsedSession_0
    procedure :: jm_isRoleValid_0 => FileAuthenticationTag_jm_isRoleValid_0
    procedure :: jm_validRole_0 => FileAuthenticationTag_jm_validRole_0
    procedure :: jm_invalidRole_0 => FileAuthenticationTag_jm_invalidRole_0
    procedure :: jm_isAuthenticationSessionValid_0 => FileAuthenticationTag_jm_isAuthenticationSessionValid_0
    procedure :: jm_processIfNewLogin_0 => FileAuthenticationTag_jm_processIfNewLogin_0
    procedure :: jm_processInvalidation_0 => FileAuthenticationTag_jm_processInvalidation_0
    procedure :: jm_doStartTag_0 => FileAuthenticationTag_jm_doStartTag_0
  end type


contains

  function FileAuthenticationTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileAuthenticationTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileAuthenticationTag)
      jresult => object
    end select
  end function

  recursive function FileAuthenticationTag_jnew_0() result(this)
    class(FileAuthenticationTag), pointer :: this
    allocate(this)
    this%jclass = 'FileAuthenticationTag'
    this%f_command = ''
    this%f_userName = ''
    this%f_password = ''
    this%f_newPassword = ''
    this%f_authenticated = ''
    this%f_sessionUserName = ''
    this%f_timeout = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
        continue
  end function

  recursive subroutine FileAuthenticationTag_jm_setCommand_1(this, j_command)
    class(FileAuthenticationTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_setUserName_1(this, j_userName)
    class(FileAuthenticationTag), target :: this
    character(len=*), intent(in) :: j_userName
        this%f_userName = j_userName
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_setPassword_1(this, j_value)
    class(FileAuthenticationTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_password = j_value
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_setNewPassword_1(this, j_value)
    class(FileAuthenticationTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_newPassword = j_value
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_setRoles_1(this, j_values)
    class(FileAuthenticationTag), target :: this
    class(BasicArrayList), target, optional :: j_values
        this%f_roles => j_values
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_makeSessionValid_2(this, j_storedRole, j_userName)
    class(FileAuthenticationTag), target :: this
    class(BasicUserRole), target, optional :: j_storedRole
    character(len=*), intent(in) :: j_userName
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_weblisketSession%jm_setAuthenticated_0()
        call this%f_weblisketSession%jm_setRole_1(j_storedRole)
        call this%f_weblisketSession%jm_setUserName_1(j_userName)
        call this%f_request%jm_removeAttribute_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())
        call this%f_request%jm_removeAttribute_1(WeblisketSessionData_jstatic_REMOVABLEPASSWORD())
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_getFormData_0(this)
    class(FileAuthenticationTag), target :: this
        this%f_authenticated = this%f_weblisketSession%jm_getAuthentication_0()
        this%f_sessionUserName = this%f_weblisketSession%jm_getUserName_0()
        this%f_role => this%f_weblisketSession%jm_getRole_0()
        this%f_attemptsInteger = this%f_weblisketSession%jm_getAttempts_0()
        this%f_timeout = this%f_weblisketSession%jm_getTimeout_0()
  end subroutine

  recursive subroutine FileAuthenticationTag_jm_nextAttempt_0(this)
    class(FileAuthenticationTag), target :: this
    logical :: jsc_N72154
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N72154 = .true.
        if (jsc_N72154) then
            jsc_N72154 = (int(this%f_attemptsInteger, 4) > 0)
        end if
        if (jsc_N72154) then
            call this%f_weblisketSession%jm_setAttempts_1((int(this%f_attemptsInteger, 4) + 1))
        else
            call this%f_weblisketSession%jm_setAttempts_1(1)
        end if
  end subroutine

  recursive function FileAuthenticationTag_jm_changePassword_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_userName
    character(len=:), allocatable :: j_password
    character(len=:), allocatable :: j_newPassword
    character(len=:), allocatable :: j_newReenteredPassword
    class(InstallerInfo), pointer :: j_installerInfo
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
            j_userName = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEUSERNAME())
            j_password = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEPASSWORD())
            j_newPassword = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLENEWPASSWORD())
            j_newReenteredPassword = this%f_request%jm_getParameter_1(WeblisketSessionData_jstatic_REMOVABLEREENTERNEWPASSWORD())
            if ((JR_compareTo(j_newPassword, j_newReenteredPassword) /= 0)) then
                jresult = .false.
                return
            end if
            j_installerInfo => InstallerInfo_jnew_0()
            if (j_installerInfo%jm_isValid_2(j_userName, j_password)) then
                call j_installerInfo%jm_setPassword_1(j_newPassword)
                call j_installerInfo%jm_write_0()
                call this%f_weblisketSession%jm_setUserName_1(j_userName)
                call this%f_weblisketSession%jm_setPassword_1(j_newPassword)
                jresult = .true.
                return
            end if
            jresult = .false.
            return
  end function

  recursive function FileAuthenticationTag_jm_invalidateSession_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    integer(4) :: jresult
    integer(4) :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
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
            jtemp2 = TagSupport_jstatic_EVAL_BODY_INCLUDE()
            jresult = jtemp2%jm_intValue_0()
            return
  end function

  recursive function FileAuthenticationTag_jm_isSessionOld_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    integer(8) :: j_timeCreated
    integer(8) :: j_sessionTimout
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_timeFirst
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    logical :: jtemp6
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
            if (associated(this%f_role)) then
                j_timeCreated = this%f_weblisketSession%jm_getCreationTime_0()
                j_sessionTimout = this%f_role%jm_getSessionTimeout_0()
                j_calendar => Calendar_jm_getInstance_0()
                j_timeFirst = (j_calendar%jm_getTimeInMillis_0() - j_sessionTimout)
                if ((j_timeFirst > j_timeCreated)) then
                    associate (jstatic_N73787 => LogConfigTypes_jstatic_LOGGING())
                    jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N73787%jm_contains_1(jtemp5%f_AUTHENTICATION)) then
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
                    associate (jstatic_N74111 => .true.)
                    jresult = jstatic_N74111%jm_booleanValue_0()
                    return
                    end associate
                end if
            else
                associate (jstatic_N73473 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N73473%jm_contains_1(jtemp4%f_AUTHENTICATION)) then
                    call this%f_logUtil%jm_putF_3('Role Is Not In Session', this, 'isSessionOld()')
                end if
                end associate
            end if
            jtemp6 = this%jm_isRarelyUsedSession_0()
            jresult = jtemp6
            return
  end function

  recursive function FileAuthenticationTag_jm_isRarelyUsedSession_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    integer(8) :: j_timeCreated
    integer(8) :: j_lastAccess
    integer(8) :: j_timePassed
    class(Calendar), pointer :: j_calendar
    integer(8) :: j_timeFirst
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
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
            j_timePassed = this%f_role%jm_getSessionInactivityTimeout_0()
            j_calendar => Calendar_jm_getInstance_0()
            j_timeFirst = (j_calendar%jm_getTimeInMillis_0() - j_lastAccess)
            associate (jstatic_N74723 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74723%jm_contains_1(jtemp9%f_AUTHENTICATION)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Session Is Rarely Used - Timeout: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_lastAccess)
                jdiscardRef => j_stringBuffer%jm_append_1(' Eval: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_timeFirst)
                jdiscardRef => j_stringBuffer%jm_append_1(' > ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_timePassed)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'isRarelyUsedSession()')
            end if
            end associate
        else
            associate (jstatic_N74396 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74396%jm_contains_1(jtemp8%f_AUTHENTICATION)) then
                call this%f_logUtil%jm_putF_3('Role Is Not In Session', this, 'isRarelyUsedSession()')
            end if
            end associate
        end if
        jresult = .false.
        return
  end function

  recursive function FileAuthenticationTag_jm_isRoleValid_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    class(BasicUserRoleFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp10 => BasicUserRoleFactory_jm_getInstance_0()
            call this%jm_makeSessionValid_2(jtemp10%f_INSTALLER, this%f_userName)
            associate (jstatic_N75162 => .true.)
            jresult = jstatic_N75162%jm_booleanValue_0()
            return
            end associate
  end function

  recursive function FileAuthenticationTag_jm_validRole_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp12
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
            jdiscardRef => j_stringBuffer%jm_append_1('Trying New login<p>')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function FileAuthenticationTag_jm_invalidRole_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_error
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
            call this%f_weblisketSession%jm_setAuthenticated_1(.false.)
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Sorry your username and password is invalid on this page.')
            jdiscardRef => j_stringBuffer%jm_append_1('Trying New login<p>')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function FileAuthenticationTag_jm_isAuthenticationSessionValid_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    integer(4) :: j_size
    class(BasicUserRole), pointer :: j_mustBeOfRole
    integer(4) :: j_index
    class(BooleanUtil), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    logical :: jsc_N76297
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp14 => BooleanUtil_jm_getInstance_0()
            if (jtemp14%jm_getFromString_1(this%f_authenticated)) then
                j_size = this%f_roles%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    j_mustBeOfRole => BasicUserRole_jcast(this%f_roles%jm_get_1(j_index))
                    jsc_N76297 = .true.
                    if (jsc_N76297) then
                        jsc_N76297 = this%f_role%jm_equals_1(j_mustBeOfRole)
                    end if
                    if (jsc_N76297) then
                        associate (jstatic_N76366 => .true.)
                        jresult = jstatic_N76366%jm_booleanValue_0()
                        return
                        end associate
                    end if
                    j_index = j_index + 1
                end do
                associate (jstatic_N76463 => .false.)
                jresult = jstatic_N76463%jm_booleanValue_0()
                return
                end associate
            end if
            associate (jstatic_N76494 => .false.)
            jresult = jstatic_N76494%jm_booleanValue_0()
            return
            end associate
  end function

  recursive function FileAuthenticationTag_jm_processIfNewLogin_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_login
    class(InstallerInfo), pointer :: j_installerInfo
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(StringUtil), pointer :: jtemp17
    class(StringUtil), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    logical :: jsc_N76876
    logical :: jsc_N76884
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N76735 => LogConfigTypes_jstatic_LOGGING())
            jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76735%jm_contains_1(jtemp16%f_TAGHELPERERROR)) then
                call this%f_logUtil%jm_putF_3(((('Starting for User: ' // this%f_userName) // ' Attempt: ') // this%f_weblisketSession%jm_getAttempts_0()), this, 'processIfNewLogin()')
            end if
            end associate
            jsc_N76884 = .true.
            if (jsc_N76884) then
                jtemp17 => StringUtil_jm_getInstance_0()
                jsc_N76884 = (JR_compareTo(this%f_userName, jtemp17%f_EMPTY_STRING) /= 0)
            end if
            jsc_N76876 = (jsc_N76884 .and. .true.)
            if (jsc_N76876) then
                jtemp18 => StringUtil_jm_getInstance_0()
                jsc_N76876 = (JR_compareTo(this%f_password, jtemp18%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N76876) then
                continue
                j_installerInfo => InstallerInfo_jnew_0()
                if (j_installerInfo%jm_isValid_2(this%f_userName, this%f_password)) then
                    j_login = GLOBALS2_jstatic_LOGINSUCCESS()
                else
                    j_login = GLOBALS2_jstatic_LOGINFAILED()
                end if
                if ((JR_compareTo(j_login, GLOBALS2_jstatic_LOGINSUCCESS()) == 0)) then
                    call this%f_weblisketSession%jm_setAttempts_1(0)
                    associate (jstatic_N77346 => .true.)
                    jresult = jstatic_N77346%jm_booleanValue_0()
                    return
                    end associate
                end if
                call this%jm_nextAttempt_0()
                associate (jstatic_N77392 => .false.)
                jresult = jstatic_N77392%jm_booleanValue_0()
                return
                end associate
            end if
            call this%jm_nextAttempt_0()
            associate (jstatic_N77438 => .false.)
            jresult = jstatic_N77438%jm_booleanValue_0()
            return
            end associate
  end function

  recursive function FileAuthenticationTag_jm_processInvalidation_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    logical :: jresult
    class(BooleanUtil), pointer :: jtemp20
    class(BooleanFactory), pointer :: jtemp21
    class(LogConfigTypeFactory), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp20 => BooleanUtil_jm_getInstance_0()
            if (jtemp20%jm_getFromString_1(this%f_timeout)) then
                jdiscardInt = this%jm_invalidateSession_0()
                associate (jstatic_N77740 => .true.)
                jresult = jstatic_N77740%jm_booleanValue_0()
                return
                end associate
            end if
            block
                jtemp21 => BooleanFactory_jm_getInstance_0()
                call this%f_weblisketSession%jm_setTimeout_1(jtemp21%f_TRUE_STRING)
                associate (jstatic_N77826 => .false.)
                jresult = jstatic_N77826%jm_booleanValue_0()
                return
                end associate
            end block
  end function

  recursive function FileAuthenticationTag_jm_doStartTag_0(this) result(jresult)
    class(FileAuthenticationTag), target :: this
    integer(4) :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(LogConfigTypeFactory), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(LogConfigTypeFactory), pointer :: jtemp28
    class(StringUtil), pointer :: jtemp29
    class(StringUtil), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(LogConfigTypeFactory), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(LogConfigTypeFactory), pointer :: jtemp37
    class(LogConfigTypeFactory), pointer :: jtemp38
    class(LogConfigTypeFactory), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    logical :: jsc_N79004
    logical :: jsc_N79012
    logical :: jsc_N79019
    logical :: jsc_N79094
    logical :: jsc_N79433
    logical :: jsc_N79614
    logical :: jsc_N79622
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringUtil => StringUtil_jm_getInstance_0()
            this%f_request => HttpServletRequest_jcast(this%f_pageContext%jm_getRequest_0())
            this%f_weblisketSession => BasicWeblisketSession_jnew_1(this%f_pageContext)
            call this%jm_getFormData_0()
            associate (jstatic_N78225 => LogConfigTypes_jstatic_LOGGING())
            jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78225%jm_contains_1(jtemp23%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3('Started', this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            if (.true.) then
                if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_CHANGEPASSWORD()) == 0)) then
                    associate (jstatic_N81068 => LogConfigTypes_jstatic_LOGGING())
                    jtemp39 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N81068%jm_contains_1(jtemp39%f_JSPTAG)) then
                        call this%f_logUtil%jm_putF_3('Change Password', this, this%f_tagStrings%f_DO_START_TAG)
                    end if
                    end associate
                    if ((.not. this%jm_changePassword_0())) then
                        jtemp41 => this%f_pageContext%jm_getOut_0()
                        call jtemp41%jm_print_1('Password Change Attempt Failed.<p>')
                        jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                        return
                    else
                        jtemp40 => this%f_pageContext%jm_getOut_0()
                        call jtemp40%jm_print_1('Password Changed Successfully.<p>')
                        jresult = CustomTagSupport_jstatic_SKIP_BODY()
                        return
                    end if
                else if ((JR_compareTo(this%f_command, WeblisketSessionData_jstatic_INVALIDATESESSION()) == 0)) then
                    associate (jstatic_N80931 => LogConfigTypes_jstatic_LOGGING())
                    jtemp38 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80931%jm_contains_1(jtemp38%f_JSPTAG)) then
                        call this%f_logUtil%jm_putF_3('INVALIDATESESSION', this, this%f_tagStrings%f_DO_START_TAG)
                    end if
                    end associate
                    jresult = this%jm_invalidateSession_0()
                    return
                else
                    if (this%jm_isSessionOld_0()) then
                        if (this%jm_processInvalidation_0()) then
                            associate (jstatic_N78739 => LogConfigTypes_jstatic_LOGGING())
                            jtemp25 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N78739%jm_contains_1(jtemp25%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Processing Invalidation', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            jtemp26 => this%f_pageContext%jm_getOut_0()
                            call jtemp26%jm_print_1('Please login again.<p>')
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = TagSupport_jstatic_SKIP_BODY()
                                return
                            else
                                jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            end if
                        else
                            associate (jstatic_N78509 => LogConfigTypes_jstatic_LOGGING())
                            jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N78509%jm_contains_1(jtemp24%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Preparing session for invalidation', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = TagSupport_jstatic_SKIP_BODY()
                                return
                            else
                                jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            end if
                        end if
                    end if
                    jsc_N79019 = .false.
                    if (.not. jsc_N79019) then
                        jsc_N79019 = (JR_compareTo(this%f_userName, j_stringUtil%f_EMPTY_STRING) == 0)
                    end if
                    jsc_N79012 = (jsc_N79019)
                    if (jsc_N79012) then
                        jsc_N79094 = .false.
                        if (.not. jsc_N79094) then
                            jsc_N79094 = (JR_compareTo(this%f_password, j_stringUtil%f_EMPTY_STRING) == 0)
                        end if
                        jsc_N79012 = (jsc_N79094)
                    end if
                    jsc_N79004 = (jsc_N79012 .and. associated(this%f_roles))
                    if (jsc_N79004) then
                        jsc_N79004 = this%jm_isAuthenticationSessionValid_0()
                    end if
                    if (jsc_N79004) then
                        associate (jstatic_N79214 => LogConfigTypes_jstatic_LOGGING())
                        jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N79214%jm_contains_1(jtemp27%f_JSPTAG)) then
                            call this%f_logUtil%jm_putF_3('Authenticated session is valid', this, this%f_tagStrings%f_DO_START_TAG)
                        end if
                        end associate
                        if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                            jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                            return
                        else
                            jresult = TagSupport_jstatic_SKIP_BODY()
                            return
                        end if
                    end if
                    jsc_N79433 = (.true. .and. .true.)
                    if (jsc_N79433) then
                        jsc_N79433 = this%jm_processIfNewLogin_0()
                    end if
                    if (jsc_N79433) then
                        associate (jstatic_N79837 => LogConfigTypes_jstatic_LOGGING())
                        jtemp32 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N79837%jm_contains_1(jtemp32%f_JSPTAG)) then
                            call this%f_logUtil%jm_putF_3('Processing new login.', this, this%f_tagStrings%f_DO_START_TAG)
                        end if
                        end associate
                        if (this%jm_isRoleValid_0()) then
                            associate (jstatic_N80219 => LogConfigTypes_jstatic_LOGGING())
                            jtemp35 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N80219%jm_contains_1(jtemp35%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Role is valid - Processing new login', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            jtemp36 => this%f_pageContext%jm_getOut_0()
                            call jtemp36%jm_print_1(this%jm_validRole_0())
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            else
                                jresult = CustomTagSupport_jstatic_SKIP_BODY()
                                return
                            end if
                        else
                            associate (jstatic_N79970 => LogConfigTypes_jstatic_LOGGING())
                            jtemp33 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N79970%jm_contains_1(jtemp33%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Role is not valid - Processing new login', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            jtemp34 => this%f_pageContext%jm_getOut_0()
                            call jtemp34%jm_print_1(this%jm_invalidRole_0())
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = CustomTagSupport_jstatic_SKIP_BODY()
                                return
                            else
                                jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            end if
                        end if
                    else
                        associate (jstatic_N79507 => LogConfigTypes_jstatic_LOGGING())
                        jtemp28 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N79507%jm_contains_1(jtemp28%f_JSPTAG)) then
                            call this%f_logUtil%jm_putF_3('Invalid Login', this, this%f_tagStrings%f_DO_START_TAG)
                        end if
                        end associate
                        jsc_N79622 = .true.
                        if (jsc_N79622) then
                            jtemp29 => StringUtil_jm_getInstance_0()
                            jsc_N79622 = (JR_compareTo(this%f_userName, jtemp29%f_EMPTY_STRING) /= 0)
                        end if
                        jsc_N79614 = (jsc_N79622 .and. .true.)
                        if (jsc_N79614) then
                            jtemp30 => StringUtil_jm_getInstance_0()
                            jsc_N79614 = (JR_compareTo(this%f_password, jtemp30%f_EMPTY_STRING) /= 0)
                        end if
                        if (jsc_N79614) then
                            jtemp31 => this%f_pageContext%jm_getOut_0()
                            call jtemp31%jm_print_1('Sorry your username and/or password is invalid.<p>')
                        end if
                    end if
                    associate (jstatic_N80467 => LogConfigTypes_jstatic_LOGGING())
                    jtemp37 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80467%jm_contains_1(jtemp37%f_JSPTAG)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('Major authentication error - userName: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(this%f_userName)
                        jdiscardRef => j_stringBuffer%jm_append_1(' Password: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(this%f_password)
                        jdiscardRef => j_stringBuffer%jm_append_1(' Command: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(this%f_command)
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
                    end if
                    end associate
                    if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                        jresult = TagSupport_jstatic_SKIP_BODY()
                        return
                    else
                        jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                        return
                    end if
                end if
            end if
            jresult = CustomTagSupport_jstatic_SKIP_BODY()
            return
  end function
end module FileAuthenticationTag_m

function FileAuthenticationTag_jnew_0_jext() result(this)
  use FileAuthenticationTag_m, only: JObject, FileAuthenticationTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => FileAuthenticationTag_jnew_0()
end function

