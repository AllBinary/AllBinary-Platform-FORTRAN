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
module AuthenticationTag_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use AuthenticationHelperFactory_m
  use AuthenticationRequestHelperFactory_m
  use StdUtil_m
  use AbResponseHandler_m
  use WeblisketSessionData_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Boolean_m
  implicit none

  type, extends(CustomTagSupport) :: AuthenticationTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_userName
    character(len=:), allocatable :: f_password
    character(len=:), allocatable :: f_newPassword
    class(BasicArrayList), pointer :: f_roles => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_setCommand_1 => AuthenticationTag_jm_setCommand_1
    procedure :: jm_setUserName_1 => AuthenticationTag_jm_setUserName_1
    procedure :: jm_setPassword_1 => AuthenticationTag_jm_setPassword_1
    procedure :: jm_setNewPassword_1 => AuthenticationTag_jm_setNewPassword_1
    procedure :: jm_setRoles_1 => AuthenticationTag_jm_setRoles_1
    procedure :: jm_changePassword_0 => AuthenticationTag_jm_changePassword_0
    procedure :: jm_newPassword_0 => AuthenticationTag_jm_newPassword_0
    procedure :: jm_invalidateSession_0 => AuthenticationTag_jm_invalidateSession_0
    procedure :: jm_isSessionOld_0 => AuthenticationTag_jm_isSessionOld_0
    procedure :: jm_isRoleValid_0 => AuthenticationTag_jm_isRoleValid_0
    procedure :: jm_validRole_0 => AuthenticationTag_jm_validRole_0
    procedure :: jm_invalidRole_0 => AuthenticationTag_jm_invalidRole_0
    procedure :: jm_isAuthenticationSessionValid_0 => AuthenticationTag_jm_isAuthenticationSessionValid_0
    procedure :: jm_processIfNewLogin_0 => AuthenticationTag_jm_processIfNewLogin_0
    procedure :: jm_processInvalidation_0 => AuthenticationTag_jm_processInvalidation_0
    procedure :: jm_doStartTag_0 => AuthenticationTag_jm_doStartTag_0
  end type


