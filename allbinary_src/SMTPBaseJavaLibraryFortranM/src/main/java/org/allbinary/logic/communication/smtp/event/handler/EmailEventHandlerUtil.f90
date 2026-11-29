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
! package org.allbinary.logic.communication.smtp.event.handler
module EmailEventHandlerUtil_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use UserInterface_m
  use UserConfigurationInterface_m
  use LogUtil_m
  use UserEmailConfigurationInterface_m
  use UserEmailEventsConfigurationInterface_m
  use UserEmailEventListenerInterface_m
  use UserEmailEventNameData_m
  use LogUserEmailEventListenerModule_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEmailEventHandler_m
  implicit none

  type, extends(JObject) :: EmailEventHandlerUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getEventHandler_3 => EmailEventHandlerUtil_jm_getEventHandler_3
  end type

  class(EmailEventHandlerUtil), pointer, save :: EmailEventHandlerUtil_jcell_instance => null()
  logical, save :: EmailEventHandlerUtil_jset_instance = .false.

contains

  function EmailEventHandlerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailEventHandlerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailEventHandlerUtil)
      jresult => object
    end select
  end function

  function EmailEventHandlerUtil_jstatic_instance() result(jresult)
    class(EmailEventHandlerUtil), pointer :: jresult
    if (.not. EmailEventHandlerUtil_jset_instance) then
      EmailEventHandlerUtil_jset_instance = .true.
      EmailEventHandlerUtil_jcell_instance => EmailEventHandlerUtil_jnew_0()
    end if
    jresult => EmailEventHandlerUtil_jcell_instance
  end function

  subroutine EmailEventHandlerUtil_jsetstatic_instance(jvalue)
    class(EmailEventHandlerUtil), target, optional :: jvalue
    EmailEventHandlerUtil_jset_instance = .true.
    if (present(jvalue)) then
      EmailEventHandlerUtil_jcell_instance => jvalue
    else
      EmailEventHandlerUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function EmailEventHandlerUtil_jnew_0() result(this)
    class(EmailEventHandlerUtil), pointer :: this
    allocate(this)
    this%jclass = 'EmailEventHandlerUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function EmailEventHandlerUtil_jm_getInstance_0() result(jresult)
    class(EmailEventHandlerUtil), pointer :: jresult
        jresult => EmailEventHandlerUtil_jstatic_instance()
        return
  end function

  recursive function EmailEventHandlerUtil_jm_getEventHandler_3(this, j_abeClientInformation, j_userEmailEventNameData, j_userVector) result(jresult)
    class(EmailEventHandlerUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(BasicArrayList), target, optional :: j_userVector
    class(UserEmailEventHandler), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(UserEmailEventHandler), pointer :: j_userEmailEventHandler
    integer(4) :: j_size
    class(UserInterface), pointer :: j_userInterface
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70905 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70905%jm_contains_1(jtemp1%f_EMAILLOGGING)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Returning UserEmailEventHandler for ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_userVector%jm_size_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' users.')
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getEventHandler')
        end if
        end associate
        j_userEmailEventHandler => UserEmailEventHandler_jnew_0()
        call j_userEmailEventHandler%jm_addListener_1(LogUserEmailEventListenerModule_jnew_0())
        j_size = j_userVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_userInterface => UserInterface_jcast(j_userVector%jm_get_1(j_index))
            j_vector => EmailEventHandlerUtil_jm_getUserEmailEventListenerVector_3(j_abeClientInformation, j_userEmailEventNameData, j_userInterface)
            call j_userEmailEventHandler%jm_addListener_1(j_vector)
            j_index = j_index + 1
        end do
        jresult => j_userEmailEventHandler
        return
  end function

  recursive function EmailEventHandlerUtil_jm_getUserEmailEventListenerVector_3(j_abeClientInformation, j_userEmailEventNameData, j_userInterface) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(UserInterface), target, optional :: j_userInterface
    class(BasicArrayList), pointer :: jresult
    class(UserConfigurationInterface), pointer :: j_userConfigurationInterface
    class(UserEmailConfigurationInterface), pointer :: j_userEmailConfigurationInterface
    class(UserEmailEventsConfigurationInterface), pointer :: j_userEmailEventsConfigurationInterface
    class(UserEmailEventListenerInterface), pointer :: j_userEmailEventListenerInterface
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_userConfigurationInterface => j_userInterface%jm_getUserConfigurationInterface_0()
        j_userEmailConfigurationInterface => j_userConfigurationInterface%jm_getUserEmailConfigurationInterface_0()
        j_userEmailEventsConfigurationInterface => j_userEmailConfigurationInterface%jm_getUserEmailEventsConfigurationInterface_0()
        j_userEmailEventListenerInterface => j_userEmailEventsConfigurationInterface%jm_getEventListener_3(j_abeClientInformation, j_userEmailEventNameData, j_userInterface)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(j_userEmailEventListenerInterface)
        jresult => j_vector
        return
  end function
end module EmailEventHandlerUtil_m

