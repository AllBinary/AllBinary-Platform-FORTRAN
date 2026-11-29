! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module LinePathRelativeAnimation_m
  use JR_m
  use Graphics_m
  use GPoint_m
  use ABLayer_m
  use LinePathAnimation_m
  implicit none

  type, extends(LinePathAnimation) :: LinePathRelativeAnimation
  contains
    procedure :: jm_paint_4 => LinePathRelativeAnimation_jm_paint_4
  end type

  class(LinePathRelativeAnimation), pointer, save :: LinePathRelativeAnimation_jcell_instanceC => null()
  logical, save :: LinePathRelativeAnimation_jset_instanceC = .false.

contains

  function LinePathRelativeAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LinePathRelativeAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LinePathRelativeAnimation)
      jresult => object
    end select
  end function

  function LinePathRelativeAnimation_jstatic_instanceC() result(jresult)
    class(LinePathRelativeAnimation), pointer :: jresult
    if (.not. LinePathRelativeAnimation_jset_instanceC) then
      LinePathRelativeAnimation_jset_instanceC = .true.
      LinePathRelativeAnimation_jcell_instanceC => LinePathRelativeAnimation_jnew_0()
    end if
    jresult => LinePathRelativeAnimation_jcell_instanceC
  end function

  subroutine LinePathRelativeAnimation_jsetstatic_instanceC(jvalue)
    class(LinePathRelativeAnimation), target, optional :: jvalue
    LinePathRelativeAnimation_jset_instanceC = .true.
    if (present(jvalue)) then
      LinePathRelativeAnimation_jcell_instanceC => jvalue
    else
      LinePathRelativeAnimation_jcell_instanceC => null()
    end if
  end subroutine

  function LinePathRelativeAnimation_jnew_0() result(this)
    class(LinePathRelativeAnimation), pointer :: this
    allocate(this)
    this%jclass = 'LinePathRelativeAnimation'
  end function

  recursive function LinePathRelativeAnimation_jm_getInstance_0() result(jresult)
    class(LinePathAnimation), pointer :: jresult
        jresult => LinePathRelativeAnimation_jstatic_instanceC()
        return
  end function

  recursive subroutine LinePathRelativeAnimation_jm_paint_4(this, j_graphics, j_point, j_nextPoint, j_tiledLayer)
    class(LinePathRelativeAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    class(GPoint), target, optional :: j_point
    class(GPoint), target, optional :: j_nextPoint
    class(ABLayer), target, optional :: j_tiledLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawLine_4((j_nextPoint%jm_getX_0() - j_tiledLayer%jm_getXP_0()), (j_nextPoint%jm_getY_0() - j_tiledLayer%jm_getYP_0()), (j_point%jm_getX_0() - j_tiledLayer%jm_getXP_0()), (j_point%jm_getY_0() - j_tiledLayer%jm_getYP_0()))
  end subroutine
end module LinePathRelativeAnimation_m

function LinePathRelativeAnimation_jnew_0_jext() result(this)
  use LinePathRelativeAnimation_m, only: JObject, LinePathRelativeAnimation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LinePathRelativeAnimation_jnew_0()
end function

