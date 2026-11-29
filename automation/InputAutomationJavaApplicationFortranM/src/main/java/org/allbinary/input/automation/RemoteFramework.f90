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
! package org.allbinary.input.automation
module RemoteFramework_m
  use JR_m
  use Map_m
  use BundleContext_m
  implicit none

  type, extends(JObject) :: RemoteFramework
  contains
    procedure :: jm_connect_1 => RemoteFramework_jm_connect_1
    procedure :: jm_disconnect_1 => RemoteFramework_jm_disconnect_1
    procedure :: jm_getSystemProperties_1 => RemoteFramework_jm_getSystemProperties_1
  end type


contains

  function RemoteFramework_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteFramework), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteFramework)
      jresult => object
    end select
  end function

  function RemoteFramework_jnew_0() result(this)
    class(RemoteFramework), pointer :: this
    allocate(this)
    this%jclass = 'RemoteFramework'
  end function

  recursive function RemoteFramework_jm_connect_1(this, j_host) result(jresult)
    class(RemoteFramework), target :: this
    character(len=*), intent(in) :: j_host
    class(BundleContext), pointer :: jresult
    error stop 'AbstractMethodError: RemoteFramework.connect'
  end function

  recursive subroutine RemoteFramework_jm_disconnect_1(this, j_bc)
    class(RemoteFramework), target :: this
    class(BundleContext), target, optional :: j_bc
    error stop 'AbstractMethodError: RemoteFramework.disconnect'
  end subroutine

  recursive function RemoteFramework_jm_getSystemProperties_1(this, j_bc) result(jresult)
    class(RemoteFramework), target :: this
    class(BundleContext), target, optional :: j_bc
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: RemoteFramework.getSystemProperties'
  end function
end module RemoteFramework_m

