! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
module TechnologyRTSInterfaceImageItem_m
  use JR_m
  use Font_m
  use Graphics_m
  use Image_m
  use NullImage_m
  use ABCustomImageItem_m
  use CharArrayFactory_m
  use BasicColor_m
  use MyFontProcessor_m
  use UpdateMyFontInterface_m
  use UpdateMyFontProcessor_m
  use PrimitiveLongUtil_m
  use RTSInterface_m
  implicit none

  type, extends(ABCustomImageItem) :: TechnologyRTSInterfaceImageItem
    class(RTSInterface), pointer :: f_rtsInterface => null()
    class(PrimitiveLongUtil), pointer :: f_primitiveLongUtil => null()
    character(len=:), allocatable :: f_LEVEL
    character(len=:), allocatable :: f_COST
    character(len=:), allocatable :: f_DOLLAR
    class(MyFontProcessor), pointer :: f_myFontProcessor => null()
    integer(4), allocatable :: f_costString(:)
    integer(4) :: f_costLength = 0
    integer(4), allocatable :: f_levelString(:)
    integer(4) :: f_levelLength = 0
    integer(4) :: f_adjustedCostLabelY = 0
    integer(4) :: f_adjustedCostX = 0
    integer(4) :: f_adjustedCostY = 0
    integer(4) :: f_adjustedLevelX = 0
    integer(4) :: f_adjustedLevelY = 0
  contains
    procedure :: jm_updateMeasurement_1 => TechnologyRTSInterfaceImageItem_jm_updateMeasurement_1
    procedure :: jm_getRtsInterface_0 => TechnologyRTSInterfaceImageItem_jm_getRtsInterface_0
    procedure :: jm_update_0 => TechnologyRTSInterfaceImageItem_jm_update_0
    procedure :: jm_paintXY_3 => TechnologyRTSInterfaceImageItem_jm_paintXY_3
  end type

  ! TechnologyRTSInterfaceImageItem used as a UpdateMyFontInterface
  type, extends(UpdateMyFontInterface) :: TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterface
    class(TechnologyRTSInterfaceImageItem), pointer :: jtarget => null()
  contains
    procedure :: jm_updateMeasurement_1 => TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterf_4fb0a3fb
  end type


