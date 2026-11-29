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
! package org.allbinary.animation
module RotationAnimationInterface_m
  use JR_m
  use DirectionalInterface_m
  use AngleInfo_m
  use IndexedAnimationInterface_m
  use Angle_m
  use Direction_m
  implicit none

  type, extends(IndexedAnimationInterface) :: RotationAnimationInterface
  contains
    procedure :: jm_getAngleInfoP_0 => RotationAnimationInterface_jm_getAngleInfoP_0
    procedure :: jm_nextRotation_0 => RotationAnimationInterface_jm_nextRotation_0
    procedure :: jm_previousRotation_0 => RotationAnimationInterface_jm_previousRotation_0
    procedure :: jm_adjustFrame_1 => RotationAnimationInterface_jm_adjustFrame_1
    procedure :: jm_adjustFrameToAngle_1 => RotationAnimationInterface_jm_adjustFrameToAngle_1
    procedure :: jm_setFrameByDirection_1 => RotationAnimationInterface_jm_setFrameByDirection_1
    procedure :: jm_setFrameToAngle_1 => RotationAnimationInterface_jm_setFrameToAngle_1
  end type

  ! RotationAnimationInterface used as a DirectionalInterface
  type, extends(DirectionalInterface) :: RotationAnimationInterface_jas_DirectionalInterface
    class(RotationAnimationInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_adjustFrame_1 => RotationAnimationInterface_jas_DirectionalInterface_jm_6468b435
    procedure :: jm_adjustFrameToAngle_1 => RotationAnimationInterface_jas_DirectionalInterface_jm_256362c7
    procedure :: jm_setFrameByDirection_1 => RotationAnimationInterface_jas_DirectionalInterface_jm_e895c214
    procedure :: jm_setFrameToAngle_1 => RotationAnimationInterface_jas_DirectionalInterface_jm_2f4e0544
  end type


contains

  function RotationAnimationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RotationAnimationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RotationAnimationInterface)
      jresult => object
    class is (RotationAnimationInterface_jas_DirectionalInterface)
      jresult => object%jtarget
    end select
  end function

  function RotationAnimationInterface_jas_DirectionalInterface_jnew(object) result(jresult)
    class(RotationAnimationInterface), target :: object
    class(RotationAnimationInterface_jas_DirectionalInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RotationAnimationInterface'
    jresult%jtarget => object
  end function

  recursive subroutine RotationAnimationInterface_jas_DirectionalInterface_jm_6468b435(this, j_angle)
    class(RotationAnimationInterface_jas_DirectionalInterface), target :: this
    integer(4), value :: j_angle
    call this%jtarget%jm_adjustFrame_1(j_angle)
  end subroutine

  recursive subroutine RotationAnimationInterface_jas_DirectionalInterface_jm_256362c7(this, j_newAngle)
    class(RotationAnimationInterface_jas_DirectionalInterface), target :: this
    class(Angle), target, optional :: j_newAngle
    call this%jtarget%jm_adjustFrameToAngle_1(j_newAngle)
  end subroutine

  recursive subroutine RotationAnimationInterface_jas_DirectionalInterface_jm_e895c214(this, j_direction)
    class(RotationAnimationInterface_jas_DirectionalInterface), target :: this
    class(Direction), target, optional :: j_direction
    call this%jtarget%jm_setFrameByDirection_1(j_direction)
  end subroutine

  recursive subroutine RotationAnimationInterface_jas_DirectionalInterface_jm_2f4e0544(this, j_angle)
    class(RotationAnimationInterface_jas_DirectionalInterface), target :: this
    class(Angle), target, optional :: j_angle
    call this%jtarget%jm_setFrameToAngle_1(j_angle)
  end subroutine

  function RotationAnimationInterface_jnew_0() result(this)
    class(RotationAnimationInterface), pointer :: this
    allocate(this)
    this%jclass = 'RotationAnimationInterface'
  end function

  recursive function RotationAnimationInterface_jm_getAngleInfoP_0(this) result(jresult)
    class(RotationAnimationInterface), target :: this
    class(AngleInfo), pointer :: jresult
    error stop 'AbstractMethodError: RotationAnimationInterface.getAngleInfoP'
  end function

  recursive subroutine RotationAnimationInterface_jm_nextRotation_0(this)
    class(RotationAnimationInterface), target :: this
    error stop 'AbstractMethodError: RotationAnimationInterface.nextRotation'
  end subroutine

  recursive subroutine RotationAnimationInterface_jm_previousRotation_0(this)
    class(RotationAnimationInterface), target :: this
    error stop 'AbstractMethodError: RotationAnimationInterface.previousRotation'
  end subroutine

  recursive subroutine RotationAnimationInterface_jm_adjustFrame_1(this, j_angle)
    class(RotationAnimationInterface), target :: this
    integer(4), value :: j_angle
    error stop 'AbstractMethodError: RotationAnimationInterface.adjustFrame'
  end subroutine

  recursive subroutine RotationAnimationInterface_jm_adjustFrameToAngle_1(this, j_newAngle)
    class(RotationAnimationInterface), target :: this
    class(Angle), target, optional :: j_newAngle
    error stop 'AbstractMethodError: RotationAnimationInterface.adjustFrameToAngle'
  end subroutine

  recursive subroutine RotationAnimationInterface_jm_setFrameByDirection_1(this, j_direction)
    class(RotationAnimationInterface), target :: this
    class(Direction), target, optional :: j_direction
    error stop 'AbstractMethodError: RotationAnimationInterface.setFrameByDirection'
  end subroutine

  recursive subroutine RotationAnimationInterface_jm_setFrameToAngle_1(this, j_angle)
    class(RotationAnimationInterface), target :: this
    class(Angle), target, optional :: j_angle
    error stop 'AbstractMethodError: RotationAnimationInterface.setFrameToAngle'
  end subroutine
end module RotationAnimationInterface_m