contains

  function AuthenticationTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AuthenticationTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AuthenticationTag)
      jresult => object
    end select
  end function

  recursive function AuthenticationTag_jnew_0() result(this)
    class(AuthenticationTag), pointer :: this
    class(StringUtil), pointer :: j_stringUtil
    allocate(this)
    this%jclass = 'AuthenticationTag'
    this%f_command = ''
    this%f_userName = ''
    this%f_password = ''
    this%f_newPassword = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        j_stringUtil => StringUtil_jm_getInstance_0()
        this%f_userName = j_stringUtil%f_EMPTY_STRING
        this%f_password = j_stringUtil%f_EMPTY_STRING
  end function

  recursive subroutine AuthenticationTag_jm_setCommand_1(this, j_command)
    class(AuthenticationTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine AuthenticationTag_jm_setUserName_1(this, j_userName)
    class(AuthenticationTag), target :: this
    character(len=*), intent(in) :: j_userName
        this%f_userName = j_userName
  end subroutine

  recursive subroutine AuthenticationTag_jm_setPassword_1(this, j_value)
    class(AuthenticationTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_password = j_value
  end subroutine

  recursive subroutine AuthenticationTag_jm_setNewPassword_1(this, j_value)
    class(AuthenticationTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_newPassword = j_value
  end subroutine

  recursive subroutine AuthenticationTag_jm_setRoles_1(this, j_values)
    class(AuthenticationTag), target :: this
    class(BasicArrayList), target, optional :: j_values
        this%f_roles => j_values
  end subroutine

  recursive function AuthenticationTag_jm_changePassword_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    logical :: j_result
    class(AuthenticationRequestHelperFactory), pointer :: jtemp1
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
            jtemp1 => AuthenticationRequestHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('changePassword', null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function AuthenticationTag_jm_newPassword_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    logical :: j_result
    class(AuthenticationRequestHelperFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp3 => AuthenticationRequestHelperFactory_jnew_0()
            j_anyType => jtemp3%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('newPassword', null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function AuthenticationTag_jm_invalidateSession_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    integer(4) :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    integer(4) :: j_resultInteger
    class(AuthenticationHelperFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp5 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp5%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('invalidateSession', null())
            j_resultInteger = JR_unboxInt(j_method%jm_invoke_2(j_anyType, null()))
            jresult = int(j_resultInteger, 4)
            return
  end function

  recursive function AuthenticationTag_jm_isSessionOld_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    logical :: j_resultBoolean
    class(AuthenticationHelperFactory), pointer :: jtemp7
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
            jtemp7 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp7%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('isSessionOld', null())
            j_resultBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_resultBoolean
            return
  end function

  recursive function AuthenticationTag_jm_isRoleValid_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    type(JRef), allocatable :: j_methodParams(:)
    class(Method), pointer :: j_method
    type(JRef), allocatable :: j_methodArgs(:)
    logical :: j_resultBoolean
    class(AuthenticationRequestHelperFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp9 => AuthenticationRequestHelperFactory_jnew_0()
            j_anyType => jtemp9%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_methodParams = [JString :: JString(JR_className(this%f_userName)), JString(JR_className(this%f_password)), JString(JR_className(this%f_roles))]
            j_method => j_addressHelperClass%jm_getMethod_2('isRoleValid', j_methodParams)
            j_methodArgs = [JRef :: JRef(this%f_userName), JRef(this%f_password), JRef(this%f_roles)]
            j_resultBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, j_methodArgs))
            jresult = j_resultBoolean
            return
  end function

  recursive function AuthenticationTag_jm_validRole_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AuthenticationHelperFactory), pointer :: jtemp11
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
            jtemp11 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp11%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('validRole', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function AuthenticationTag_jm_invalidRole_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(AuthenticationHelperFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp13 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp13%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('invalidRole', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function AuthenticationTag_jm_isAuthenticationSessionValid_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    type(JRef), allocatable :: j_methodParams(:)
    class(Method), pointer :: j_method
    type(JRef), allocatable :: j_methodArgs(:)
    logical :: j_resultBoolean
    class(AuthenticationHelperFactory), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp15 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp15%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_methodParams = [JString :: JString(JR_className(this%f_roles))]
            j_method => j_addressHelperClass%jm_getMethod_2('isAuthenticationSessionValid', j_methodParams)
            j_methodArgs = [JRef :: JRef(this%f_roles)]
            j_resultBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, j_methodArgs))
            jresult = j_resultBoolean
            return
  end function

  recursive function AuthenticationTag_jm_processIfNewLogin_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    type(JRef), allocatable :: j_methodParams(:)
    class(Method), pointer :: j_method
    type(JRef), allocatable :: j_methodArgs(:)
    logical :: j_resultBoolean
    class(AuthenticationHelperFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp17 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp17%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_methodParams = [JString :: JString(JR_className(this%f_userName)), JString(JR_className(this%f_password))]
            j_method => j_helperClass%jm_getMethod_2('processIfNewLogin', j_methodParams)
            j_methodArgs = [JRef :: JRef(this%f_userName), JRef(this%f_password)]
            j_resultBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, j_methodArgs))
            jresult = j_resultBoolean
            return
  end function

  recursive function AuthenticationTag_jm_processInvalidation_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    logical :: j_resultBoolean
    class(AuthenticationHelperFactory), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp19 => AuthenticationHelperFactory_jnew_0()
            j_anyType => jtemp19%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('processInvalidation', null())
            j_resultBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_resultBoolean
            return
  end function

  recursive function AuthenticationTag_jm_doStartTag_0(this) result(jresult)
    class(AuthenticationTag), target :: this
    integer(4) :: jresult
    class(StringUtil), pointer :: j_stringUtil
    class(HttpServletRequest), pointer :: j_request
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(StdUtil), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(LogConfigTypeFactory), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(LogConfigTypeFactory), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(StringMaker), pointer :: jtemp38
    class(StringMaker), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(StringMaker), pointer :: jtemp41
    class(LogConfigTypeFactory), pointer :: jtemp42
    class(LogConfigTypeFactory), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    class(JObject), pointer :: jtemp45
    class(LogConfigTypeFactory), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    logical :: jsc_N78936
    logical :: jsc_N78944
    logical :: jsc_N78951
    logical :: jsc_N79026
    logical :: jsc_N79362
    logical :: jsc_N79540
    logical :: jsc_N79548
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
            associate (jstatic_N77893 => LogConfigTypes_jstatic_LOGGING())
            jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77893%jm_contains_1(jtemp21%f_JSPTAG)) then
                j_request => HttpServletRequest_jcast(this%f_pageContext%jm_getRequest_0())
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1(' Request URI: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_request%jm_getRequestURI_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            if (.true.) then
                jtemp22 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp22%jm_createHashMap_0()
                if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_NEWPASSWORD()) == 0)) then
                    associate (jstatic_N81103 => LogConfigTypes_jstatic_LOGGING())
                    jtemp46 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N81103%jm_contains_1(jtemp46%f_JSPTAG)) then
                        call this%f_logUtil%jm_putF_3('New Password', this, this%f_tagStrings%f_DO_START_TAG)
                    end if
                    end associate
                    if ((.not. this%jm_newPassword_0())) then
                        jtemp48 => this%f_pageContext%jm_getOut_0()
                        call jtemp48%jm_print_1('New Password Request Failed.<p/>')
                        jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                        return
                    else
                        jtemp47 => this%f_pageContext%jm_getOut_0()
                        call jtemp47%jm_print_1('New Password Was Sent.<p/>')
                        jresult = CustomTagSupport_jstatic_SKIP_BODY()
                        return
                    end if
                else if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_CHANGEPASSWORD()) == 0)) then
                    associate (jstatic_N80856 => LogConfigTypes_jstatic_LOGGING())
                    jtemp43 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80856%jm_contains_1(jtemp43%f_JSPTAG)) then
                        call this%f_logUtil%jm_putF_3('Change Password', this, this%f_tagStrings%f_DO_START_TAG)
                    end if
                    end associate
                    if ((.not. this%jm_changePassword_0())) then
                        jtemp45 => this%f_pageContext%jm_getOut_0()
                        call jtemp45%jm_print_1('Password Change Attempt Failed.<p/>')
                        jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                        return
                    else
                        jtemp44 => this%f_pageContext%jm_getOut_0()
                        call jtemp44%jm_print_1('Password Changed Successfully.<p/>')
                        jresult = CustomTagSupport_jstatic_SKIP_BODY()
                        return
                    end if
                else if ((JR_compareTo(this%f_command, WeblisketSessionData_jstatic_INVALIDATESESSION()) == 0)) then
                    associate (jstatic_N80722 => LogConfigTypes_jstatic_LOGGING())
                    jtemp42 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80722%jm_contains_1(jtemp42%f_JSPTAG)) then
                        call this%f_logUtil%jm_putF_3('INVALIDATESESSION', this, this%f_tagStrings%f_DO_START_TAG)
                    end if
                    end associate
                    jresult = this%jm_invalidateSession_0()
                    return
                else
                    if (this%jm_isSessionOld_0()) then
                        if (this%jm_processInvalidation_0()) then
                            associate (jstatic_N78674 => LogConfigTypes_jstatic_LOGGING())
                            jtemp24 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N78674%jm_contains_1(jtemp24%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Processing Invalidation', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            jtemp25 => this%f_pageContext%jm_getOut_0()
                            call jtemp25%jm_print_1('Please login again.<p>')
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = TagSupport_jstatic_SKIP_BODY()
                                return
                            else
                                jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            end if
                        else
                            associate (jstatic_N78447 => LogConfigTypes_jstatic_LOGGING())
                            jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N78447%jm_contains_1(jtemp23%f_JSPTAG)) then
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
                    jsc_N78951 = .false.
                    if (.not. jsc_N78951) then
                        jsc_N78951 = (JR_compareTo(this%f_userName, j_stringUtil%f_EMPTY_STRING) == 0)
                    end if
                    jsc_N78944 = (jsc_N78951)
                    if (jsc_N78944) then
                        jsc_N79026 = .false.
                        if (.not. jsc_N79026) then
                            jsc_N79026 = (JR_compareTo(this%f_password, j_stringUtil%f_EMPTY_STRING) == 0)
                        end if
                        jsc_N78944 = (jsc_N79026)
                    end if
                    jsc_N78936 = (jsc_N78944 .and. associated(this%f_roles))
                    if (jsc_N78936) then
                        jsc_N78936 = this%jm_isAuthenticationSessionValid_0()
                    end if
                    if (jsc_N78936) then
                        associate (jstatic_N79146 => LogConfigTypes_jstatic_LOGGING())
                        jtemp26 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N79146%jm_contains_1(jtemp26%f_JSPTAG)) then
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
                    jsc_N79362 = (.true. .and. .true.)
                    if (jsc_N79362) then
                        jsc_N79362 = this%jm_processIfNewLogin_0()
                    end if
                    if (jsc_N79362) then
                        associate (jstatic_N79747 => LogConfigTypes_jstatic_LOGGING())
                        jtemp29 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N79747%jm_contains_1(jtemp29%f_JSPTAG)) then
                            call this%f_logUtil%jm_putF_3('Processing new login.', this, this%f_tagStrings%f_DO_START_TAG)
                        end if
                        end associate
                        if (this%jm_isRoleValid_0()) then
                            associate (jstatic_N80123 => LogConfigTypes_jstatic_LOGGING())
                            jtemp32 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N80123%jm_contains_1(jtemp32%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Role is valid - Processing new login', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            jtemp33 => this%f_pageContext%jm_getOut_0()
                            call jtemp33%jm_print_1(this%jm_validRole_0())
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            else
                                jresult = CustomTagSupport_jstatic_SKIP_BODY()
                                return
                            end if
                        else
                            associate (jstatic_N79877 => LogConfigTypes_jstatic_LOGGING())
                            jtemp30 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N79877%jm_contains_1(jtemp30%f_JSPTAG)) then
                                call this%f_logUtil%jm_putF_3('Role is not valid - Processing new login', this, this%f_tagStrings%f_DO_START_TAG)
                            end if
                            end associate
                            jtemp31 => this%f_pageContext%jm_getOut_0()
                            call jtemp31%jm_print_1(this%jm_invalidRole_0())
                            if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESSBODYIFAUTHENTICATED()) == 0)) then
                                jresult = CustomTagSupport_jstatic_SKIP_BODY()
                                return
                            else
                                jresult = CustomTagSupport_jstatic_EVAL_BODY_INCLUDE()
                                return
                            end if
                        end if
                    else
                        associate (jstatic_N79436 => LogConfigTypes_jstatic_LOGGING())
                        jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N79436%jm_contains_1(jtemp27%f_JSPTAG)) then
                            call this%f_logUtil%jm_putF_3('Invalid Login', this, this%f_tagStrings%f_DO_START_TAG)
                        end if
                        end associate
                        jsc_N79548 = .true.
                        if (jsc_N79548) then
                            jsc_N79548 = (JR_compareTo(this%f_userName, j_stringUtil%f_EMPTY_STRING) /= 0)
                        end if
                        jsc_N79540 = (jsc_N79548 .and. .true.)
                        if (jsc_N79540) then
                            jsc_N79540 = (JR_compareTo(this%f_password, j_stringUtil%f_EMPTY_STRING) /= 0)
                        end if
                        if (jsc_N79540) then
                            jtemp28 => this%f_pageContext%jm_getOut_0()
                            call jtemp28%jm_print_1('Sorry your username and/or password is invalid.<p/>')
                        end if
                    end if
                    associate (jstatic_N80368 => LogConfigTypes_jstatic_LOGGING())
                    jtemp34 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N80368%jm_contains_1(jtemp34%f_JSPTAG)) then
                        jtemp41 => StringMaker_jnew_0()
                        jtemp40 => jtemp41%jm_append_1('Major authentication error - userName: ')
                        jtemp39 => jtemp40%jm_append_1(this%f_userName)
                        jtemp38 => jtemp39%jm_append_1(' Password: ')
                        jtemp37 => jtemp38%jm_append_1(this%f_password)
                        jtemp36 => jtemp37%jm_append_1(' Command: ')
                        jtemp35 => jtemp36%jm_append_1(this%f_command)
                        call this%f_logUtil%jm_putF_3(jtemp35%jm_toString_0(), this, this%f_tagStrings%f_DO_START_TAG)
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
end module AuthenticationTag_m

function AuthenticationTag_jnew_0_jext() result(this)
  use AuthenticationTag_m, only: JObject, AuthenticationTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AuthenticationTag_jnew_0()
end function

