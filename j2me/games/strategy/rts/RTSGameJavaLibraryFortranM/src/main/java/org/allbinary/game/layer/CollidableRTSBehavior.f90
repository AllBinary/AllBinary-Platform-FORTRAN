! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
module CollidableRTSBehavior_m
  use JR_m
  use CollisionType_m
  use CollisionTypeFactory_m
  use CollidableDestroyableDamageableBehavior_m
  use CollidableCompositeLayer_m
  use CollidableBaseBehavior_m
  implicit none

  type, extends(CollidableDestroyableDamageableBehavior) :: CollidableRTSBehavior
  contains
    procedure :: jm_isCollision_2 => CollidableRTSBehavior_jm_isCollision_2
    procedure :: jm_collide_2 => CollidableRTSBehavior_jm_collide_2
    procedure :: jm_collideNone_2 => CollidableRTSBehavior_jm_collideNone_2
  end type


contains

  function CollidableRTSBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CollidableRTSBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CollidableRTSBehavior)
      jresult => object
    end select
  end function

  recursive function CollidableRTSBehavior_jnew_1(j_collidable) result(this)
    logical, value :: j_collidable
    class(CollidableRTSBehavior), pointer :: this
    allocate(this)
    this%jclass = 'CollidableRTSBehavior'
        continue ! super()
  end function

  recursive function CollidableRTSBehavior_jm_isCollision_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface) result(jresult)
    class(CollidableRTSBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    logical :: jresult
    class(CollisionTypeFactory), pointer :: j_collisionTypeFactory
    class(CollisionType), pointer :: j_collisionType
    class(CollidableBaseBehavior), pointer :: jtemp1
    logical :: jsc_N69713
    logical :: jsc_N69717
    logical :: jsc_N69721
        j_collisionTypeFactory => CollisionTypeFactory_jm_getInstance_0()
        jtemp1 => j_collidableInterfaceCompositeInterface%jm_getCollidableInferface_0()
        j_collisionType => jtemp1%jm_getCollisionTypeWith_1(j_ownerLayer)
        if (JR_same(j_collisionType, j_collisionTypeFactory%f_PICKUP)) then
            continue
        else if (JR_same(j_collisionType, j_collisionTypeFactory%f_COLLISION)) then
            jresult = this%CollidableDestroyableDamageableBehavior%jm_isCollision_2(j_ownerLayer, j_collidableInterfaceCompositeInterface)
            return
        else
            jsc_N69721 = (j_collidableInterfaceCompositeInterface%jm_getX2_0() <= j_ownerLayer%jm_getXP_0())
            if (.not. jsc_N69721) then
                jsc_N69721 = (j_collidableInterfaceCompositeInterface%jm_getY2_0() <= j_ownerLayer%jm_getYP_0())
            end if
            jsc_N69717 = jsc_N69721
            if (.not. jsc_N69717) then
                jsc_N69717 = (j_collidableInterfaceCompositeInterface%jm_getYP_0() >= j_ownerLayer%jm_getY2_0())
            end if
            jsc_N69713 = jsc_N69717
            if (.not. jsc_N69713) then
                jsc_N69713 = (j_collidableInterfaceCompositeInterface%jm_getXP_0() >= j_ownerLayer%jm_getX2_0())
            end if
            if (jsc_N69713) then
                jresult = .false.
                return
            else
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function

  recursive subroutine CollidableRTSBehavior_jm_collide_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface)
    class(CollidableRTSBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    class(CollisionTypeFactory), pointer :: j_collisionTypeFactory
    class(CollisionType), pointer :: j_collisionType
    class(CollidableBaseBehavior), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_collisionTypeFactory => CollisionTypeFactory_jm_getInstance_0()
        jtemp2 => j_collidableInterfaceCompositeInterface%jm_getCollidableInferface_0()
        j_collisionType => jtemp2%jm_getCollisionTypeWith_1(j_ownerLayer)
        if (JR_same(j_collisionType, j_collisionTypeFactory%f_PICKUP)) then
            continue
        else if (JR_same(j_collisionType, j_collisionTypeFactory%f_COLLISION)) then
            call this%CollidableDestroyableDamageableBehavior%jm_collide_2(j_ownerLayer, j_collidableInterfaceCompositeInterface)
        else
            call this%jm_collideNone_2(j_ownerLayer, j_collidableInterfaceCompositeInterface)
        end if
  end subroutine

  recursive subroutine CollidableRTSBehavior_jm_collideNone_2(this, j_ownerLayer, j_collidableInterface)
    class(CollidableRTSBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterface
    continue
  end subroutine
end module CollidableRTSBehavior_m

function CollidableRTSBehavior_jnew_1_jext(p1) result(this)
  use CollidableRTSBehavior_m, only: JObject, CollidableRTSBehavior_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => CollidableRTSBehavior_jnew_1(p1)
end function

