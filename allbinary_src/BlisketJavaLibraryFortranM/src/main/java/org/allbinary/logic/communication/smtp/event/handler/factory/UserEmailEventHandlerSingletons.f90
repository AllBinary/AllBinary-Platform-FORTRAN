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
! package org.allbinary.logic.communication.smtp.event.handler.factory
module UserEmailEventHandlerSingletons_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use UserInterface_m
  use StdUtil_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use EmailEventHandlerUtil_m
  use UserEmailEventHandler_m
  use LogUserEmailEventListenerModule_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: UserEmailEventHandlerSingletons
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_userEmailEventHandlerHashMap => null()
  contains
    procedure :: jm_getInstance_3 => UserEmailEventHandlerSingletons_jm_getInstance_3
  end type

  class(UserEmailEventHandlerSingletons), pointer, save :: UserEmailEventHandlerSingletons_jcell_instance => null()
  logical, save :: UserEmailEventHandlerSingletons_jset_instance = .false.

contains

  function UserEmailEventHandlerSingletons_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventHandlerSingletons), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventHandlerSingletons)
      jresult => object
    end select
  end function

  function UserEmailEventHandlerSingletons_jstatic_instance() result(jresult)
    class(UserEmailEventHandlerSingletons), pointer :: jresult
    if (.not. UserEmailEventHandlerSingletons_jset_instance) then
      UserEmailEventHandlerSingletons_jset_instance = .true.
      UserEmailEventHandlerSingletons_jcell_instance => UserEmailEventHandlerSingletons_jnew_0()
    end if
    jresult => UserEmailEventHandlerSingletons_jcell_instance
  end function

  subroutine UserEmailEventHandlerSingletons_jsetstatic_instance(jvalue)
    class(UserEmailEventHandlerSingletons), target, optional :: jvalue
    UserEmailEventHandlerSingletons_jset_instance = .true.
    if (present(jvalue)) then
      UserEmailEventHandlerSingletons_jcell_instance => jvalue
    else
      UserEmailEventHandlerSingletons_jcell_instance => null()
    end if
  end subroutine

  recursive function UserEmailEventHandlerSingletons_jnew_0() result(this)
    class(UserEmailEventHandlerSingletons), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserEmailEventHandlerSingletons'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_userEmailEventHandlerHashMap => jtemp1%jm_createHashMap_0()
        associate (jstatic_N71145 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71145%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function UserEmailEventHandlerSingletons_jm_getInstance_0() result(jresult)
    class(UserEmailEventHandlerSingletons), pointer :: jresult
        jresult => UserEmailEventHandlerSingletons_jstatic_instance()
        return
  end function

  recursive function UserEmailEventHandlerSingletons_jm_getInstance_3(this, j_abeClientInformation, j_userEmailEventNameData, j_userInterface) result(jresult)
    class(UserEmailEventHandlerSingletons), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(UserInterface), target, optional :: j_userInterface
    class(UserEmailEventHandler), pointer :: jresult
    class(UserEmailEventHandler), pointer :: j_userEmailEventHandler
    class(UserEmailEventHandler), pointer :: j_newUserEmailEventHandler
    class(BasicArrayList), pointer :: j_vector
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71296 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71296%jm_contains_1(jtemp3%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        j_userEmailEventHandler => UserEmailEventHandler_jcast(this%f_userEmailEventHandlerHashMap%jm_get_1(j_userEmailEventNameData))
        if ((.not. associated(j_userEmailEventHandler))) then
            associate (jstatic_N71655 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71655%jm_contains_1(jtemp5%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Creating New Named UserEmailEventHandler', this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_newUserEmailEventHandler => UserEmailEventHandler_jnew_0()
            j_vector => EmailEventHandlerUtil_jm_getUserEmailEventListenerVector_3(j_abeClientInformation, j_userEmailEventNameData, j_userInterface)
            call j_newUserEmailEventHandler%jm_addListener_1(j_vector)
            call j_newUserEmailEventHandler%jm_addListener_1(LogUserEmailEventListenerModule_jnew_0())
            jdiscardRef => this%f_userEmailEventHandlerHashMap%jm_put_2(j_userEmailEventNameData, j_newUserEmailEventHandler)
            jresult => j_newUserEmailEventHandler
            return
        else
            associate (jstatic_N71518 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71518%jm_contains_1(jtemp4%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Returning existing UserEmailEventHandler', this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            jresult => j_userEmailEventHandler
            return
        end if
  end function
end module UserEmailEventHandlerSingletons_m

