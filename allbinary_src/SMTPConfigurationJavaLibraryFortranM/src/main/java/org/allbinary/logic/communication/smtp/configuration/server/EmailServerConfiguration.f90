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
! package org.allbinary.logic.communication.smtp.configuration.server
module EmailServerConfiguration_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use StringUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use EmailServerConfigurationInterface_m
  use EmailServerConfigurationData_m
  implicit none

  type, extends(EmailServerConfigurationInterface) :: EmailServerConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_accountName
    character(len=:), allocatable :: f_password
    character(len=:), allocatable :: f_smtpServer
  contains
    procedure :: jm_setSmtpServer_1 => EmailServerConfiguration_jm_setSmtpServer_1
    procedure :: jm_getSmtpServer_0 => EmailServerConfiguration_jm_getSmtpServer_0
    procedure :: jm_getAccountName_0 => EmailServerConfiguration_jm_getAccountName_0
    procedure :: jm_setAccountName_1 => EmailServerConfiguration_jm_setAccountName_1
    procedure :: jm_getPassword_0 => EmailServerConfiguration_jm_getPassword_0
    procedure :: jm_setPassword_1 => EmailServerConfiguration_jm_setPassword_1
    procedure :: jm_log_0 => EmailServerConfiguration_jm_log_0
    procedure :: jm_toString_0 => EmailServerConfiguration_jm_toString_0
  end type


contains

  function EmailServerConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailServerConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailServerConfiguration)
      jresult => object
    end select
  end function

  recursive function EmailServerConfiguration_jnew_0() result(this)
    class(EmailServerConfiguration), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'EmailServerConfiguration'
    this%f_accountName = ''
    this%f_password = ''
    this%f_smtpServer = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        associate (jstatic_N68515 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68515%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp2 => StringUtil_jm_getInstance_0()
        call this%jm_setSmtpServer_1(jtemp2%f_EMPTY_STRING)
  end function

  recursive function EmailServerConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(EmailServerConfiguration), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'EmailServerConfiguration'
    this%f_accountName = ''
    this%f_password = ''
    this%f_smtpServer = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        associate (jstatic_N68752 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68752%jm_contains_1(jtemp3%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, 'EmailServerConfiguration(HashMap)')
        end if
        end associate
        call this%jm_setAccountName_1(JR_toString(j_hashMap%jm_get_1(EmailServerConfigurationData_jstatic_ACCOUNT())))
        call this%jm_setPassword_1(JR_toString(j_hashMap%jm_get_1(EmailServerConfigurationData_jstatic_PASSWORD())))
        call this%jm_setSmtpServer_1(JR_toString(j_hashMap%jm_get_1(EmailServerConfigurationData_jstatic_SERVER())))
        call this%jm_log_0()
  end function

  recursive function EmailServerConfiguration_jnew_3(j_account, j_password, j_server) result(this)
    character(len=*), intent(in) :: j_account
    character(len=*), intent(in) :: j_password
    character(len=*), intent(in) :: j_server
    class(EmailServerConfiguration), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'EmailServerConfiguration'
    this%f_accountName = ''
    this%f_password = ''
    this%f_smtpServer = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        associate (jstatic_N69165 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69165%jm_contains_1(jtemp4%f_EMAILLOGGING)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, 'EmailServerConfiguration(HashMap)')
        end if
        end associate
        call this%jm_setAccountName_1(j_account)
        call this%jm_setPassword_1(j_password)
        call this%jm_setSmtpServer_1(j_server)
        call this%jm_log_0()
  end function

  recursive subroutine EmailServerConfiguration_jm_setSmtpServer_1(this, j_value)
    class(EmailServerConfiguration), target :: this
    character(len=*), intent(in) :: j_value
        this%f_smtpServer = j_value
  end subroutine

  recursive function EmailServerConfiguration_jm_getSmtpServer_0(this) result(jresult)
    class(EmailServerConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_smtpServer
        return
  end function

  recursive function EmailServerConfiguration_jm_getAccountName_0(this) result(jresult)
    class(EmailServerConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_accountName
        return
  end function

  recursive subroutine EmailServerConfiguration_jm_setAccountName_1(this, j_accountName)
    class(EmailServerConfiguration), target :: this
    character(len=*), intent(in) :: j_accountName
        this%f_accountName = j_accountName
  end subroutine

  recursive function EmailServerConfiguration_jm_getPassword_0(this) result(jresult)
    class(EmailServerConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_password
        return
  end function

  recursive subroutine EmailServerConfiguration_jm_setPassword_1(this, j_password)
    class(EmailServerConfiguration), target :: this
    character(len=*), intent(in) :: j_password
        this%f_password = j_password
  end subroutine

  recursive subroutine EmailServerConfiguration_jm_log_0(this)
    class(EmailServerConfiguration), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N69849 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69849%jm_contains_1(jtemp5%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%jm_toString_0(), this, 'EmailServerConfiguration')
        end if
        end associate
  end subroutine

  recursive function EmailServerConfiguration_jm_toString_0(this) result(jresult)
    class(EmailServerConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = ((((((JR_unescape('Email Server Configuration:\n') // JR_unescape('Smtp Server: \n')) // JR_toString(this%jm_getSmtpServer_0())) // JR_unescape('\nAccount Name: ')) // JR_toString(this%jm_getAccountName_0())) // JR_unescape('\nPassword: ')) // JR_toString(this%jm_getPassword_0()))
        return
  end function
end module EmailServerConfiguration_m

