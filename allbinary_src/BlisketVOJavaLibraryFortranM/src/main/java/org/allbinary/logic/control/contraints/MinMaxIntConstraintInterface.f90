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
module MinMaxIntConstraintInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: MinMaxIntConstraintInterface
  contains
    procedure :: jm_getMax_0 => MinMaxIntConstraintInterface_jm_getMax_0
    procedure :: jm_getMin_0 => MinMaxIntConstraintInterface_jm_getMin_0
    procedure :: jm_setMax_1 => MinMaxIntConstraintInterface_jm_setMax_1
    procedure :: jm_setMin_1 => MinMaxIntConstraintInterface_jm_setMin_1
  end type


contains

  function MinMaxIntConstraintInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MinMaxIntConstraintInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MinMaxIntConstraintInterface)
      jresult => object
    end select
  end function

  function MinMaxIntConstraintInterface_jnew_0() result(this)
    class(MinMaxIntConstraintInterface), pointer :: this
    allocate(this)
    this%jclass = 'MinMaxIntConstraintInterface'
  end function

  recursive function MinMaxIntConstraintInterface_jm_getMax_0(this) result(jresult)
    class(MinMaxIntConstraintInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MinMaxIntConstraintInterface.getMax'
  end function

  recursive function MinMaxIntConstraintInterface_jm_getMin_0(this) result(jresult)
    class(MinMaxIntConstraintInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MinMaxIntConstraintInterface.getMin'
  end function

  recursive subroutine MinMaxIntConstraintInterface_jm_setMax_1(this, j_max)
    class(MinMaxIntConstraintInterface), target :: this
    integer(4), value :: j_max
    error stop 'AbstractMethodError: MinMaxIntConstraintInterface.setMax'
  end subroutine

  recursive subroutine MinMaxIntConstraintInterface_jm_setMin_1(this, j_min)
    class(MinMaxIntConstraintInterface), target :: this
    integer(4), value :: j_min
    error stop 'AbstractMethodError: MinMaxIntConstraintInterface.setMin'
  end subroutine
end module MinMaxIntConstraintInterface_m

