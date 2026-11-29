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
! package org.allbinary.game.layer.hud.basic
module PositionWidget_m
  use JR_m
  use Graphics_m
  use StringMaker_m
  use StringUtil_m
  use BasicHud_m
  use BasicColor_m
  use Integer_m
  implicit none

  type, extends(BasicHud) :: PositionWidget
    integer(4) :: f_position = 0
    character(len=:), allocatable :: f_positionString
  contains
    procedure :: jm_get_0 => PositionWidget_jm_get_0
    procedure :: jm_set_1 => PositionWidget_jm_set_1
    procedure :: jm_paint_1 => PositionWidget_jm_paint_1
  end type


contains

  function PositionWidget_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PositionWidget), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PositionWidget)
      jresult => object
    end select
  end function

  recursive function PositionWidget_jnew_4(j_position, j_location, j_direction, j_basicColor) result(this)
    integer(4), value :: j_position
    integer(4), value :: j_location
    integer(4), value :: j_direction
    class(BasicColor), target, optional :: j_basicColor
    class(PositionWidget), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'PositionWidget'
    this%f_positionString = ''
    
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_positionString = jtemp1%f_EMPTY_STRING
        continue ! super()
        this%f_updateMaxHeight = 10
        this%f_updateMaxWidth = 40
  end function

  recursive function PositionWidget_jm_get_0(this) result(jresult)
    class(PositionWidget), target :: this
    integer(4) :: jresult
        jresult = this%f_position
        return
  end function

  recursive subroutine PositionWidget_jm_set_1(this, j_position)
    class(PositionWidget), target :: this
    integer(4), value :: j_position
        this%f_position = j_position
        this%f_positionString = PositionWidget_jm_toString_1(this%jm_get_0())
  end subroutine

  recursive subroutine PositionWidget_jm_paint_1(this, j_graphics)
    class(PositionWidget), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicHud%jm_paintString_2(j_graphics, this%f_positionString)
  end subroutine

  recursive function PositionWidget_jm_toString_1(j_position) result(jresult)
    integer(4), value :: j_position
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_intString(j_position))
        if ((j_position == 1)) then
            jdiscardRef => j_stringBuffer%jm_append_1('st')
        else if ((j_position == 2)) then
            jdiscardRef => j_stringBuffer%jm_append_1('nd')
        else if ((j_position == 3)) then
            jdiscardRef => j_stringBuffer%jm_append_1('rd')
        else
            jdiscardRef => j_stringBuffer%jm_append_1('th')
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module PositionWidget_m

