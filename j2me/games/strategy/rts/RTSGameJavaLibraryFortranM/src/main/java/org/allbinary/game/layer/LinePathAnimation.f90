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
module LinePathAnimation_m
  use JR_m
  use Graphics_m
  use GPoint_m
  use ABLayer_m
  implicit none

  type, extends(JObject) :: LinePathAnimation
  contains
    procedure :: jm_paint_4 => LinePathAnimation_jm_paint_4
  end type

  class(LinePathAnimation), pointer, save :: LinePathAnimation_jcell_instance => null()
  logical, save :: LinePathAnimation_jset_instance = .false.

contains

  function LinePathAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LinePathAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LinePathAnimation)
      jresult => object
    end select
  end function

  function LinePathAnimation_jstatic_instance() result(jresult)
    class(LinePathAnimation), pointer :: jresult
    if (.not. LinePathAnimation_jset_instance) then
      LinePathAnimation_jset_instance = .true.
      LinePathAnimation_jcell_instance => LinePathAnimation_jnew_0()
    end if
    jresult => LinePathAnimation_jcell_instance
  end function

  subroutine LinePathAnimation_jsetstatic_instance(jvalue)
    class(LinePathAnimation), target, optional :: jvalue
    LinePathAnimation_jset_instance = .true.
    if (present(jvalue)) then
      LinePathAnimation_jcell_instance => jvalue
    else
      LinePathAnimation_jcell_instance => null()
    end if
  end subroutine

  function LinePathAnimation_jnew_0() result(this)
    class(LinePathAnimation), pointer :: this
    allocate(this)
    this%jclass = 'LinePathAnimation'
  end function

  recursive function LinePathAnimation_jm_getInstance_0() result(jresult)
    class(LinePathAnimation), pointer :: jresult
        jresult => LinePathAnimation_jstatic_instance()
        return
  end function

  recursive subroutine LinePathAnimation_jm_paint_4(this, j_graphics, j_point, j_nextPoint, j_tiledLayer)
    class(LinePathAnimation), target :: this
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
        call j_graphics%jm_drawLine_4(j_nextPoint%jm_getX_0(), j_nextPoint%jm_getY_0(), j_point%jm_getX_0(), j_point%jm_getY_0())
  end subroutine
end module LinePathAnimation_m

