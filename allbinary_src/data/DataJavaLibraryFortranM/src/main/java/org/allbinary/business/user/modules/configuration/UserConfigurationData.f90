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
! package org.allbinary.business.user.modules.configuration
module UserConfigurationData_m
  use JR_m
  use CommonDataFileStrings_m
  implicit none

  type, extends(JObject) :: UserConfigurationData
  end type

  character(len=:), allocatable, save :: UserConfigurationData_jcell_NAME
  logical, save :: UserConfigurationData_jset_NAME = .false.
  character(len=:), allocatable, save :: UserConfigurationData_jcell_UNCRYPTED_EXTENSION
  logical, save :: UserConfigurationData_jset_UNCRYPTED_EXTENSION = .false.
  character(len=:), allocatable, save :: UserConfigurationData_jcell_ENCRYPTED_EXTENSION
  logical, save :: UserConfigurationData_jset_ENCRYPTED_EXTENSION = .false.

contains

  function UserConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserConfigurationData)
      jresult => object
    end select
  end function

  function UserConfigurationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserConfigurationData_jset_NAME) then
      UserConfigurationData_jset_NAME = .true.
      UserConfigurationData_jcell_NAME = 'USER_CONFIGURATION_NAME'
    end if
    jresult = UserConfigurationData_jcell_NAME
  end function

  subroutine UserConfigurationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UserConfigurationData_jset_NAME = .true.
    UserConfigurationData_jcell_NAME = jvalue
  end subroutine

  function UserConfigurationData_jstatic_UNCRYPTED_EXTENSION() result(jresult)
    character(len=:), allocatable :: jresult
    class(CommonDataFileStrings), pointer :: jtemp1
    if (.not. UserConfigurationData_jset_UNCRYPTED_EXTENSION) then
      UserConfigurationData_jset_UNCRYPTED_EXTENSION = .true.
      jtemp1 => CommonDataFileStrings_jm_getInstance_0()
    UserConfigurationData_jcell_UNCRYPTED_EXTENSION = jtemp1%f_UNCRYPTED_EXTENSION
    end if
    jresult = UserConfigurationData_jcell_UNCRYPTED_EXTENSION
  end function

  subroutine UserConfigurationData_jsetstatic_UNCRYPTED_EXTENSION(jvalue)
    character(len=*), intent(in) :: jvalue
    UserConfigurationData_jset_UNCRYPTED_EXTENSION = .true.
    UserConfigurationData_jcell_UNCRYPTED_EXTENSION = jvalue
  end subroutine

  function UserConfigurationData_jstatic_ENCRYPTED_EXTENSION() result(jresult)
    character(len=:), allocatable :: jresult
    class(CommonDataFileStrings), pointer :: jtemp2
    if (.not. UserConfigurationData_jset_ENCRYPTED_EXTENSION) then
      UserConfigurationData_jset_ENCRYPTED_EXTENSION = .true.
      jtemp2 => CommonDataFileStrings_jm_getInstance_0()
    UserConfigurationData_jcell_ENCRYPTED_EXTENSION = jtemp2%f_ENCRYPTED_EXTENSION
    end if
    jresult = UserConfigurationData_jcell_ENCRYPTED_EXTENSION
  end function

  subroutine UserConfigurationData_jsetstatic_ENCRYPTED_EXTENSION(jvalue)
    character(len=*), intent(in) :: jvalue
    UserConfigurationData_jset_ENCRYPTED_EXTENSION = .true.
    UserConfigurationData_jcell_ENCRYPTED_EXTENSION = jvalue
  end subroutine

  recursive function UserConfigurationData_jnew_0() result(this)
    class(UserConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'UserConfigurationData'
        continue
  end function
end module UserConfigurationData_m

