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
! package org.allbinary.logic.communication.smtp.configuration.user.event
module UserEmailEventConfigurationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UserEmailEventConfigurationData
  end type

  character(len=:), allocatable, save :: UserEmailEventConfigurationData_jcell_NAME
  logical, save :: UserEmailEventConfigurationData_jset_NAME = .false.
  character(len=:), allocatable, save :: UserEmailEventConfigurationData_jcell_LISTENER_CLASSPATH
  logical, save :: UserEmailEventConfigurationData_jset_LISTENER_CLASSPATH = .false.

contains

  function UserEmailEventConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventConfigurationData)
      jresult => object
    end select
  end function

  function UserEmailEventConfigurationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserEmailEventConfigurationData_jset_NAME) then
      UserEmailEventConfigurationData_jset_NAME = .true.
      UserEmailEventConfigurationData_jcell_NAME = 'EMAIL_EVENT_CONFIGURATION_NAME'
    end if
    jresult = UserEmailEventConfigurationData_jcell_NAME
  end function

  subroutine UserEmailEventConfigurationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserEmailEventConfigurationData_jset_NAME = .true.
    UserEmailEventConfigurationData_jcell_NAME = jvalue
  end subroutine

  function UserEmailEventConfigurationData_jstatic_LISTENER_CLASSPATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserEmailEventConfigurationData_jset_LISTENER_CLASSPATH) then
      UserEmailEventConfigurationData_jset_LISTENER_CLASSPATH = .true.
      UserEmailEventConfigurationData_jcell_LISTENER_CLASSPATH = 'EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH'
    end if
    jresult = UserEmailEventConfigurationData_jcell_LISTENER_CLASSPATH
  end function

  subroutine UserEmailEventConfigurationData_jsetstatic_LISTENER_CLASSPATH(jvalue)
    character(len=*), intent(in) :: jvalue
    UserEmailEventConfigurationData_jset_LISTENER_CLASSPATH = .true.
    UserEmailEventConfigurationData_jcell_LISTENER_CLASSPATH = jvalue
  end subroutine

  recursive function UserEmailEventConfigurationData_jnew_0() result(this)
    class(UserEmailEventConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventConfigurationData'
        continue
  end function
end module UserEmailEventConfigurationData_m

