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
module TwoDimensionalConstraint_m
  use JR_m
  use Node_m
  use TwoDimensionalConstraintInterface_m
  use SizeConstraintInterface_m
  implicit none

  type, extends(TwoDimensionalConstraintInterface) :: TwoDimensionalConstraint
    class(SizeConstraintInterface), pointer :: f_widthSizeConstraintInterface => null()
    class(SizeConstraintInterface), pointer :: f_heightSizeConstraintInterface => null()
  contains
    procedure :: jm_getHeight_0 => TwoDimensionalConstraint_jm_getHeight_0
    procedure :: jm_getWidth_0 => TwoDimensionalConstraint_jm_getWidth_0
    procedure :: jm_setHeight_1 => TwoDimensionalConstraint_jm_setHeight_1
    procedure :: jm_setWidth_1 => TwoDimensionalConstraint_jm_setWidth_1
  end type


contains

  function TwoDimensionalConstraint_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TwoDimensionalConstraint), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TwoDimensionalConstraint)
      jresult => object
    end select
  end function

  recursive function TwoDimensionalConstraint_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TwoDimensionalConstraint), pointer :: this
    allocate(this)
    this%jclass = 'TwoDimensionalConstraint'
    
    
        continue
  end function

  recursive function TwoDimensionalConstraint_jm_getHeight_0(this) result(jresult)
    class(TwoDimensionalConstraint), target :: this
    class(SizeConstraintInterface), pointer :: jresult
        jresult => this%f_heightSizeConstraintInterface
        return
  end function

  recursive function TwoDimensionalConstraint_jm_getWidth_0(this) result(jresult)
    class(TwoDimensionalConstraint), target :: this
    class(SizeConstraintInterface), pointer :: jresult
        jresult => this%f_widthSizeConstraintInterface
        return
  end function

  recursive subroutine TwoDimensionalConstraint_jm_setHeight_1(this, j_heightSizeConstraintInterface)
    class(TwoDimensionalConstraint), target :: this
    class(SizeConstraintInterface), target, optional :: j_heightSizeConstraintInterface
        this%f_heightSizeConstraintInterface => j_heightSizeConstraintInterface
  end subroutine

  recursive subroutine TwoDimensionalConstraint_jm_setWidth_1(this, j_widthSizeConstraintInterface)
    class(TwoDimensionalConstraint), target :: this
    class(SizeConstraintInterface), target, optional :: j_widthSizeConstraintInterface
        this%f_widthSizeConstraintInterface => j_widthSizeConstraintInterface
  end subroutine
end module TwoDimensionalConstraint_m

