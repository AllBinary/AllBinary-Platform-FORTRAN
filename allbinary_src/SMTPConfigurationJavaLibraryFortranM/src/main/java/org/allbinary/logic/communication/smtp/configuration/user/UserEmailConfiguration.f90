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
module UserEmailConfiguration_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use UserEmailEventsConfiguration_m
  use UserEmailEventsConfigurationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEmailConfigurationInterface_m
  implicit none

  type, extends(UserEmailConfigurationInterface) :: UserEmailConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(UserEmailEventsConfigurationInterface), pointer :: f_userEmailEventsConfigurationInterface => null()
  contains
    procedure :: jm_getUserEmailEventsConfigurationInterface_0 => UserEmailConfiguration_jm_getUserEmailEventsConfigurat_f9e8d48a
    procedure :: jm_setUserEmailEventsConfigurationInterface_1 => UserEmailConfiguration_jm_setUserEmailEventsConfigurat_52a751ff
  end type


contains

  function UserEmailConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailConfiguration)
      jresult => object
    end select
  end function

  recursive function UserEmailConfiguration_jnew_0() result(this)
    class(UserEmailConfiguration), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N68486 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68486%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_setUserEmailEventsConfigurationInterface_1(UserEmailEventsConfiguration_jnew_0())
  end function

  recursive function UserEmailConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(UserEmailConfiguration), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N68667 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68667%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_setUserEmailEventsConfigurationInterface_1(UserEmailEventsConfiguration_jnew_1(j_hashMap))
  end function

  recursive function UserEmailConfiguration_jm_getUserEmailEventsConfigurat_f9e8d48a(this) result(jresult)
    class(UserEmailConfiguration), target :: this
    class(UserEmailEventsConfigurationInterface), pointer :: jresult
        jresult => this%f_userEmailEventsConfigurationInterface
        return
  end function

  recursive subroutine UserEmailConfiguration_jm_setUserEmailEventsConfigurat_52a751ff(this, j_emailEventsConfigurationInterface)
    class(UserEmailConfiguration), target :: this
    class(UserEmailEventsConfigurationInterface), target, optional :: j_emailEventsConfigurationInterface
        this%f_userEmailEventsConfigurationInterface => j_emailEventsConfigurationInterface
  end subroutine
end module UserEmailConfiguration_m

