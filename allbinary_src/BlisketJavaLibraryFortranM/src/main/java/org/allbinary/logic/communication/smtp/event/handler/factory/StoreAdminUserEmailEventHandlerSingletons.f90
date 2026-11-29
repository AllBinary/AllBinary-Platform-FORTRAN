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
module StoreAdminUserEmailEventHandlerSingletons_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use UserEntityFactory_m
  use StdUtil_m
  use LogUtil_m
  use UserEmailEventNameData_m
  use EmailEventHandlerUtil_m
  use UserEmailEventHandler_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use UserEntity_m
  implicit none

  type, extends(JObject) :: StoreAdminUserEmailEventHandlerSingletons
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_userEmailEventHandlerHashMap => null()
  contains
    procedure :: jm_getInstance_3 => StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_3
  end type

  class(StoreAdminUserEmailEventHandlerSingletons), pointer, save :: StoreAdminUserEmailEventHandlerSingletons_jcell_instance => null()
  logical, save :: StoreAdminUserEmailEventHandlerSingletons_jset_instance = .false.

contains

  function StoreAdminUserEmailEventHandlerSingletons_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreAdminUserEmailEventHandlerSingletons)
      jresult => object
    end select
  end function

  function StoreAdminUserEmailEventHandlerSingletons_jstatic_instance() result(jresult)
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jresult
    if (.not. StoreAdminUserEmailEventHandlerSingletons_jset_instance) then
      StoreAdminUserEmailEventHandlerSingletons_jset_instance = .true.
      StoreAdminUserEmailEventHandlerSingletons_jcell_instance => StoreAdminUserEmailEventHandlerSingletons_jnew_0()
    end if
    jresult => StoreAdminUserEmailEventHandlerSingletons_jcell_instance
  end function

  subroutine StoreAdminUserEmailEventHandlerSingletons_jsetstatic_instance(jvalue)
    class(StoreAdminUserEmailEventHandlerSingletons), target, optional :: jvalue
    StoreAdminUserEmailEventHandlerSingletons_jset_instance = .true.
    if (present(jvalue)) then
      StoreAdminUserEmailEventHandlerSingletons_jcell_instance => jvalue
    else
      StoreAdminUserEmailEventHandlerSingletons_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreAdminUserEmailEventHandlerSingletons_jnew_0() result(this)
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: this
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
    this%jclass = 'StoreAdminUserEmailEventHandlerSingletons'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_userEmailEventHandlerHashMap => jtemp1%jm_createHashMap_0()
        associate (jstatic_N71613 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71613%jm_contains_1(jtemp2%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_0() result(jresult)
    class(StoreAdminUserEmailEventHandlerSingletons), pointer :: jresult
        jresult => StoreAdminUserEmailEventHandlerSingletons_jstatic_instance()
        return
  end function

  recursive function StoreAdminUserEmailEventHandlerSingletons_jm_getInstance_3(this, j_userEmailEventNameData, j_abeClientInformation, j_storeFrontInterface) result(jresult)
    class(StoreAdminUserEmailEventHandlerSingletons), target :: this
    class(UserEmailEventNameData), target, optional :: j_userEmailEventNameData
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(UserEmailEventHandler), pointer :: jresult
    class(UserEmailEventHandler), pointer :: j_userEmailEventHandler
    class(BasicArrayList), pointer :: j_userVector
    class(UserEmailEventHandler), pointer :: j_newUserEmailEventHandler
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(UserEntity), pointer :: jtemp6
    class(EmailEventHandlerUtil), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N71764 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71764%jm_contains_1(jtemp3%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        j_userEmailEventHandler => UserEmailEventHandler_jcast(this%f_userEmailEventHandlerHashMap%jm_get_1(j_userEmailEventNameData))
        if ((.not. associated(j_userEmailEventHandler))) then
            associate (jstatic_N72123 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72123%jm_contains_1(jtemp5%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Creating New Named UserEmailEventHandler', this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            jtemp6 => UserEntityFactory_jm_getInstance_0()
            j_userVector => jtemp6%jm_getStoreManagers_1(j_storeFrontInterface)
            jtemp7 => EmailEventHandlerUtil_jm_getInstance_0()
            j_newUserEmailEventHandler => jtemp7%jm_getEventHandler_3(j_abeClientInformation, j_userEmailEventNameData, j_userVector)
            jdiscardRef => this%f_userEmailEventHandlerHashMap%jm_put_2(j_userEmailEventNameData, j_newUserEmailEventHandler)
            jresult => j_newUserEmailEventHandler
            return
        else
            associate (jstatic_N71986 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71986%jm_contains_1(jtemp4%f_EMAILLOGGING)) then
                call this%f_logUtil%jm_putF_3('Returning existing UserEmailEventHandler', this, this%f_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            jresult => j_userEmailEventHandler
            return
        end if
  end function
end module StoreAdminUserEmailEventHandlerSingletons_m

