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
module UserEmailEventsConfigurationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UserEmailEventsConfigurationData
  end type

  character(len=:), allocatable, save :: UserEmailEventsConfigurationData_jcell_NAME
  logical, save :: UserEmailEventsConfigurationData_jset_NAME = .false.

contains

  function UserEmailEventsConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventsConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventsConfigurationData)
      jresult => object
    end select
  end function

  function UserEmailEventsConfigurationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserEmailEventsConfigurationData_jset_NAME) then
      UserEmailEventsConfigurationData_jset_NAME = .true.
      UserEmailEventsConfigurationData_jcell_NAME = 'EMAIL_EVENTS_CONFIGURATION_NAME'
    end if
    jresult = UserEmailEventsConfigurationData_jcell_NAME
  end function

  subroutine UserEmailEventsConfigurationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserEmailEventsConfigurationData_jset_NAME = .true.
    UserEmailEventsConfigurationData_jcell_NAME = jvalue
  end subroutine

  recursive function UserEmailEventsConfigurationData_jnew_0() result(this)
    class(UserEmailEventsConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventsConfigurationData'
        continue
  end function
end module UserEmailEventsConfigurationData_m

