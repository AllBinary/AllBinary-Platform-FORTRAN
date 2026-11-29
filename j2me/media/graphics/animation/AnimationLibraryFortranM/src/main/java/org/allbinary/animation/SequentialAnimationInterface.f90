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
module SequentialAnimationInterface_m
  use JR_m
  use AnimationInterface_m
  use SequenceInterface_m
  implicit none

  type, extends(AnimationInterface) :: SequentialAnimationInterface
  contains
    procedure :: jm_getSize_0 => SequentialAnimationInterface_jm_getSize_0
    procedure :: jm_previousFrame_0 => SequentialAnimationInterface_jm_previousFrame_0
    procedure :: jm_getSequence_0 => SequentialAnimationInterface_jm_getSequence_0
    procedure :: jm_setSequence_1 => SequentialAnimationInterface_jm_setSequence_1
  end type

  ! SequentialAnimationInterface used as a SequenceInterface
  type, extends(SequenceInterface) :: SequentialAnimationInterface_jas_SequenceInterface
    class(SequentialAnimationInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_getSequence_0 => SequentialAnimationInterface_jas_SequenceInterface_jm__a673c241
    procedure :: jm_setSequence_1 => SequentialAnimationInterface_jas_SequenceInterface_jm__d498104e
  end type


contains

  function SequentialAnimationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SequentialAnimationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SequentialAnimationInterface)
      jresult => object
    class is (SequentialAnimationInterface_jas_SequenceInterface)
      jresult => object%jtarget
    end select
  end function

  function SequentialAnimationInterface_jas_SequenceInterface_jnew(object) result(jresult)
    class(SequentialAnimationInterface), target :: object
    class(SequentialAnimationInterface_jas_SequenceInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SequentialAnimationInterface'
    jresult%jtarget => object
  end function

  recursive function SequentialAnimationInterface_jas_SequenceInterface_jm__a673c241(this) result(jresult)
    class(SequentialAnimationInterface_jas_SequenceInterface), target :: this
    integer(4), allocatable :: jresult(:)
    jresult = this%jtarget%jm_getSequence_0()
  end function

  recursive subroutine SequentialAnimationInterface_jas_SequenceInterface_jm__d498104e(this, j_sequence)
    class(SequentialAnimationInterface_jas_SequenceInterface), target :: this
    integer(4) :: j_sequence(:)
    call this%jtarget%jm_setSequence_1(j_sequence)
  end subroutine

  function SequentialAnimationInterface_jnew_0() result(this)
    class(SequentialAnimationInterface), pointer :: this
    allocate(this)
    this%jclass = 'SequentialAnimationInterface'
  end function

  recursive function SequentialAnimationInterface_jm_getSize_0(this) result(jresult)
    class(SequentialAnimationInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: SequentialAnimationInterface.getSize'
  end function

  recursive subroutine SequentialAnimationInterface_jm_previousFrame_0(this)
    class(SequentialAnimationInterface), target :: this
    error stop 'AbstractMethodError: SequentialAnimationInterface.previousFrame'
  end subroutine

  recursive function SequentialAnimationInterface_jm_getSequence_0(this) result(jresult)
    class(SequentialAnimationInterface), target :: this
    integer(4), allocatable :: jresult(:)
    error stop 'AbstractMethodError: SequentialAnimationInterface.getSequence'
  end function

  recursive subroutine SequentialAnimationInterface_jm_setSequence_1(this, j_sequence)
    class(SequentialAnimationInterface), target :: this
    integer(4) :: j_sequence(:)
    error stop 'AbstractMethodError: SequentialAnimationInterface.setSequence'
  end subroutine
end module SequentialAnimationInterface_m

