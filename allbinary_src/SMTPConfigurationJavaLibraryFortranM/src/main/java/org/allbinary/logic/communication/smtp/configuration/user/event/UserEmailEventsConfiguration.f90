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
module UserEmailEventsConfiguration_m
  use JR_m
  use HashMap_m
  use UserInterface_m
  use StdUtil_m
  use LogUtil_m
  use UserEmailEventListenerInterface_m
  use UserEmailEventNameData_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEmailEventsConfigurationInterface_m
  use UserEmailEventConfigurationInterface_m
  use UserEmailEventListenerFactory_m
  implicit none

  type, extends(UserEmailEventsConfigurationInterface) :: UserEmailEventsConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_emailEventHashMap => null()
  contains
    procedure :: jm_init_0 => UserEmailEventsConfiguration_jm_init_0
    procedure :: jm_getEventConfigurationHashMap_0 => UserEmailEventsConfiguration_jm_getEventConfigurationHashMap_0
    procedure :: jm_addUserEmailEventConfiguration_1 => UserEmailEventsConfiguration_jm_addUserEmailEventConfi_021c4f27
    procedure :: jm_getEventListener_3 => UserEmailEventsConfiguration_jm_getEventListener_3
  end type


contains

  function UserEmailEventsConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventsConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventsConfiguration)
      jresult => object
    end select
  end function

  recursive function UserEmailEventsConfiguration_jnew_0() result(this)
    class(UserEmailEventsConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventsConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%jm_init_0()
  end function

  recursive function UserEmailEventsConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(UserEmailEventsConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventsConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%jm_init_0()
  end function

  recursive subroutine UserEmailEventsConfiguration_jm_init_0(this)
    class(UserEmailEventsConfiguration), target :: this
    class(StdUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_emailEventHashMap => jtemp1%jm_createHashMap_0()
        associate (jstatic_N70782 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70782%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, ' Constructor')
        end if
        end associate
  end subroutine

  recursive function UserEmailEventsConfiguration_jm_getEventConfigurationHashMap_0(this) result(jresult)
    class(UserEmailEventsConfiguration), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_emailEventHashMap
        return
  end function

  recursive subroutine UserEmailEventsConfiguration_jm_addUserEmailEventConfi_021c4f27(this, j_userEmailEventConfigurationInterface)
    class(UserEmailEventsConfiguration), target :: this
    class(UserEmailEventConfigurationInterface), target, optional :: j_userEmailEventConfigurationInterface
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70966 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70966%jm_contains_1(jtemp3%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Adding: ' // j_userEmailEventConfigurationInterface%jm_log_0()), this, 'addUserEmailEventConfiguration')
        end if
        end associate
        jdiscardRef => this%f_emailEventHashMap%jm_put_2(j_userEmailEventConfigurationInterface%jm_getName_0(), j_userEmailEventConfigurationInterface)
  end subroutine

  recursive function UserEmailEventsConfiguration_jm_getEventListener_3(this, j_abeClientInformation, j_userEmailEventNameData, j_userInterface) result(jresult)
    class(UserEmailEventsConfiguration), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(UserInterface), target, optional :: j_userInterface
    class(UserEmailEventListenerInterface), pointer :: jresult
    class(UserEmailEventConfigurationInterface), pointer :: j_userEmailEventConfigurationInterface
        j_userEmailEventConfigurationInterface => UserEmailEventConfigurationInterface_jcast(this%f_emailEventHashMap%jm_get_1(j_userEmailEventNameData%jm_toString_0()))
        jresult => UserEmailEventListenerFactory_jm_getInstance_3(j_abeClientInformation, j_userEmailEventConfigurationInterface, j_userInterface)
        return
  end function
end module UserEmailEventsConfiguration_m

