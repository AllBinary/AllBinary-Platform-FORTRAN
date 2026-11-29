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
module CollidableVehicleBehavior_m
  use JR_m
  use PickedUpLayerInterface_m
  use ForcedLogUtil_m
  use CollidableInterfaceCompositeInterface_m
  use CollisionType_m
  use CollisionTypeFactory_m
  use CollidableDestroyableDamageableBehavior_m
  use CollidableDestroyableDamageableLayer_m
  use VehiclePropertiesCompositeInterface_m
  use CollidableCompositeLayer_m
  use VehicleProperties_m
  use VehicleFrictionProperties_m
  use CollidableBaseBehavior_m
  use PickupBehavior_m
  use VelocityProperties_m
  implicit none

  type, extends(CollidableDestroyableDamageableBehavior) :: CollidableVehicleBehavior
    integer(8) :: f_totalImpactVelocity = 0_8
    integer(8) :: f_halfImpactVelocityX = 0_8
    integer(8) :: f_halfImpactVelocityY = 0_8
  contains
    procedure :: jm_collide_2 => CollidableVehicleBehavior_jm_collide_2
    procedure :: jm_collideInterface_2 => CollidableVehicleBehavior_jm_collideInterface_2
    procedure :: jm_collideVehicle_2 => CollidableVehicleBehavior_jm_collideVehicle_2
    procedure :: jm_collideFriction_1 => CollidableVehicleBehavior_jm_collideFriction_1
  end type


