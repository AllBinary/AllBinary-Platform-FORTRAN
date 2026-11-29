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
! package org.allbinary.logic.communication.smtp.configuration.user
module UserEmailConfigurationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UserEmailConfigurationData
  end type

  character(len=:), allocatable, save :: UserEmailConfigurationData_jcell_NAME
  logical, save :: UserEmailConfigurationData_jset_NAME = .false.

contains

  function UserEmailConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailConfigurationData)
      jresult => object
    end select
  end function

  function UserEmailConfigurationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserEmailConfigurationData_jset_NAME) then
      UserEmailConfigurationData_jset_NAME = .true.
      UserEmailConfigurationData_jcell_NAME = 'USER_EMAIL_CONFIGURATION_NAME'
    end if
    jresult = UserEmailConfigurationData_jcell_NAME
  end function

  subroutine UserEmailConfigurationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserEmailConfigurationData_jset_NAME = .true.
    UserEmailConfigurationData_jcell_NAME = jvalue
  end subroutine

  recursive function UserEmailConfigurationData_jnew_0() result(this)
    class(UserEmailConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailConfigurationData'
        continue
  end function
end module UserEmailConfigurationData_m

