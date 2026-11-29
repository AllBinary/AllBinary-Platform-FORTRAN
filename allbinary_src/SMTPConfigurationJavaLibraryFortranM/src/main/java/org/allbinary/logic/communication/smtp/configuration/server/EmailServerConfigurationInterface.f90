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
module EmailServerConfigurationInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: EmailServerConfigurationInterface
  contains
    procedure :: jm_setSmtpServer_1 => EmailServerConfigurationInterface_jm_setSmtpServer_1
    procedure :: jm_getSmtpServer_0 => EmailServerConfigurationInterface_jm_getSmtpServer_0
    procedure :: jm_getAccountName_0 => EmailServerConfigurationInterface_jm_getAccountName_0
    procedure :: jm_setAccountName_1 => EmailServerConfigurationInterface_jm_setAccountName_1
    procedure :: jm_getPassword_0 => EmailServerConfigurationInterface_jm_getPassword_0
    procedure :: jm_setPassword_1 => EmailServerConfigurationInterface_jm_setPassword_1
    procedure :: jm_log_0 => EmailServerConfigurationInterface_jm_log_0
    procedure :: jm_toString_0 => EmailServerConfigurationInterface_jm_toString_0
  end type


contains

  function EmailServerConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailServerConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailServerConfigurationInterface)
      jresult => object
    end select
  end function

  function EmailServerConfigurationInterface_jnew_0() result(this)
    class(EmailServerConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'EmailServerConfigurationInterface'
  end function

  recursive subroutine EmailServerConfigurationInterface_jm_setSmtpServer_1(this, j_value)
    class(EmailServerConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.setSmtpServer'
  end subroutine

  recursive function EmailServerConfigurationInterface_jm_getSmtpServer_0(this) result(jresult)
    class(EmailServerConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.getSmtpServer'
  end function

  recursive function EmailServerConfigurationInterface_jm_getAccountName_0(this) result(jresult)
    class(EmailServerConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.getAccountName'
  end function

  recursive subroutine EmailServerConfigurationInterface_jm_setAccountName_1(this, j_accountName)
    class(EmailServerConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_accountName
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.setAccountName'
  end subroutine

  recursive function EmailServerConfigurationInterface_jm_getPassword_0(this) result(jresult)
    class(EmailServerConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.getPassword'
  end function

  recursive subroutine EmailServerConfigurationInterface_jm_setPassword_1(this, j_password)
    class(EmailServerConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_password
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.setPassword'
  end subroutine

  recursive subroutine EmailServerConfigurationInterface_jm_log_0(this)
    class(EmailServerConfigurationInterface), target :: this
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.log'
  end subroutine

  recursive function EmailServerConfigurationInterface_jm_toString_0(this) result(jresult)
    class(EmailServerConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: EmailServerConfigurationInterface.toString'
  end function
end module EmailServerConfigurationInterface_m

