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
module UserEmailEventsConfigurationMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TableMappingInterface_m
  use StdUtil_m
  use UserEmailEventsConfigurationInterface_m
  use UserEmailEventsConfigurationData_m
  implicit none

  type, extends(TableMappingInterface) :: UserEmailEventsConfigurationMapping
    class(UserEmailEventsConfigurationInterface), pointer :: f_userEmailEventsConfigurationInterface => null()
  contains
    procedure :: jm_toHashMap_0 => UserEmailEventsConfigurationMapping_jm_toHashMap_0
    procedure :: jm_getKey_0 => UserEmailEventsConfigurationMapping_jm_getKey_0
    procedure :: jm_toVector_0 => UserEmailEventsConfigurationMapping_jm_toVector_0
  end type


contains

  function UserEmailEventsConfigurationMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventsConfigurationMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventsConfigurationMapping)
      jresult => object
    end select
  end function

  recursive function UserEmailEventsConfigurationMapping_jnew_1(j_userEmailEventsConfigurationInterface) result(this)
    class(UserEmailEventsConfigurationInterface), target, optional :: j_userEmailEventsConfigurationInterface
    class(UserEmailEventsConfigurationMapping), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventsConfigurationMapping'
    
        this%f_userEmailEventsConfigurationInterface => j_userEmailEventsConfigurationInterface
  end function

  recursive function UserEmailEventsConfigurationMapping_jm_toHashMap_0(this) result(jresult)
    class(UserEmailEventsConfigurationMapping), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jresult => j_hashMap
        return
  end function

  recursive function UserEmailEventsConfigurationMapping_jm_getKey_0(this) result(jresult)
    class(UserEmailEventsConfigurationMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(UserEmailEventsConfigurationData_jstatic_NAME())
        return
  end function

  recursive function UserEmailEventsConfigurationMapping_jm_toVector_0(this) result(jresult)
    class(UserEmailEventsConfigurationMapping), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
        j_vector => BasicArrayListD_jnew_0()
        jresult => j_vector
        return
  end function
end module UserEmailEventsConfigurationMapping_m