contains

  function CollidableVehicleBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CollidableVehicleBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CollidableVehicleBehavior)
      jresult => object
    end select
  end function

  recursive function CollidableVehicleBehavior_jnew_1(j_collidable) result(this)
    logical, value :: j_collidable
    class(CollidableVehicleBehavior), pointer :: this
    allocate(this)
    this%jclass = 'CollidableVehicleBehavior'
    this%f_totalImpactVelocity = 0_8
    
    
        continue ! super()
  end function

  recursive subroutine CollidableVehicleBehavior_jm_collide_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface)
    class(CollidableVehicleBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableCompositeLayer), target, optional :: j_collidableInterfaceCompositeInterface
    class(CollisionTypeFactory), pointer :: j_collisionTypeFactory
    class(CollisionType), pointer :: j_collisionType
    class(CollidableDestroyableDamageableLayer), pointer :: j_collidableDestroyableDamageableLayer
    class(CollidableBaseBehavior), pointer :: jtemp1
    class(PickupBehavior), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_collisionTypeFactory => CollisionTypeFactory_jm_getInstance_0()
        jtemp1 => j_collidableInterfaceCompositeInterface%jm_getCollidableInferface_0()
        j_collisionType => jtemp1%jm_getCollisionTypeWith_1(j_ownerLayer)
        if (JR_same(j_collisionType, j_collisionTypeFactory%f_PICKUP)) then
            j_collidableDestroyableDamageableLayer => CollidableDestroyableDamageableLayer_jcast(j_ownerLayer)
            jtemp2 => j_collidableDestroyableDamageableLayer%jm_getPickupBehavior_0()
            call jtemp2%jm_doPickupLayer_1(PickedUpLayerInterface_jcast(j_collidableInterfaceCompositeInterface))
        else if (JR_same(j_collisionType, j_collisionTypeFactory%f_COLLISION)) then
            call this%CollidableDestroyableDamageableBehavior%jm_collide_2(j_ownerLayer, j_collidableInterfaceCompositeInterface)
        else
            call this%jm_collideVehicle_2(j_ownerLayer, VehiclePropertiesCompositeInterface_jcast(j_collidableInterfaceCompositeInterface))
        end if
  end subroutine

  recursive subroutine CollidableVehicleBehavior_jm_collideInterface_2(this, j_ownerLayer, j_collidableInterfaceCompositeInterface)
    class(CollidableVehicleBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(CollidableInterfaceCompositeInterface), target, optional :: j_collidableInterfaceCompositeInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call ForcedLogUtil_jm_log_2('Don''t Use Interface Version It Is Slower', this)
  end subroutine

  recursive subroutine CollidableVehicleBehavior_jm_collideVehicle_2(this, j_ownerLayer, j_vehiclePropertiesCompositeInterface)
    class(CollidableVehicleBehavior), target :: this
    class(CollidableCompositeLayer), target, optional :: j_ownerLayer
    class(VehiclePropertiesCompositeInterface), target, optional :: j_vehiclePropertiesCompositeInterface
    class(VehiclePropertiesCompositeInterface), pointer :: j_ownerVehicleLayerInterface
    class(VehicleProperties), pointer :: j_ownerVehicleProperties
    class(VehicleProperties), pointer :: j_vehicleProperties
    integer(8) :: j_impactVelocityX
    integer(8) :: j_impactVelocityY
    class(BasicDecimal), pointer :: jtemp3
    class(VelocityProperties), pointer :: jtemp4
    class(BasicDecimal), pointer :: jtemp5
    class(VelocityProperties), pointer :: jtemp6
    class(BasicDecimal), pointer :: jtemp7
    class(VelocityProperties), pointer :: jtemp8
    class(BasicDecimal), pointer :: jtemp9
    class(VelocityProperties), pointer :: jtemp10
    class(BasicDecimal), pointer :: jtemp11
    class(VelocityProperties), pointer :: jtemp12
    class(BasicDecimal), pointer :: jtemp13
    class(VelocityProperties), pointer :: jtemp14
    class(BasicDecimal), pointer :: jtemp15
    class(VelocityProperties), pointer :: jtemp16
    class(BasicDecimal), pointer :: jtemp17
    class(VelocityProperties), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_ownerVehicleLayerInterface => VehiclePropertiesCompositeInterface_jcast(j_ownerLayer)
        j_ownerVehicleProperties => j_ownerVehicleLayerInterface%jm_getVehicleProperties_0()
        j_vehicleProperties => j_vehiclePropertiesCompositeInterface%jm_getVehicleProperties_0()
        jtemp4 => j_ownerVehicleProperties%jm_getVelocityProperties_0()
        jtemp6 => j_vehicleProperties%jm_getVelocityProperties_0()
        jtemp3 => jtemp4%jm_getVelocityXBasicDecimalP_0()
        jtemp5 => jtemp6%jm_getVelocityXBasicDecimalP_0()
        j_impactVelocityX = (jtemp3%jm_getUnscaled_0() - jtemp5%jm_getUnscaled_0())
        jtemp8 => j_ownerVehicleProperties%jm_getVelocityProperties_0()
        jtemp10 => j_vehicleProperties%jm_getVelocityProperties_0()
        jtemp7 => jtemp8%jm_getVelocityYBasicDecimalP_0()
        jtemp9 => jtemp10%jm_getVelocityYBasicDecimalP_0()
        j_impactVelocityY = (jtemp7%jm_getUnscaled_0() - jtemp9%jm_getUnscaled_0())
        if ((j_impactVelocityX /= 0_8)) then
            this%f_halfImpactVelocityX = (shifta(j_impactVelocityX, iand(1, 63)))
            jtemp12 => j_ownerVehicleProperties%jm_getVelocityProperties_0()
            jtemp11 => jtemp12%jm_getVelocityXBasicDecimalP_0()
            call jtemp11%jm_addlong_1(this%f_halfImpactVelocityX)
            jtemp14 => j_vehicleProperties%jm_getVelocityProperties_0()
            jtemp13 => jtemp14%jm_getVelocityXBasicDecimalP_0()
            call jtemp13%jm_addlong_1(this%f_halfImpactVelocityX)
        else
            continue
        end if
        if ((j_impactVelocityY /= 0_8)) then
            this%f_halfImpactVelocityY = (shifta(j_impactVelocityY, iand(1, 63)))
            jtemp16 => j_ownerVehicleProperties%jm_getVelocityProperties_0()
            jtemp15 => jtemp16%jm_getVelocityYBasicDecimalP_0()
            call jtemp15%jm_addlong_1(this%f_halfImpactVelocityY)
            jtemp18 => j_vehicleProperties%jm_getVelocityProperties_0()
            jtemp17 => jtemp18%jm_getVelocityXBasicDecimalP_0()
            call jtemp17%jm_addlong_1(this%f_halfImpactVelocityY)
        else
            continue
        end if
        call this%jm_collideFriction_1(j_ownerVehicleLayerInterface)
        call this%jm_collideFriction_1(j_vehiclePropertiesCompositeInterface)
        this%f_totalImpactVelocity = (j_impactVelocityX + j_impactVelocityY)
  end subroutine

  recursive subroutine CollidableVehicleBehavior_jm_collideFriction_1(this, j_vehiclePropertiesCompositeInterface)
    class(CollidableVehicleBehavior), target :: this
    class(VehiclePropertiesCompositeInterface), target, optional :: j_vehiclePropertiesCompositeInterface
    class(VehicleFrictionProperties), pointer :: j_vehicleFrictionProperties
    class(VehicleProperties), pointer :: jtemp19
    class(VehicleFrictionProperties), pointer :: jtemp20
    class(VehicleProperties), pointer :: jtemp21
    class(VehicleProperties), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp19 => j_vehiclePropertiesCompositeInterface%jm_getVehicleProperties_0()
        j_vehicleFrictionProperties => jtemp19%jm_getVehicleFrictionProperties_0()
        jtemp22 => j_vehiclePropertiesCompositeInterface%jm_getVehicleProperties_0()
        jtemp21 => j_vehiclePropertiesCompositeInterface%jm_getVehicleProperties_0()
        jtemp20 => jtemp21%jm_getVehicleFrictionProperties_0()
        call jtemp20%jm_friction_2(jtemp22%jm_getVelocityProperties_0(), j_vehicleFrictionProperties%jm_getCrashFrictionNominator_0())
  end subroutine
end module CollidableVehicleBehavior_m

function CollidableVehicleBehavior_jnew_1_jext(p1) result(this)
  use CollidableVehicleBehavior_m, only: JObject, CollidableVehicleBehavior_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => CollidableVehicleBehavior_jnew_1(p1)
end function

