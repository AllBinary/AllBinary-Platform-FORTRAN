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
! package org.allbinary.input.automation.actions.script.condition
module ColorAtActionScriptConditionInterface_m
  use JR_m
  use ColorRangeInterface_m
  use Point_m
  implicit none

  type, extends(JObject) :: ColorAtActionScriptConditionInterface
  contains
    procedure :: jm_getPoint_0 => ColorAtActionScriptConditionInterface_jm_getPoint_0
    procedure :: jm_setPoint_1 => ColorAtActionScriptConditionInterface_jm_setPoint_1
    procedure :: jm_getColorRangeInterface_0 => ColorAtActionScriptConditionInterface_jm_getColorRange_df59fa8c
    procedure :: jm_setColorRangeInterface_1 => ColorAtActionScriptConditionInterface_jm_setColorRange_af6cad01
    procedure :: jm_log_0 => ColorAtActionScriptConditionInterface_jm_log_0
  end type


contains

  function ColorAtActionScriptConditionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAtActionScriptConditionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAtActionScriptConditionInterface)
      jresult => object
    end select
  end function

  function ColorAtActionScriptConditionInterface_jnew_0() result(this)
    class(ColorAtActionScriptConditionInterface), pointer :: this
    allocate(this)
    this%jclass = 'ColorAtActionScriptConditionInterface'
  end function

  recursive function ColorAtActionScriptConditionInterface_jm_getPoint_0(this) result(jresult)
    class(ColorAtActionScriptConditionInterface), target :: this
    class(Point), pointer :: jresult
    error stop 'AbstractMethodError: ColorAtActionScriptConditionInterface.getPoint'
  end function

  recursive subroutine ColorAtActionScriptConditionInterface_jm_setPoint_1(this, j_point)
    class(ColorAtActionScriptConditionInterface), target :: this
    class(Point), target, optional :: j_point
    error stop 'AbstractMethodError: ColorAtActionScriptConditionInterface.setPoint'
  end subroutine

  recursive function ColorAtActionScriptConditionInterface_jm_getColorRange_df59fa8c(this) result(jresult)
    class(ColorAtActionScriptConditionInterface), target :: this
    class(ColorRangeInterface), pointer :: jresult
    error stop 'AbstractMethodError: ColorAtActionScriptConditionInterface.getColorRangeInterface'
  end function

  recursive subroutine ColorAtActionScriptConditionInterface_jm_setColorRange_af6cad01(this, j_colorRangeInterface)
    class(ColorAtActionScriptConditionInterface), target :: this
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
    error stop 'AbstractMethodError: ColorAtActionScriptConditionInterface.setColorRangeInterface'
  end subroutine

  recursive subroutine ColorAtActionScriptConditionInterface_jm_log_0(this)
    class(ColorAtActionScriptConditionInterface), target :: this
    error stop 'AbstractMethodError: ColorAtActionScriptConditionInterface.log'
  end subroutine
end module ColorAtActionScriptConditionInterface_m

