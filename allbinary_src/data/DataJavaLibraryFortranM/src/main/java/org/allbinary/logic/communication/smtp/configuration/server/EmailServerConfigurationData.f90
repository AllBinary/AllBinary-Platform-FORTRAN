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
module EmailServerConfigurationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: EmailServerConfigurationData
  end type

  character(len=:), allocatable, save :: EmailServerConfigurationData_jcell_NAME
  logical, save :: EmailServerConfigurationData_jset_NAME = .false.
  character(len=:), allocatable, save :: EmailServerConfigurationData_jcell_SERVER
  logical, save :: EmailServerConfigurationData_jset_SERVER = .false.
  character(len=:), allocatable, save :: EmailServerConfigurationData_jcell_ACCOUNT
  logical, save :: EmailServerConfigurationData_jset_ACCOUNT = .false.
  character(len=:), allocatable, save :: EmailServerConfigurationData_jcell_PASSWORD
  logical, save :: EmailServerConfigurationData_jset_PASSWORD = .false.

contains

  function EmailServerConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailServerConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailServerConfigurationData)
      jresult => object
    end select
  end function

  function EmailServerConfigurationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailServerConfigurationData_jset_NAME) then
      EmailServerConfigurationData_jset_NAME = .true.
      EmailServerConfigurationData_jcell_NAME = 'EMAIL_SERVER_CONFIGURATION_NAME'
    end if
    jresult = EmailServerConfigurationData_jcell_NAME
  end function

  subroutine EmailServerConfigurationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailServerConfigurationData_jset_NAME = .true.
    EmailServerConfigurationData_jcell_NAME = jvalue
  end subroutine

  function EmailServerConfigurationData_jstatic_SERVER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailServerConfigurationData_jset_SERVER) then
      EmailServerConfigurationData_jset_SERVER = .true.
      EmailServerConfigurationData_jcell_SERVER = 'EMAIL_SERVER_CONFIGURATION_SERVER'
    end if
    jresult = EmailServerConfigurationData_jcell_SERVER
  end function

  subroutine EmailServerConfigurationData_jsetstatic_SERVER(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailServerConfigurationData_jset_SERVER = .true.
    EmailServerConfigurationData_jcell_SERVER = jvalue
  end subroutine

  function EmailServerConfigurationData_jstatic_ACCOUNT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailServerConfigurationData_jset_ACCOUNT) then
      EmailServerConfigurationData_jset_ACCOUNT = .true.
      EmailServerConfigurationData_jcell_ACCOUNT = 'EMAIL_SERVER_CONFIGURATION_ACCOUNT'
    end if
    jresult = EmailServerConfigurationData_jcell_ACCOUNT
  end function

  subroutine EmailServerConfigurationData_jsetstatic_ACCOUNT(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailServerConfigurationData_jset_ACCOUNT = .true.
    EmailServerConfigurationData_jcell_ACCOUNT = jvalue
  end subroutine

  function EmailServerConfigurationData_jstatic_PASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. EmailServerConfigurationData_jset_PASSWORD) then
      EmailServerConfigurationData_jset_PASSWORD = .true.
      EmailServerConfigurationData_jcell_PASSWORD = 'EMAIL_SERVER_CONFIGURATION_PASSWORD'
    end if
    jresult = EmailServerConfigurationData_jcell_PASSWORD
  end function

  subroutine EmailServerConfigurationData_jsetstatic_PASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    EmailServerConfigurationData_jset_PASSWORD = .true.
    EmailServerConfigurationData_jcell_PASSWORD = jvalue
  end subroutine

  recursive function EmailServerConfigurationData_jnew_0() result(this)
    class(EmailServerConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'EmailServerConfigurationData'
        continue
  end function
end module EmailServerConfigurationData_m

