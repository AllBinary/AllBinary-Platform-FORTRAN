! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.waypoint
module CollidableWaypointBehavior_m
  use JR_m
  use CollidableCompositeLayer_m
  use CollidableRTSBehavior_m
  use CollidableInterfaceCompositeInterface_m
  implicit none

  type, extends(CollidableRTSBehavior) :: CollidableWaypointBehavior
  contains
    procedure :: jm_isCollision_2 => CollidableWaypointBehavior_jm_isCollision_2
    procedure :: jm_collide_2 => CollidableWaypointBehavior_jm_collide_2
    procedure :: jm_isCollisionInterface_2 => CollidableWaypointBehavior_jm_isCollisionInterface_2
    procedure :: jm_collideInterface_2 => CollidableWaypointBehavior_jm_collideInterface_2
  end type


contains

  function CollidableWaypointBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CollidableWaypointBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CollidableWaypointBehavior)
      jresult => object
    end select
  end function

  recursive function CollidableWaypointBehavior_jnew_1(j_collidable) result(this)
    logical, value :: j_collidable
    class(CollidableWaypointBehavior), pointer :: this
    allocate(this)
    this%jclass = 'CollidableWaypointBehavior'
        continue ! super()
  end function

  recursive function CollidableWaypointBehavior_jm_isCollision_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface) result(jresult)
    class(CollidableWaypointBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine CollidableWaypointBehavior_jm_collide_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface)
    class(CollidableWaypointBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    continue
  end subroutine

  recursive function CollidableWaypointBehavior_jm_isCollisionInterface_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface) result(jresult)
    class(CollidableWaypointBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableInterfaceCompositeInterface), target, optional :: j_collidableInterfaceCompositeInterface
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine CollidableWaypointBehavior_jm_collideInterface_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface)
    class(CollidableWaypointBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableInterfaceCompositeInterface), target, optional :: j_collidableInterfaceCompositeInterface
    continue
  end subroutine
end module CollidableWaypointBehavior_m

function CollidableWaypointBehavior_jnew_1_jext(p1) result(this)
  use CollidableWaypointBehavior_m, only: JObject, CollidableWaypointBehavior_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => CollidableWaypointBehavior_jnew_1(p1)
end function

