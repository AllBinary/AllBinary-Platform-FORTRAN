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
! package org.allbinary.business.user.modules.admin.configuration
module AdminConfigurationInterface_m
  use JR_m
  use ContextConfigurationInterface_m
  implicit none

  type, extends(JObject) :: AdminConfigurationInterface
  contains
    procedure :: jm_write_0 => AdminConfigurationInterface_jm_write_0
    procedure :: jm_getContextConfigurationInterface_0 => AdminConfigurationInterface_jm_getContextConfiguration_f924ab5c
    procedure :: jm_setContextConfigurationInterface_1 => AdminConfigurationInterface_jm_setContextConfiguration_d6a1dcd1
  end type


contains

  function AdminConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfigurationInterface)
      jresult => object
    end select
  end function

  function AdminConfigurationInterface_jnew_0() result(this)
    class(AdminConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdminConfigurationInterface'
  end function

  recursive subroutine AdminConfigurationInterface_jm_write_0(this)
    class(AdminConfigurationInterface), target :: this
    error stop 'AbstractMethodError: AdminConfigurationInterface.write'
  end subroutine

  recursive function AdminConfigurationInterface_jm_getContextConfiguration_f924ab5c(this) result(jresult)
    class(AdminConfigurationInterface), target :: this
    class(ContextConfigurationInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdminConfigurationInterface.getContextConfigurationInterface'
  end function

  recursive subroutine AdminConfigurationInterface_jm_setContextConfiguration_d6a1dcd1(this, j_contextConfigurationInterface)
    class(AdminConfigurationInterface), target :: this
    class(ContextConfigurationInterface), target, optional :: j_contextConfigurationInterface
    error stop 'AbstractMethodError: AdminConfigurationInterface.setContextConfigurationInterface'
  end subroutine
end module AdminConfigurationInterface_m

