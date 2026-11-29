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
! package org.allbinary.game.collision
module CollidableAlwaysPickupNeverCollideBehaviorFactory_m
  use JR_m
  use CollidableBaseBehaviorFactory_m
  use CollidableAlwaysPickupNeverCollideBehavior_m
  use CollidableBaseBehavior_m
  implicit none

  type, extends(CollidableBaseBehaviorFactory) :: CollidableAlwaysPickupNeverCollideBehaviorFactory
    class(CollidableAlwaysPickupNeverCollideBehavior), pointer :: f_instance => null()
  contains
    procedure :: jm_createBehavior_0 => CollidableAlwaysPickupNeverCollideBehaviorFactory_jm_c_5e2f7096
  end type

  class(CollidableAlwaysPickupNeverCollideBehaviorFactory), pointer, save :: CollidableAlwaysPickupNeverCollideBehaviorFactory_jcel_9b4a0d96 => null()
  logical, save :: CollidableAlwaysPickupNeverCollideBehaviorFactory_jset_9440f42c = .false.

contains

  function CollidableAlwaysPickupNeverCollideBehaviorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CollidableAlwaysPickupNeverCollideBehaviorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CollidableAlwaysPickupNeverCollideBehaviorFactory)
      jresult => object
    end select
  end function

  function CollidableAlwaysPickupNeverCollideBehaviorFactory_jsta_152f8e62() result(jresult)
    class(CollidableAlwaysPickupNeverCollideBehaviorFactory), pointer :: jresult
    if (.not. CollidableAlwaysPickupNeverCollideBehaviorFactory_jset_9440f42c) then
      CollidableAlwaysPickupNeverCollideBehaviorFactory_jset_9440f42c = .true.
      CollidableAlwaysPickupNeverCollideBehaviorFactory_jcel_9b4a0d96 => CollidableAlwaysPickupNeverCollideBehaviorFactory_jnew_0()
    end if
    jresult => CollidableAlwaysPickupNeverCollideBehaviorFactory_jcel_9b4a0d96
  end function

  subroutine CollidableAlwaysPickupNeverCollideBehaviorFactory_jset_3a65575a(jvalue)
    class(CollidableAlwaysPickupNeverCollideBehaviorFactory), target, optional :: jvalue
    CollidableAlwaysPickupNeverCollideBehaviorFactory_jset_9440f42c = .true.
    if (present(jvalue)) then
      CollidableAlwaysPickupNeverCollideBehaviorFactory_jcel_9b4a0d96 => jvalue
    else
      CollidableAlwaysPickupNeverCollideBehaviorFactory_jcel_9b4a0d96 => null()
    end if
  end subroutine

  function CollidableAlwaysPickupNeverCollideBehaviorFactory_jnew_0() result(this)
    class(CollidableAlwaysPickupNeverCollideBehaviorFactory), pointer :: this
    allocate(this)
    this%jclass = 'CollidableAlwaysPickupNeverCollideBehaviorFactory'
    this%f_instance => CollidableAlwaysPickupNeverCollideBehavior_jnew_0()
  end function

  recursive function CollidableAlwaysPickupNeverCollideBehaviorFactory_jm_g_d480f565() result(jresult)
    class(CollidableAlwaysPickupNeverCollideBehaviorFactory), pointer :: jresult
        jresult => CollidableAlwaysPickupNeverCollideBehaviorFactory_jsta_152f8e62()
        return
  end function

  recursive function CollidableAlwaysPickupNeverCollideBehaviorFactory_jm_c_5e2f7096(this) result(jresult)
    class(CollidableAlwaysPickupNeverCollideBehaviorFactory), target :: this
    class(CollidableBaseBehavior), pointer :: jresult
        jresult => this%f_instance
        return
  end function
end module CollidableAlwaysPickupNeverCollideBehaviorFactory_m

function CollidableAlwaysPickupNeverCollideBehaviorFactory_jnew_0_jext() result(this)
  use CollidableAlwaysPickupNeverCollideBehaviorFactory_m, only: JObject, CollidableAlwaysPickupNeverCollideBehaviorFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CollidableAlwaysPickupNeverCollideBehaviorFactory_jnew_0()
end function

