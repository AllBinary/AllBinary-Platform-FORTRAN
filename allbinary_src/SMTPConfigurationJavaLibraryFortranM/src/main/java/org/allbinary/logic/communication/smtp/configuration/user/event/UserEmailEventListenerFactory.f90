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
module UserEmailEventListenerFactory_m
  use JR_m
  use UserInterface_m
  use UserEmailEventListenerInterface_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use UserEmailEventConfigurationInterface_m
  implicit none

  type, extends(JObject) :: UserEmailEventListenerFactory
  end type


contains

  function UserEmailEventListenerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserEmailEventListenerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserEmailEventListenerFactory)
      jresult => object
    end select
  end function

  recursive function UserEmailEventListenerFactory_jnew_0() result(this)
    class(UserEmailEventListenerFactory), pointer :: this
    allocate(this)
    this%jclass = 'UserEmailEventListenerFactory'
        continue
  end function

  recursive function UserEmailEventListenerFactory_jm_getInstance_3(j_abeClientInformation, j_userEmailEventConfigurationInterface, j_userInterface) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(UserEmailEventConfigurationInterface), target, optional :: j_userEmailEventConfigurationInterface
    class(UserInterface), target, optional :: j_userInterface
    class(UserEmailEventListenerInterface), pointer :: jresult
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(AbeFactory), pointer :: jtemp1
        j_params = JR_newRefArray(1)
        j_classes = JR_newStringArray(1)
        j_classes((0) + 1)%v => 'UserInterface'
        j_params((0) + 1)%v => j_userInterface
        jtemp1 => AbeFactory_jm_getInstance_0()
        jresult => UserEmailEventListenerInterface_jcast(jtemp1%jm_getInstance_4(j_abeClientInformation, j_userEmailEventConfigurationInterface%jm_getEventListenerClassPath_0(), j_classes, j_params))
        return
  end function
end module UserEmailEventListenerFactory_m