contains

  function TechnologyRTSInterfaceImageItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TechnologyRTSInterfaceImageItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TechnologyRTSInterfaceImageItem)
      jresult => object
    class is (TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterface)
      jresult => object%jtarget
    end select
  end function

  function TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterface_jnew(object) result(jresult)
    class(TechnologyRTSInterfaceImageItem), target :: object
    class(TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TechnologyRTSInterfaceImageItem'
    jresult%jtarget => object
  end function

  recursive subroutine TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterf_4fb0a3fb(this, j_graphics)
    class(TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_updateMeasurement_1(j_graphics)
  end subroutine

  recursive function TechnologyRTSInterfaceImageItem_jnew_6(j_label, j_img, j_layout, j_altText, j_basicColor, j_rtsInterface) result(this)
    character(len=*), intent(in) :: j_label
    class(Image), target, optional :: j_img
    integer(4), value :: j_layout
    character(len=*), intent(in) :: j_altText
    class(BasicColor), target, optional :: j_basicColor
    class(RTSInterface), target, optional :: j_rtsInterface
    class(TechnologyRTSInterfaceImageItem), pointer :: this
    class(CharArrayFactory), pointer :: jtemp1
    class(CharArrayFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TechnologyRTSInterfaceImageItem'
    this%f_LEVEL = ''
    this%f_COST = ''
    this%f_DOLLAR = ''
    
    this%f_primitiveLongUtil => PrimitiveLongUtil_jm_createPowerOfTen_1(10000)
    this%f_LEVEL = 'Level'
    this%f_COST = 'Cost'
    this%f_DOLLAR = '$'
    this%f_myFontProcessor => UpdateMyFontProcessor_jnew_1(TechnologyRTSInterfaceImageItem_jas_UpdateMyFontInterface_jnew(this))
    jtemp1 => CharArrayFactory_jm_getInstance_0()
    this%f_costString = jtemp1%jm_getZeroCharArray_0()
    
    jtemp2 => CharArrayFactory_jm_getInstance_0()
    this%f_levelString = jtemp2%jm_getZeroCharArray_0()
    
    
    
    
    
    
        continue ! super()
        this%f_rtsInterface => j_rtsInterface
        call this%jm_update_0()
  end function

  recursive subroutine TechnologyRTSInterfaceImageItem_jm_updateMeasurement_1(this, j_graphics)
    class(TechnologyRTSInterfaceImageItem), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    integer(4) :: j_fontHeight
    integer(4) :: j_imageHeight
    class(Image), pointer :: j_image
        j_font => j_graphics%jm_getFont_0()
        j_fontHeight = j_font%jm_getHeight_0()
        j_imageHeight = 0
        j_image => this%jm_getImage_0()
        if ((.not. JR_same(j_image, NullImage_jstatic_NULL_IMAGE()))) then
            j_imageHeight = j_image%jm_getHeight_0()
        end if
        this%f_adjustedCostLabelY = (((-this%f_yOffset) + j_imageHeight) - ((3 * j_fontHeight)))
        this%f_adjustedCostY = (((-this%f_yOffset) + j_imageHeight) - ((2 * j_fontHeight)))
        this%f_adjustedCostX = (2 + ((len(this%f_DOLLAR) * ((j_fontHeight - 1)))))
        this%f_adjustedLevelY = (((-this%f_yOffset) + j_imageHeight) - j_fontHeight)
        this%f_adjustedLevelX = (2 + ((len(this%f_LEVEL) * ((j_fontHeight - 1)))))
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive function TechnologyRTSInterfaceImageItem_jm_getRtsInterface_0(this) result(jresult)
    class(TechnologyRTSInterfaceImageItem), target :: this
    class(RTSInterface), pointer :: jresult
        jresult => this%f_rtsInterface
        return
  end function

  recursive subroutine TechnologyRTSInterfaceImageItem_jm_update_0(this)
    class(TechnologyRTSInterfaceImageItem), target :: this
    class(RTSInterface), pointer :: jtemp3
    class(RTSInterface), pointer :: jtemp4
        jtemp3 => this%jm_getRtsInterface_0()
        this%f_costString = this%f_primitiveLongUtil%jm_getCharArray_1(jtemp3%jm_getUpgradeCost_0())
        jtemp4 => this%jm_getRtsInterface_0()
        this%f_levelString = this%f_primitiveLongUtil%jm_getCharArray_1(jtemp4%jm_getLevel_0())
  end subroutine

  recursive subroutine TechnologyRTSInterfaceImageItem_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(TechnologyRTSInterfaceImageItem), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4) :: j_xa
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_myFontProcessor%jm_process_1(j_graphics)
        call this%ABCustomImageItem%jm_paintXY_3(j_graphics, j_x, j_y)
        j_xa = (j_x + 2)
        call j_graphics%jm_drawString_4(this%f_COST, j_xa, (j_y + this%f_adjustedCostLabelY), 0)
        call j_graphics%jm_drawString_4(this%f_DOLLAR, j_xa, (j_y + this%f_adjustedCostY), 0)
        call j_graphics%jm_drawChars_6(this%f_costString, 0, this%f_costLength, (j_x + this%f_adjustedCostX), (j_y + this%f_adjustedCostY), 0)
        call j_graphics%jm_drawString_4(this%f_LEVEL, j_xa, (j_y + this%f_adjustedLevelY), 0)
        call j_graphics%jm_drawChars_6(this%f_levelString, 0, this%f_levelLength, (j_x + this%f_adjustedLevelX), (j_y + this%f_adjustedLevelY), 0)
  end subroutine
end module TechnologyRTSInterfaceImageItem_m

