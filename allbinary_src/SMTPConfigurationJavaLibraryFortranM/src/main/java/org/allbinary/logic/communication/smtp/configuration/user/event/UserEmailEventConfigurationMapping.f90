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
module UserEmailEventConfigurationMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TableMappingInterface_m
  use StdUtil_m
  use UserEmailEventConfigurationInterface_m
  use UserEmailEventConfigurationData_m
  implicit none

  type, extends(TableMappingInterface) :: UserEmailEventConfigurationMapping
    class(UserEmailEventConfigurationInterface), pointer :: f_userEmailEventConfigurationInterface => null()
  contains
    procedure :: jm_toHashMap_0 => UserEmailEventConfigurationMapping_jm_toHashMap_0
    procedure :: jm_getKey_0 => UserEmailEventConfigurationMapping_jm_getKey_0
    procedure :: jm_toVector_0 => UserEmailEventConfigurationMapping_jm_toVector_0
  end type


contains

  function UserEmailEventConfigurationMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventConfigurationMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventConfigurationMapping)
      jresult => object
    end select
  end function

  recursive function UserEmailEventConfigurationMapping_jnew_1(j_userEmailEventConfigurationInterface) result(this)
    class(UserEmailEventConfigurationInterface), target, optional :: j_userEmailEventConfigurationInterface
    class(UserEmailEventConfigurationMapping), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventConfigurationMapping'
    
        this%f_userEmailEventConfigurationInterface => j_userEmailEventConfigurationInterface
  end function

  recursive function UserEmailEventConfigurationMapping_jm_toHashMap_0(this) result(jresult)
    class(UserEmailEventConfigurationMapping), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(UserEmailEventConfigurationData_jstatic_NAME(), this%f_userEmailEventConfigurationInterface%jm_getName_0())
        jdiscardRef => j_hashMap%jm_put_2(UserEmailEventConfigurationData_jstatic_LISTENER_CLASSPATH(), this%f_userEmailEventConfigurationInterface%jm_getEventListenerClassPath_0())
        jresult => j_hashMap
        return
  end function

  recursive function UserEmailEventConfigurationMapping_jm_getKey_0(this) result(jresult)
    class(UserEmailEventConfigurationMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(UserEmailEventConfigurationData_jstatic_NAME())
        return
  end function

  recursive function UserEmailEventConfigurationMapping_jm_toVector_0(this) result(jresult)
    class(UserEmailEventConfigurationMapping), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_userEmailEventConfigurationInterface%jm_getName_0()))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_userEmailEventConfigurationInterface%jm_getEventListenerClassPath_0()))
        jresult => j_vector
        return
  end function
end module UserEmailEventConfigurationMapping_m

