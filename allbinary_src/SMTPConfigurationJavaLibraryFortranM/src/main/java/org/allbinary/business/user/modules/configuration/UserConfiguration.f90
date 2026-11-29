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
module UserConfiguration_m
  use JR_m
  use HashMap_m
  use EntryData_m
  use TimeCreated_m
  use TimeLastModified_m
  use UserEmailConfiguration_m
  use UserEmailConfigurationInterface_m
  use UserConfigurationInterface_m
  implicit none

  type, extends(UserConfigurationInterface) :: UserConfiguration
    class(UserEmailConfigurationInterface), pointer :: f_userEmailConfigurationInterface => null()
    class(TimeCreated), pointer :: f_timeCreated => null()
    class(TimeLastModified), pointer :: f_timeLastModified => null()
  contains
    procedure :: jm_getUserEmailConfigurationInterface_0 => UserConfiguration_jm_getUserEmailConfigurationInterface_0
    procedure :: jm_setUserEmailConfigurationInterface_1 => UserConfiguration_jm_setUserEmailConfigurationInterface_1
    procedure :: jm_getTimeCreated_0 => UserConfiguration_jm_getTimeCreated_0
    procedure :: jm_getTimeLastModified_0 => UserConfiguration_jm_getTimeLastModified_0
    procedure :: jm_setTimeCreated_1 => UserConfiguration_jm_setTimeCreated_1
    procedure :: jm_setTimeLastModified_1 => UserConfiguration_jm_setTimeLastModified_1
  end type


contains

  function UserConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserConfiguration)
      jresult => object
    end select
  end function

  recursive function UserConfiguration_jnew_0() result(this)
    class(UserConfiguration), pointer :: this
    allocate(this)
    this%jclass = 'UserConfiguration'
    
    
    
        this%f_userEmailConfigurationInterface => UserEmailConfigurationInterface_jcast(UserEmailConfiguration_jnew_0())
        this%f_timeCreated => TimeCreated_jnew_1(0)
        this%f_timeLastModified => TimeLastModified_jnew_1(0)
  end function

  recursive function UserConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(UserConfiguration), pointer :: this
    class(EntryData), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    allocate(this)
    this%jclass = 'UserConfiguration'
    
    
    
        this%f_userEmailConfigurationInterface => UserEmailConfigurationInterface_jcast(UserEmailConfiguration_jnew_1(j_hashMap))
        jtemp1 => EntryData_jm_getInstance_0()
        this%f_timeCreated => TimeCreated_jnew_1(JR_toString(j_hashMap%jm_get_1(jtemp1%f_TIMECREATED)))
        jtemp2 => EntryData_jm_getInstance_0()
        this%f_timeLastModified => TimeLastModified_jnew_1(JR_toString(j_hashMap%jm_get_1(jtemp2%f_LASTMODIFIED)))
  end function

  recursive function UserConfiguration_jm_getUserEmailConfigurationInterface_0(this) result(jresult)
    class(UserConfiguration), target :: this
    class(UserEmailConfigurationInterface), pointer :: jresult
        jresult => this%f_userEmailConfigurationInterface
        return
  end function

  recursive subroutine UserConfiguration_jm_setUserEmailConfigurationInterface_1(this, j_userEmailConfigurationInterface)
    class(UserConfiguration), target :: this
    class(UserEmailConfigurationInterface), target, optional :: j_userEmailConfigurationInterface
        this%f_userEmailConfigurationInterface => j_userEmailConfigurationInterface
  end subroutine

  recursive function UserConfiguration_jm_getTimeCreated_0(this) result(jresult)
    class(UserConfiguration), target :: this
    class(TimeCreated), pointer :: jresult
        jresult => this%f_timeCreated
        return
  end function

  recursive function UserConfiguration_jm_getTimeLastModified_0(this) result(jresult)
    class(UserConfiguration), target :: this
    class(TimeLastModified), pointer :: jresult
        jresult => this%f_timeLastModified
        return
  end function

  recursive subroutine UserConfiguration_jm_setTimeCreated_1(this, j_timeCreated)
    class(UserConfiguration), target :: this
    class(TimeCreated), target, optional :: j_timeCreated
        this%f_timeCreated => j_timeCreated
  end subroutine

  recursive subroutine UserConfiguration_jm_setTimeLastModified_1(this, j_timeLastModified)
    class(UserConfiguration), target :: this
    class(TimeLastModified), target, optional :: j_timeLastModified
        this%f_timeLastModified => j_timeLastModified
  end subroutine
end module UserConfiguration_m

