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
! package org.allbinary.game.layer.item
module RTSLayerCostAnimation_m
  use JR_m
  use Font_m
  use Graphics_m
  use Image_m
  use CostLayerInterfaceFactoryInterface_m
  use TechEventListenerInterface_m
  use CommonStrings_m
  use ForcedLogUtil_m
  use LogUtil_m
  use Animation_m
  use MyFontProcessor_m
  use UpdateMyFontInterface_m
  use UpdateMyFontProcessor_m
  use NullUtil_m
  use AllBinaryEventObject_m
  use PrimitiveLongUtil_m
  use EventStrings_m
  implicit none

  type, extends(Animation) :: RTSLayerCostAnimation
    class(LogUtil), pointer :: f_logUtil => null()
    class(PrimitiveLongUtil), pointer :: f_primitiveLongUtil => null()
    character(len=:), allocatable :: f_DOLLAR
    class(Image), pointer :: f_image => null()
    class(CostLayerInterfaceFactoryInterface), pointer :: f_layerInterfaceFactoryInterface => null()
    class(MyFontProcessor), pointer :: f_myFontProcessor => null()
    integer(4), allocatable :: f_costString(:)
    integer(4) :: f_len = 0
    integer(4) :: f_adjustedCostX = 0
    integer(4) :: f_fontHeight = 0
  contains
    procedure :: jm_updateMeasurement_1 => RTSLayerCostAnimation_jm_updateMeasurement_1
    procedure :: jm_onEvent_1 => RTSLayerCostAnimation_jm_onEvent_1
    procedure :: jm_onTechEvent_1 => RTSLayerCostAnimation_jm_onTechEvent_1
    procedure :: jm_update_0 => RTSLayerCostAnimation_jm_update_0
    procedure :: jm_paintXY_3 => RTSLayerCostAnimation_jm_paintXY_3
  end type

  ! RTSLayerCostAnimation used as a TechEventListenerInterface
  type, extends(TechEventListenerInterface) :: RTSLayerCostAnimation_jas_TechEventListenerInterface
    class(RTSLayerCostAnimation), pointer :: jtarget => null()
  contains
    procedure :: jm_onTechEvent_1 => RTSLayerCostAnimation_jas_TechEventListenerInterface_j_1a04686e
  end type

  ! RTSLayerCostAnimation used as a UpdateMyFontInterface
  type, extends(UpdateMyFontInterface) :: RTSLayerCostAnimation_jas_UpdateMyFontInterface
    class(RTSLayerCostAnimation), pointer :: jtarget => null()
  contains
    procedure :: jm_updateMeasurement_1 => RTSLayerCostAnimation_jas_UpdateMyFontInterface_jm_upd_42ba395e
  end type


contains

  function RTSLayerCostAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerCostAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerCostAnimation)
      jresult => object
    class is (RTSLayerCostAnimation_jas_TechEventListenerInterface)
      jresult => object%jtarget
    class is (RTSLayerCostAnimation_jas_UpdateMyFontInterface)
      jresult => object%jtarget
    end select
  end function

  function RTSLayerCostAnimation_jas_TechEventListenerInterface_jnew(object) result(jresult)
    class(RTSLayerCostAnimation), target :: object
    class(RTSLayerCostAnimation_jas_TechEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayerCostAnimation'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayerCostAnimation_jas_TechEventListenerInterface_j_1a04686e(this, j_event)
    class(RTSLayerCostAnimation_jas_TechEventListenerInterface), target :: this
    class(AllBinaryEventObject), target, optional :: j_event
    call this%jtarget%jm_onTechEvent_1(j_event)
  end subroutine

  function RTSLayerCostAnimation_jas_UpdateMyFontInterface_jnew(object) result(jresult)
    class(RTSLayerCostAnimation), target :: object
    class(RTSLayerCostAnimation_jas_UpdateMyFontInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RTSLayerCostAnimation'
    jresult%jtarget => object
  end function

  recursive subroutine RTSLayerCostAnimation_jas_UpdateMyFontInterface_jm_upd_42ba395e(this, j_graphics)
    class(RTSLayerCostAnimation_jas_UpdateMyFontInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_updateMeasurement_1(j_graphics)
  end subroutine

  recursive function RTSLayerCostAnimation_jnew_2(j_image, j_layerInterfaceFactoryInterface) result(this)
    class(Image), target, optional :: j_image
    class(CostLayerInterfaceFactoryInterface), target, optional :: j_layerInterfaceFactoryInterface
    class(RTSLayerCostAnimation), pointer :: this
    class(NullUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RTSLayerCostAnimation'
    this%f_DOLLAR = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_primitiveLongUtil => PrimitiveLongUtil_jm_createPowerOfTen_1(10000)
    this%f_DOLLAR = '$'
    
    
    this%f_myFontProcessor => UpdateMyFontProcessor_jnew_1(RTSLayerCostAnimation_jas_UpdateMyFontInterface_jnew(this))
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_costString = jtemp1%f_NULL_CHAR_ARRAY
    
    
    this%f_fontHeight = 0
        this%f_image => j_image
        this%f_layerInterfaceFactoryInterface => j_layerInterfaceFactoryInterface
        call this%jm_update_0()
  end function

  recursive subroutine RTSLayerCostAnimation_jm_updateMeasurement_1(this, j_graphics)
    class(RTSLayerCostAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
        j_font => j_graphics%jm_getFont_0()
        this%f_fontHeight = j_font%jm_getHeight_0()
        this%f_adjustedCostX = j_font%jm_stringWidth_1(this%f_DOLLAR)
        this%f_myFontProcessor => MyFontProcessor_jm_getInstance_0()
  end subroutine

  recursive subroutine RTSLayerCostAnimation_jm_onEvent_1(this, j_event)
    class(RTSLayerCostAnimation), target :: this
    class(AllBinaryEventObject), target, optional :: j_event
    class(EventStrings), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp2%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine RTSLayerCostAnimation_jm_onTechEvent_1(this, j_event)
    class(RTSLayerCostAnimation), target :: this
    class(AllBinaryEventObject), target, optional :: j_event
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_update_0()
  end subroutine

  recursive subroutine RTSLayerCostAnimation_jm_update_0(this)
    class(RTSLayerCostAnimation), target :: this
        this%f_len = 0
        this%f_costString = this%f_primitiveLongUtil%jm_getCharArray_1(this%f_layerInterfaceFactoryInterface%jm_getCost_0())
        this%f_len = this%f_primitiveLongUtil%jm_getCurrentTotalDigits_0()
  end subroutine

  recursive subroutine RTSLayerCostAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(RTSLayerCostAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4) :: j_adjustedCostY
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
        call this%Animation%jm_paintXY_3(j_graphics, j_x, j_y)
        j_adjustedCostY = (this%f_image%jm_getHeight_0() - this%f_fontHeight)
        j_xa = (j_x + 2)
        call j_graphics%jm_drawString_4(this%f_DOLLAR, j_xa, (j_y + j_adjustedCostY), 0)
        call j_graphics%jm_drawChars_6(this%f_costString, 0, this%f_len, (j_x + this%f_adjustedCostX), (j_y + j_adjustedCostY), 0)
  end subroutine
end module RTSLayerCostAnimation_m

