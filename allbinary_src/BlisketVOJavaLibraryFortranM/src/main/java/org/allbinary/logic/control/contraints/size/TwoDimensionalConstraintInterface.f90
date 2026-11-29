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
! package org.allbinary.logic.control.contraints.size
module TwoDimensionalConstraintInterface_m
  use JR_m
  use SizeConstraintInterface_m
  implicit none

  type, extends(JObject) :: TwoDimensionalConstraintInterface
  contains
    procedure :: jm_getHeight_0 => TwoDimensionalConstraintInterface_jm_getHeight_0
    procedure :: jm_getWidth_0 => TwoDimensionalConstraintInterface_jm_getWidth_0
    procedure :: jm_setHeight_1 => TwoDimensionalConstraintInterface_jm_setHeight_1
    procedure :: jm_setWidth_1 => TwoDimensionalConstraintInterface_jm_setWidth_1
  end type


contains

  function TwoDimensionalConstraintInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TwoDimensionalConstraintInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TwoDimensionalConstraintInterface)
      jresult => object
    end select
  end function

  function TwoDimensionalConstraintInterface_jnew_0() result(this)
    class(TwoDimensionalConstraintInterface), pointer :: this
    allocate(this)
    this%jclass = 'TwoDimensionalConstraintInterface'
  end function

  recursive function TwoDimensionalConstraintInterface_jm_getHeight_0(this) result(jresult)
    class(TwoDimensionalConstraintInterface), target :: this
    class(SizeConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: TwoDimensionalConstraintInterface.getHeight'
  end function

  recursive function TwoDimensionalConstraintInterface_jm_getWidth_0(this) result(jresult)
    class(TwoDimensionalConstraintInterface), target :: this
    class(SizeConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: TwoDimensionalConstraintInterface.getWidth'
  end function

  recursive subroutine TwoDimensionalConstraintInterface_jm_setHeight_1(this, j_heightSizeConstraintInterface)
    class(TwoDimensionalConstraintInterface), target :: this
    class(SizeConstraintInterface), target, optional :: j_heightSizeConstraintInterface
    error stop 'AbstractMethodError: TwoDimensionalConstraintInterface.setHeight'
  end subroutine

  recursive subroutine TwoDimensionalConstraintInterface_jm_setWidth_1(this, j_widthSizeConstraintInterface)
    class(TwoDimensionalConstraintInterface), target :: this
    class(SizeConstraintInterface), target, optional :: j_widthSizeConstraintInterface
    error stop 'AbstractMethodError: TwoDimensionalConstraintInterface.setWidth'
  end subroutine
end module TwoDimensionalConstraintInterface_m

