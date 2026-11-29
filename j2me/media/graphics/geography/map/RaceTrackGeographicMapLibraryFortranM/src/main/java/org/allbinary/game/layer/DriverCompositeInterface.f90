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
! package org.allbinary.game.layer
module DriverCompositeInterface_m
  use JR_m
  use Driver_m
  implicit none

  type, extends(JObject) :: DriverCompositeInterface
  contains
    procedure :: jm_getDriver_0 => DriverCompositeInterface_jm_getDriver_0
  end type


contains

  function DriverCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DriverCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DriverCompositeInterface)
      jresult => object
    end select
  end function

  function DriverCompositeInterface_jnew_0() result(this)
    class(DriverCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'DriverCompositeInterface'
  end function

  recursive function DriverCompositeInterface_jm_getDriver_0(this) result(jresult)
    class(DriverCompositeInterface), target :: this
    class(Driver), pointer :: jresult
    error stop 'AbstractMethodError: DriverCompositeInterface.getDriver'
  end function
end module DriverCompositeInterface_m

