! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
module MultiSelectPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CommonSeps_m
  use StringMaker_m
  use StringUtil_m
  use BasicColorFactory_m
  use NullUtil_m
  use SelectionHudPaintable_m
  use RTSLayer_m
  use PrimitiveLongUtil_m
  implicit none

  type, extends(SelectionHudPaintable) :: MultiSelectPaintable
    class(BasicArrayList), pointer :: f_rootNameList => null()
    integer(4), allocatable :: f_totalCharArray(:)
    character(len=:), allocatable :: f_rootNamesString
    character(len=:), allocatable :: f_TOTAL
    integer(4) :: f_totalWidth = 0
    integer(4) :: f_textLine2Y = 0
  contains
    procedure :: jm_updateMeasurement_1 => MultiSelectPaintable_jm_updateMeasurement_1
    procedure :: jm_update_1 => MultiSelectPaintable_jm_update_1
    procedure :: jm_clear_0 => MultiSelectPaintable_jm_clear_0
    procedure :: jm_paint_1 => MultiSelectPaintable_jm_paint_1
  end type


contains

  function MultiSelectPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultiSelectPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultiSelectPaintable)
      jresult => object
    end select
  end function

  recursive function MultiSelectPaintable_jnew_0() result(this)
    class(MultiSelectPaintable), pointer :: this
    class(NullUtil), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(BasicColorFactory), pointer :: jtemp3
    allocate(this)
    this%jclass = 'MultiSelectPaintable'
    this%f_rootNamesString = ''
    this%f_TOTAL = ''
    this%f_rootNameList => BasicArrayListD_jnew_0()
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_totalCharArray = jtemp1%f_NULL_CHAR_ARRAY
    jtemp2 => StringUtil_jm_getInstance_0()
    this%f_rootNamesString = jtemp2%f_EMPTY_STRING
    this%f_TOTAL = 'Total Selected: '
    jtemp3 => BasicColorFactory_jm_getInstance_0()
    this%f_backgroundColor = jtemp3%f_GREY%jm_intValue_0()
    
    
        continue
  end function

  recursive subroutine MultiSelectPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(MultiSelectPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_updateMeasurement_1(j_graphics)
        j_font => j_graphics%jm_getFont_0()
        this%f_totalWidth = j_font%jm_stringWidth_1(this%f_TOTAL)
        this%f_textLine2Y = ((this%f_y + j_font%jm_getHeight_0()))
  end subroutine

  recursive subroutine MultiSelectPaintable_jm_update_1(this, j_list)
    class(MultiSelectPaintable), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_index
    character(len=:), allocatable :: j_COMMA_SEP
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_rootName
    class(PrimitiveLongUtil), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_clear_0()
        j_size = j_list%jm_size_0()
        jtemp4 => this%jm_getPrimitiveLongUtil_0()
        this%f_totalCharArray = jtemp4%jm_getCharArray_1(j_size)
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(j_list%jm_get_1(j_index))
            if ((.not. this%f_rootNameList%jm_contains_1(JR_boxString(j_rtsLayer%jm_getRootName_0())))) then
                jdiscardBoolean = this%f_rootNameList%jm_add_1(JR_boxString(j_rtsLayer%jm_getRootName_0()))
            end if
            j_index = j_index - 1
        end do
        jtemp5 => CommonSeps_jm_getInstance_0()
        j_COMMA_SEP = jtemp5%f_COMMA_SEP
        j_stringBuffer => StringMaker_jnew_0()
        j_index = (this%f_rootNameList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rootName = JR_toString(this%f_rootNameList%jm_get_1(j_index))
            jdiscardRef => j_stringBuffer%jm_append_1(j_rootName)
            if ((j_index /= 0)) then
                jdiscardRef => j_stringBuffer%jm_append_1(j_COMMA_SEP)
            end if
            j_index = j_index - 1
        end do
        this%f_rootNamesString = j_stringBuffer%jm_toString_0()
  end subroutine

  recursive subroutine MultiSelectPaintable_jm_clear_0(this)
    class(MultiSelectPaintable), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_rootNameList%jm_clear_0()
  end subroutine

  recursive subroutine MultiSelectPaintable_jm_paint_1(this, j_graphics)
    class(MultiSelectPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(PrimitiveLongUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_setColor_1(this%f_backgroundColor)
        call j_graphics%jm_drawRect_4(this%jm_getX_0(), this%f_y, this%jm_getWidth_0(), this%jm_getHeight_0())
        call j_graphics%jm_setColor_1(this%jm_getColor_0())
        call j_graphics%jm_drawString_4(this%f_TOTAL, this%f_textX, this%f_y, 0)
        jtemp6 => this%jm_getPrimitiveLongUtil_0()
        call j_graphics%jm_drawChars_6(this%f_totalCharArray, 0, jtemp6%jm_getCurrentTotalDigits_0(), (this%f_textX + this%f_totalWidth), this%f_y, 0)
        call j_graphics%jm_drawString_4(this%f_rootNamesString, this%f_textX, this%f_textLine2Y, 0)
  end subroutine
end module MultiSelectPaintable_m

function MultiSelectPaintable_jnew_0_jext() result(this)
  use MultiSelectPaintable_m, only: JObject, MultiSelectPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MultiSelectPaintable_jnew_0()
end function

