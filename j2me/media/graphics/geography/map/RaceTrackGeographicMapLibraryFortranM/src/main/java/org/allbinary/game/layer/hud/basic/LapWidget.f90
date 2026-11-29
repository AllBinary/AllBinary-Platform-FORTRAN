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
module LapWidget_m
  use JR_m
  use Graphics_m
  use StringMaker_m
  use StringUtil_m
  use BasicHud_m
  use LapInfo_m
  use BasicColor_m
  implicit none

  type, extends(BasicHud) :: LapWidget
    character(len=:), allocatable :: f_LAP_STR
    character(len=:), allocatable :: f_OF_STR
    character(len=:), allocatable :: f_string
  contains
    procedure :: jm_update_1 => LapWidget_jm_update_1
    procedure :: jm_paint_1 => LapWidget_jm_paint_1
  end type


contains

  function LapWidget_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LapWidget), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LapWidget)
      jresult => object
    end select
  end function

  recursive function LapWidget_jnew_3(j_location, j_direction, j_basicColor) result(this)
    integer(4), value :: j_location
    integer(4), value :: j_direction
    class(BasicColor), target, optional :: j_basicColor
    class(LapWidget), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'LapWidget'
    this%f_LAP_STR = ''
    this%f_OF_STR = ''
    this%f_string = ''
    this%f_LAP_STR = 'Lap '
    this%f_OF_STR = ' of '
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_string = jtemp1%f_EMPTY_STRING
        continue ! super()
        this%f_updateMaxHeight = 15
        this%f_updateMaxWidth = 40
  end function

  recursive subroutine LapWidget_jm_update_1(this, j_lapInfo)
    class(LapWidget), target :: this
    class(LapInfo), target, optional :: j_lapInfo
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
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_LAP_STR)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_lapInfo%jm_getCurrentLap_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_OF_STR)
        jdiscardRef => j_stringBuffer%jm_appendint_1(j_lapInfo%jm_getTotalLaps_0())
        this%f_string = j_stringBuffer%jm_toString_0()
  end subroutine

  recursive subroutine LapWidget_jm_paint_1(this, j_graphics)
    class(LapWidget), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicHud%jm_paintString_2(j_graphics, this%f_string)
  end subroutine
end module LapWidget_m

