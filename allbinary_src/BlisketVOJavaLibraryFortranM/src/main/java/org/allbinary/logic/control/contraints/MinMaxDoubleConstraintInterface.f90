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
! package org.allbinary.logic.control.contraints
module MinMaxDoubleConstraintInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: MinMaxDoubleConstraintInterface
  contains
    procedure :: jm_getMax_0 => MinMaxDoubleConstraintInterface_jm_getMax_0
    procedure :: jm_getMin_0 => MinMaxDoubleConstraintInterface_jm_getMin_0
    procedure :: jm_setMax_1 => MinMaxDoubleConstraintInterface_jm_setMax_1
    procedure :: jm_setMin_1 => MinMaxDoubleConstraintInterface_jm_setMin_1
  end type


contains

  function MinMaxDoubleConstraintInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MinMaxDoubleConstraintInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MinMaxDoubleConstraintInterface)
      jresult => object
    end select
  end function

  function MinMaxDoubleConstraintInterface_jnew_0() result(this)
    class(MinMaxDoubleConstraintInterface), pointer :: this
    allocate(this)
    this%jclass = 'MinMaxDoubleConstraintInterface'
  end function

  recursive function MinMaxDoubleConstraintInterface_jm_getMax_0(this) result(jresult)
    class(MinMaxDoubleConstraintInterface), target :: this
    real(8) :: jresult
    error stop 'AbstractMethodError: MinMaxDoubleConstraintInterface.getMax'
  end function

  recursive function MinMaxDoubleConstraintInterface_jm_getMin_0(this) result(jresult)
    class(MinMaxDoubleConstraintInterface), target :: this
    real(8) :: jresult
    error stop 'AbstractMethodError: MinMaxDoubleConstraintInterface.getMin'
  end function

  recursive subroutine MinMaxDoubleConstraintInterface_jm_setMax_1(this, j_max)
    class(MinMaxDoubleConstraintInterface), target :: this
    real(8), value :: j_max
    error stop 'AbstractMethodError: MinMaxDoubleConstraintInterface.setMax'
  end subroutine

  recursive subroutine MinMaxDoubleConstraintInterface_jm_setMin_1(this, j_min)
    class(MinMaxDoubleConstraintInterface), target :: this
    real(8), value :: j_min
    error stop 'AbstractMethodError: MinMaxDoubleConstraintInterface.setMin'
  end subroutine
end module MinMaxDoubleConstraintInterface_m

