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
module VectorAnimationInterface_m
  use JR_m
  use ColorCompositeInterface_m
  use IndexedAnimationInterface_m
  use BasicColor_m
  implicit none

  type, extends(IndexedAnimationInterface) :: VectorAnimationInterface
  contains
    procedure :: jm_getPoints_1 => VectorAnimationInterface_jm_getPoints_1
    procedure :: jm_getBasicColorP_0 => VectorAnimationInterface_jm_getBasicColorP_0
    procedure :: jm_setBasicColorP_1 => VectorAnimationInterface_jm_setBasicColorP_1
  end type

  ! VectorAnimationInterface used as a ColorCompositeInterface
  type, extends(ColorCompositeInterface) :: VectorAnimationInterface_jas_ColorCompositeInterface
    class(VectorAnimationInterface), pointer :: jtarget => null()
  contains
    procedure :: jm_getBasicColorP_0 => VectorAnimationInterface_jas_ColorCompositeInterface_j_f89bf09e
  end type


contains

  function VectorAnimationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VectorAnimationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VectorAnimationInterface)
      jresult => object
    class is (VectorAnimationInterface_jas_ColorCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function VectorAnimationInterface_jas_ColorCompositeInterface_jnew(object) result(jresult)
    class(VectorAnimationInterface), target :: object
    class(VectorAnimationInterface_jas_ColorCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'VectorAnimationInterface'
    jresult%jtarget => object
  end function

  recursive function VectorAnimationInterface_jas_ColorCompositeInterface_j_f89bf09e(this) result(jresult)
    class(VectorAnimationInterface_jas_ColorCompositeInterface), target :: this
    class(BasicColor), pointer :: jresult
    jresult => this%jtarget%jm_getBasicColorP_0()
  end function

  function VectorAnimationInterface_jnew_0() result(this)
    class(VectorAnimationInterface), pointer :: this
    allocate(this)
    this%jclass = 'VectorAnimationInterface'
  end function

  recursive function VectorAnimationInterface_jm_getPoints_1(this, j_frame) result(jresult)
    class(VectorAnimationInterface), target :: this
    integer(4), value :: j_frame
    integer(4), allocatable :: jresult(:,:)
    error stop 'AbstractMethodError: VectorAnimationInterface.getPoints'
  end function

  recursive function VectorAnimationInterface_jm_getBasicColorP_0(this) result(jresult)
    class(VectorAnimationInterface), target :: this
    class(BasicColor), pointer :: jresult
    error stop 'AbstractMethodError: VectorAnimationInterface.getBasicColorP'
  end function

  recursive subroutine VectorAnimationInterface_jm_setBasicColorP_1(this, j_basicColor)
    class(VectorAnimationInterface), target :: this
    class(BasicColor), target, optional :: j_basicColor
    error stop 'AbstractMethodError: VectorAnimationInterface.setBasicColorP'
  end subroutine
end module VectorAnimationInterface_m

