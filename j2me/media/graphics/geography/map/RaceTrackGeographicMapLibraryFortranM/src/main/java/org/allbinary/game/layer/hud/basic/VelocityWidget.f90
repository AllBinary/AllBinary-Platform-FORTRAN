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
module VelocityWidget_m
  use JR_m
  use Font_m
  use Graphics_m
  use OpenGLFeatureUtil_m
  use BasicHud_m
  use BasicColor_m
  use MyFontProcessor_m
  use MathUtil_m
  use PrimitiveLongSingleton_m
  use PrimitiveLongUtil_m
  implicit none

  type, extends(BasicHud) :: VelocityWidget
    integer(4), allocatable :: f_KILOMETERS_PER_HOUR_STR(:)
    integer(4) :: f_totalChars = 0
    integer(4) :: f_velocity = 0
    integer(4) :: f_maxVelocity = 0
    integer(4), allocatable :: f_string(:)
    integer(4) :: f_totalDigits = 0
    integer(4) :: f_powerOfTenVelocity = 0
    class(PrimitiveLongUtil), pointer :: f_primitiveLongUtil => null()
    integer(4) :: f_offset = 0
    integer(4) :: f_offset2 = 0
  contains
    procedure :: jm_updateMeasurement_1 => VelocityWidget_jm_updateMeasurement_1
    procedure :: jm_get_0 => VelocityWidget_jm_get_0
    procedure :: jm_add_1 => VelocityWidget_jm_add_1
    procedure :: jm_set_1 => VelocityWidget_jm_set_1
    procedure :: jm_reduce_1 => VelocityWidget_jm_reduce_1
    procedure :: jm_paint_1 => VelocityWidget_jm_paint_1
  end type


contains

  function VelocityWidget_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VelocityWidget), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VelocityWidget)
      jresult => object
    end select
  end function

  recursive function VelocityWidget_jnew_4(j_powerOfTenVelocity, j_location, j_direction, j_basicColor) result(this)
    integer(4), value :: j_powerOfTenVelocity
    integer(4), value :: j_location
    integer(4), value :: j_direction
    class(BasicColor), target, optional :: j_basicColor
    class(VelocityWidget), pointer :: this
    class(PrimitiveLongSingleton), pointer :: jtemp1
    allocate(this)
    this%jclass = 'VelocityWidget'
    this%f_KILOMETERS_PER_HOUR_STR = [integer(4) :: iachar(' '), iachar('k'), iachar('m'), iachar('/'), iachar('h')]
    this%f_totalChars = size(this%f_KILOMETERS_PER_HOUR_STR, 1)
    
    
    jtemp1 => PrimitiveLongSingleton_jm_getInstance_0()
    this%f_string = jtemp1%f_ZERO
    this%f_totalDigits = 1
    
    
    this%f_offset = 0
    this%f_offset2 = 0
        continue ! super()
        this%f_powerOfTenVelocity = j_powerOfTenVelocity
        this%f_maxVelocity = j_powerOfTenVelocity
        this%f_velocity = 0
        this%f_primitiveLongUtil => PrimitiveLongUtil_jm_createPowerOfTen_1(j_powerOfTenVelocity)
        this%f_updateMaxHeight = 14
  end function

  recursive subroutine VelocityWidget_jm_updateMeasurement_1(this, j_graphics)
    class(VelocityWidget), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    class(MathUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_font => j_graphics%jm_getFont_0()
        jtemp2 => MathUtil_jm_getInstance_0()
        this%f_updateMaxWidth = (j_font%jm_getSize_0() * (((5 + jtemp2%jm_getTotalDigits_1(this%f_powerOfTenVelocity)) + 1)))
        call this%BasicHud%jm_updateMeasurement_1(j_graphics)
        this%f_offset = (MyFontProcessor_jm_defaultStringWidth_2(j_font, this%f_primitiveLongUtil%jm_getMaxDigits_0()) + MyFontProcessor_jm_defaultStringWidth_2(j_font, 2))
        this%f_offset2 = ((this%f_offset - MyFontProcessor_jm_defaultStringWidth_2(j_font, this%f_totalDigits)) - MyFontProcessor_jm_defaultStringWidth_2(j_font, 2))
  end subroutine

  recursive function VelocityWidget_jm_get_0(this) result(jresult)
    class(VelocityWidget), target :: this
    integer(4) :: jresult
        jresult = this%f_velocity
        return
  end function

  recursive subroutine VelocityWidget_jm_add_1(this, j_value)
    class(VelocityWidget), target :: this
    integer(4), value :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_set_1((this%f_velocity + j_value))
  end subroutine

  recursive subroutine VelocityWidget_jm_set_1(this, j_value)
    class(VelocityWidget), target :: this
    integer(4), value :: j_value
    integer(4) :: j_lastVelocity
    class(OpenGLFeatureUtil), pointer :: jtemp3
        j_lastVelocity = this%f_velocity
        this%f_velocity = j_value
        if ((this%f_velocity > this%f_maxVelocity)) then
            this%f_velocity = 0
        end if
        if ((j_lastVelocity /= this%f_velocity)) then
            this%f_string = this%f_primitiveLongUtil%jm_getCharArray_1((this%f_velocity * 18))
            jtemp3 => OpenGLFeatureUtil_jm_getInstance_0()
            if (jtemp3%jm_isAnyThreed_0()) then
                this%f_totalDigits = (this%f_primitiveLongUtil%jm_getCurrentTotalDigits_0() + 1)
            else
                this%f_totalDigits = this%f_primitiveLongUtil%jm_getCurrentTotalDigits_0()
            end if
            this%f_myFontProcessor => this%f_updateMyFontProcessor
        end if
  end subroutine

  recursive subroutine VelocityWidget_jm_reduce_1(this, j_value)
    class(VelocityWidget), target :: this
    integer(4), value :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_set_1((this%f_velocity - j_value))
  end subroutine

  recursive subroutine VelocityWidget_jm_paint_1(this, j_graphics)
    class(VelocityWidget), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicHud%jm_paintDXY_9(j_graphics, this%f_string, 0, this%f_totalDigits, this%f_KILOMETERS_PER_HOUR_STR, 0, this%f_totalChars, this%f_offset2, this%f_offset)
  end subroutine
end module VelocityWidget_m

