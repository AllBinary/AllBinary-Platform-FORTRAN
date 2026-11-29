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
module UserEmailEventConfiguration_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEmailEventConfigurationInterface_m
  use UserEmailEventConfigurationData_m
  implicit none

  type, extends(UserEmailEventConfigurationInterface) :: UserEmailEventConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_eventListenerClassPath
  contains
    procedure :: jm_getName_0 => UserEmailEventConfiguration_jm_getName_0
    procedure :: jm_setName_1 => UserEmailEventConfiguration_jm_setName_1
    procedure :: jm_getEventListenerClassPath_0 => UserEmailEventConfiguration_jm_getEventListenerClassPath_0
    procedure :: jm_setEventListenerClassPath_1 => UserEmailEventConfiguration_jm_setEventListenerClassPath_1
    procedure :: jm_log_0 => UserEmailEventConfiguration_jm_log_0
  end type


contains

  function UserEmailEventConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventConfiguration)
      jresult => object
    end select
  end function

  recursive function UserEmailEventConfiguration_jnew_0() result(this)
    class(UserEmailEventConfiguration), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventConfiguration'
    this%f_name = ''
    this%f_eventListenerClassPath = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        jtemp1 => StringUtil_jm_getInstance_0()
        call this%jm_setName_1(jtemp1%f_EMPTY_STRING)
        jtemp2 => StringUtil_jm_getInstance_0()
        call this%jm_setEventListenerClassPath_1(jtemp2%f_EMPTY_STRING)
        associate (jstatic_N68220 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68220%jm_contains_1(jtemp3%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3('New', this, ' Constructor')
        end if
        end associate
  end function

  recursive function UserEmailEventConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(UserEmailEventConfiguration), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventConfiguration'
    this%f_name = ''
    this%f_eventListenerClassPath = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        call this%jm_setName_1(JR_toString(j_hashMap%jm_get_1(UserEmailEventConfigurationData_jstatic_NAME())))
        call this%jm_setEventListenerClassPath_1(JR_toString(j_hashMap%jm_get_1(UserEmailEventConfigurationData_jstatic_LISTENER_CLASSPATH())))
        associate (jstatic_N68471 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68471%jm_contains_1(jtemp4%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(('Log: ' // JR_toString(this%jm_log_0())), this, ' Constructor')
        end if
        end associate
  end function

  recursive function UserEmailEventConfiguration_jm_getName_0(this) result(jresult)
    class(UserEmailEventConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine UserEmailEventConfiguration_jm_setName_1(this, j_name)
    class(UserEmailEventConfiguration), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function UserEmailEventConfiguration_jm_getEventListenerClassPath_0(this) result(jresult)
    class(UserEmailEventConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_eventListenerClassPath
        return
  end function

  recursive subroutine UserEmailEventConfiguration_jm_setEventListenerClassPath_1(this, j_eventListenerClassPath)
    class(UserEmailEventConfiguration), target :: this
    character(len=*), intent(in) :: j_eventListenerClassPath
        this%f_eventListenerClassPath = j_eventListenerClassPath
  end subroutine

  recursive function UserEmailEventConfiguration_jm_log_0(this) result(jresult)
    class(UserEmailEventConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = ((((JR_unescape('\nUser Email Event Log Info:') // JR_unescape('\nName: ')) // this%jm_getName_0()) // JR_unescape('\nEventListenerClassPath: ')) // JR_toString(this%jm_getEventListenerClassPath_0()))
        return
  end function
end module UserEmailEventConfiguration_m

