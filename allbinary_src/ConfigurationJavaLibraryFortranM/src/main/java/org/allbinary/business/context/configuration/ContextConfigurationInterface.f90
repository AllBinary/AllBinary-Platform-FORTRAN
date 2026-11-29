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
! package org.allbinary.business.context.configuration
module ContextConfigurationInterface_m
  use JR_m
  use EmailServerConfigurationInterface_m
  implicit none

  type, extends(JObject) :: ContextConfigurationInterface
  contains
    procedure :: jm_getEmailServerConfigurationInterface_0 => ContextConfigurationInterface_jm_getEmailServerConfigu_87fa7d8c
    procedure :: jm_setEmailServerConfigurationInterface_1 => ContextConfigurationInterface_jm_setEmailServerConfigu_17d9d501
  end type


contains

  function ContextConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextConfigurationInterface)
      jresult => object
    end select
  end function

  function ContextConfigurationInterface_jnew_0() result(this)
    class(ContextConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'ContextConfigurationInterface'
  end function

  recursive function ContextConfigurationInterface_jm_getEmailServerConfigu_87fa7d8c(this) result(jresult)
    class(ContextConfigurationInterface), target :: this
    class(EmailServerConfigurationInterface), pointer :: jresult
    error stop 'AbstractMethodError: ContextConfigurationInterface.getEmailServerConfigurationInterface'
  end function

  recursive subroutine ContextConfigurationInterface_jm_setEmailServerConfigu_17d9d501(this, j_emailServerConfigurationInterface)
    class(ContextConfigurationInterface), target :: this
    class(EmailServerConfigurationInterface), target, optional :: j_emailServerConfigurationInterface
    error stop 'AbstractMethodError: ContextConfigurationInterface.setEmailServerConfigurationInterface'
  end subroutine
end module ContextConfigurationInterface_m

