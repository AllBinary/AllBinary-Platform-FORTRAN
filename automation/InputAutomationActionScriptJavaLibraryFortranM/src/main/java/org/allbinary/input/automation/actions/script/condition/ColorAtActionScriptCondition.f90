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
module ColorAtActionScriptCondition_m
  use JR_m
  use Color_m
  use Point_m
  use BufferedImage_m
  use HashMap_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use ColorCacheFactory_m
  use ColorCacheable_m
  use CapturedBufferedImagesCacheSingleton_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use AutomaticCacheInterface_m
  use ColorRange_m
  use ColorRangeInterface_m
  use BufferedImageFrameCacheable_m
  use CommonSeps_m
  use Document_m
  use Node_m
  use NodeList_m
  use Integer_m
  use Long_m
  use BasicProfileActionScriptCondition_m
  use ColorAtActionScriptConditionInterface_m
  use ColorAtActionScriptConditionJPanel_m
  use ColorAtActionScriptConditionData_m
  implicit none

  type, extends(BasicProfileActionScriptCondition) :: ColorAtActionScriptCondition
    class(ColorAtActionScriptConditionJPanel), pointer :: f_colorAtActionScriptConditionJPanel => null()
    class(Point), pointer :: f_point => null()
    class(ColorRangeInterface), pointer :: f_colorRangeInterface => null()
  contains
    procedure :: jm_init_0 => ColorAtActionScriptCondition_jm_init_0
    procedure :: jm_getPoint_0 => ColorAtActionScriptCondition_jm_getPoint_0
    procedure :: jm_setPoint_1 => ColorAtActionScriptCondition_jm_setPoint_1
    procedure :: jm_showDialog_0 => ColorAtActionScriptCondition_jm_showDialog_0
    procedure :: jm_toHashMap_0 => ColorAtActionScriptCondition_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => ColorAtActionScriptCondition_jm_toXmlNode_1
    procedure :: jm_shouldProcess_1 => ColorAtActionScriptCondition_jm_shouldProcess_1
    procedure :: jm_log_0 => ColorAtActionScriptCondition_jm_log_0
    procedure :: jm_getColorRangeInterface_0 => ColorAtActionScriptCondition_jm_getColorRangeInterface_0
    procedure :: jm_setColorRangeInterface_1 => ColorAtActionScriptCondition_jm_setColorRangeInterface_1
  end type

  ! ColorAtActionScriptCondition used as a ColorAtActionScriptConditionInterface
  type, extends(ColorAtActionScriptConditionInterface) :: ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37
    class(ColorAtActionScriptCondition), pointer :: jtarget => null()
  contains
    procedure :: jm_getPoint_0 => ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_efa88e7f
    procedure :: jm_setPoint_1 => ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_6319dbf4
    procedure :: jm_log_0 => ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_8ee74001
    procedure :: jm_getColorRangeInterface_0 => ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_4054df6e
    procedure :: jm_setColorRangeInterface_1 => ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_106791e3
  end type

  character(len=:), allocatable, save :: ColorAtActionScriptCondition_jcell_NAME
  logical, save :: ColorAtActionScriptCondition_jset_NAME = .false.

contains

  function ColorAtActionScriptCondition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorAtActionScriptCondition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorAtActionScriptCondition)
      jresult => object
    class is (ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37)
      jresult => object%jtarget
    end select
  end function

  function ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_0cf43cfe(object) result(jresult)
    class(ColorAtActionScriptCondition), target :: object
    class(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ColorAtActionScriptCondition'
    jresult%jtarget => object
  end function

  recursive function ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_efa88e7f(this) result(jresult)
    class(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37), target :: this
    class(Point), pointer :: jresult
    jresult => this%jtarget%jm_getPoint_0()
  end function

  recursive subroutine ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_6319dbf4(this, j_point)
    class(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37), target :: this
    class(Point), target, optional :: j_point
    call this%jtarget%jm_setPoint_1(j_point)
  end subroutine

  recursive subroutine ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_8ee74001(this)
    class(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37), target :: this
    call this%jtarget%jm_log_0()
  end subroutine

  recursive function ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_4054df6e(this) result(jresult)
    class(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37), target :: this
    class(ColorRangeInterface), pointer :: jresult
    jresult => this%jtarget%jm_getColorRangeInterface_0()
  end function

  recursive subroutine ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_106791e3(this, j_colorRangeInterface)
    class(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_94e23f37), target :: this
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
    call this%jtarget%jm_setColorRangeInterface_1(j_colorRangeInterface)
  end subroutine

  function ColorAtActionScriptCondition_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ColorAtActionScriptCondition_jset_NAME) then
      ColorAtActionScriptCondition_jset_NAME = .true.
      ColorAtActionScriptCondition_jcell_NAME = 'If Color At'
    end if
    jresult = ColorAtActionScriptCondition_jcell_NAME
  end function

  subroutine ColorAtActionScriptCondition_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ColorAtActionScriptCondition_jset_NAME = .true.
    ColorAtActionScriptCondition_jcell_NAME = jvalue
  end subroutine

  recursive function ColorAtActionScriptCondition_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(ColorAtActionScriptCondition), pointer :: this
    class(Node), pointer :: j_actionNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_childNode
    character(len=:), allocatable :: j_string
    character(len=:), allocatable :: j_locationY
    character(len=:), allocatable :: j_locationX
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(ColorRangeInterface), pointer :: jtemp9
    class(ColorRangeInterface), pointer :: jtemp10
    class(ColorRangeInterface), pointer :: jtemp11
    class(ColorRangeInterface), pointer :: jtemp12
    class(ColorRangeInterface), pointer :: jtemp13
    class(ColorRangeInterface), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ColorAtActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    this%f_colorRangeInterface => ColorRangeInterface_jcast(ColorRange_jnew_0())
        continue ! super()
        this%f_point => Point_jnew_2(0, 0)
        j_actionNode => DomSearchHelper_jm_getNode_2(ColorAtActionScriptConditionData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNode)) then
            j_nodeList => j_actionNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_childNode => j_nodeList%jm_item_1(j_index)
                jtemp1 => j_childNode%jm_getNodeName_0()
                if ((jtemp1%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_LOCATION_X()) == 0)) then
                    j_locationX = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    this%f_point%f_x = Integer_jm_parseInt_1(j_locationX)
                else
                    jtemp2 => j_childNode%jm_getNodeName_0()
                if ((jtemp2%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_LOCATION_Y()) == 0)) then
                    j_locationY = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    this%f_point%f_y = Integer_jm_parseInt_1(j_locationY)
                else
                    jtemp3 => j_childNode%jm_getNodeName_0()
                if ((jtemp3%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_MIN_RED()) == 0)) then
                    j_string = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp14 => this%jm_getColorRangeInterface_0()
                    call jtemp14%jm_setMinRed_1(Integer_jm_parseInt_1(j_string))
                else
                    jtemp4 => j_childNode%jm_getNodeName_0()
                if ((jtemp4%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_MAX_RED()) == 0)) then
                    j_string = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp13 => this%jm_getColorRangeInterface_0()
                    call jtemp13%jm_setMaxRed_1(Integer_jm_parseInt_1(j_string))
                else
                    jtemp5 => j_childNode%jm_getNodeName_0()
                if ((jtemp5%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_MIN_GREEN()) == 0)) then
                    j_string = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp12 => this%jm_getColorRangeInterface_0()
                    call jtemp12%jm_setMinGreen_1(Integer_jm_parseInt_1(j_string))
                else
                    jtemp6 => j_childNode%jm_getNodeName_0()
                if ((jtemp6%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_MAX_GREEN()) == 0)) then
                    j_string = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp11 => this%jm_getColorRangeInterface_0()
                    call jtemp11%jm_setMaxGreen_1(Integer_jm_parseInt_1(j_string))
                else
                    jtemp7 => j_childNode%jm_getNodeName_0()
                if ((jtemp7%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_MIN_BLUE()) == 0)) then
                    j_string = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp10 => this%jm_getColorRangeInterface_0()
                    call jtemp10%jm_setMinBlue_1(Integer_jm_parseInt_1(j_string))
                else
                    jtemp8 => j_childNode%jm_getNodeName_0()
                if ((jtemp8%jm_compareTo_1(ColorAtActionScriptConditionData_jstatic_MAX_BLUE()) == 0)) then
                    j_string = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp9 => this%jm_getColorRangeInterface_0()
                    call jtemp9%jm_setMaxBlue_1(Integer_jm_parseInt_1(j_string))
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                j_index = j_index + 1
            end do
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%jm_init_0()
  end function

  recursive function ColorAtActionScriptCondition_jnew_0() result(this)
    class(ColorAtActionScriptCondition), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ColorAtActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    this%f_colorRangeInterface => ColorRangeInterface_jcast(ColorRange_jnew_0())
        continue ! super()
        this%f_point => Point_jnew_2(0, 0)
        call this%jm_init_0()
  end function

  recursive subroutine ColorAtActionScriptCondition_jm_init_0(this)
    class(ColorAtActionScriptCondition), target :: this
        this%f_colorAtActionScriptConditionJPanel => ColorAtActionScriptConditionJPanel_jnew_1(ColorAtActionScriptCondition_jas_ColorAtActionScriptCo_0cf43cfe(this))
  end subroutine

  recursive function ColorAtActionScriptCondition_jm_getPoint_0(this) result(jresult)
    class(ColorAtActionScriptCondition), target :: this
    class(Point), pointer :: jresult
        jresult => this%f_point
        return
  end function

  recursive subroutine ColorAtActionScriptCondition_jm_setPoint_1(this, j_point)
    class(ColorAtActionScriptCondition), target :: this
    class(Point), target, optional :: j_point
        this%f_point => j_point
  end subroutine

  recursive subroutine ColorAtActionScriptCondition_jm_showDialog_0(this)
    class(ColorAtActionScriptCondition), target :: this
    class(JDialog), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp15 => this%f_colorAtActionScriptConditionJPanel%jm_getColorAtActionJDialog_0()
        call jtemp15%jm_setVisible_1(.true.)
  end subroutine

  recursive function ColorAtActionScriptCondition_jm_toHashMap_0(this) result(jresult)
    class(ColorAtActionScriptCondition), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp16
    class(Point), pointer :: jtemp17
    class(Point), pointer :: jtemp18
    class(ColorRangeInterface), pointer :: jtemp19
    class(ColorRangeInterface), pointer :: jtemp20
    class(ColorRangeInterface), pointer :: jtemp21
    class(ColorRangeInterface), pointer :: jtemp22
    class(ColorRangeInterface), pointer :: jtemp23
    class(ColorRangeInterface), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp16%jm_createHashMap_0()
        jtemp17 => this%jm_getPoint_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_LOCATION_X(), JR_intString(jtemp17%f_x))
        jtemp18 => this%jm_getPoint_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_LOCATION_Y(), JR_intString(jtemp18%f_y))
        jtemp19 => this%jm_getColorRangeInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_MIN_RED(), JR_intString(jtemp19%jm_getMinRed_0()))
        jtemp20 => this%jm_getColorRangeInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_MAX_RED(), JR_intString(jtemp20%jm_getMaxRed_0()))
        jtemp21 => this%jm_getColorRangeInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_MIN_GREEN(), JR_intString(jtemp21%jm_getMinGreen_0()))
        jtemp22 => this%jm_getColorRangeInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_MAX_GREEN(), JR_intString(jtemp22%jm_getMaxGreen_0()))
        jtemp23 => this%jm_getColorRangeInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_MIN_BLUE(), JR_intString(jtemp23%jm_getMinBlue_0()))
        jtemp24 => this%jm_getColorRangeInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(ColorAtActionScriptConditionData_jstatic_MAX_BLUE(), JR_intString(jtemp24%jm_getMaxBlue_0()))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function ColorAtActionScriptCondition_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ColorAtActionScriptCondition), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%BasicProfileActionScriptCondition%jm_toXmlNode_1(j_document)
        call j_node%jm_appendChild_1(ModDomHelper_jm_createNodeWithValueNodes_3(j_document, ColorAtActionScriptConditionData_jstatic_NAME(), this%jm_toHashMap_0()))
        jresult => j_node
        return
  end function

  recursive function ColorAtActionScriptCondition_jm_shouldProcess_1(this, j_frame) result(jresult)
    class(ColorAtActionScriptCondition), target :: this
    integer(8), value :: j_frame
    logical :: jresult
    class(BufferedImageFrameCacheable), pointer :: j_capturedBufferedImageCacheable
    class(BufferedImage), pointer :: j_bufferedImage
    class(AutomaticCacheInterface), pointer :: j_automaticCacheInterface
    integer(4) :: j_colorInteger
    class(ColorCacheable), pointer :: j_colorCacheable
    class(Color), pointer :: j_color
    class(Point), pointer :: jtemp25
    class(Point), pointer :: jtemp26
        associate (jstatic_N75177 => AutomaticCacheInterface_jcast(CapturedBufferedImagesCacheSingleton_jm_getInstance_0()))
        j_capturedBufferedImageCacheable => BufferedImageFrameCacheable_jcast(jstatic_N75177%jm_get_1(JR_boxInt(JR_longString(j_frame))))
        end associate
        j_bufferedImage => j_capturedBufferedImageCacheable%jm_getBufferedImage_0()
        j_automaticCacheInterface => ColorCacheFactory_jm_getInstance_0()
        jtemp25 => this%jm_getPoint_0()
        jtemp26 => this%jm_getPoint_0()
        j_colorInteger = j_bufferedImage%jm_getRGB_2(jtemp25%f_x, jtemp26%f_y)
        j_colorCacheable => ColorCacheable_jcast(j_automaticCacheInterface%jm_get_1(JR_boxInt(j_colorInteger)))
        j_color => j_colorCacheable%jm_getColor_0()
        if (this%f_colorRangeInterface%jm_isInRange_1(j_color)) then
            jresult = this%BasicProfileActionScriptCondition%jm_shouldProcess_1(j_frame)
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine ColorAtActionScriptCondition_jm_log_0(this)
    class(ColorAtActionScriptCondition), target :: this
    character(len=:), allocatable :: j_message
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(StringMaker), pointer :: jtemp31
    class(Point), pointer :: jtemp32
    class(CommonSeps), pointer :: jtemp33
    class(ColorRangeInterface), pointer :: jtemp34
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp32 => this%jm_getPoint_0()
        jtemp31 => StringMaker_jnew_0()
        jtemp33 => CommonSeps_jm_getInstance_0()
        jtemp30 => jtemp31%jm_append_1('getPoint(): ')
        jtemp34 => this%jm_getColorRangeInterface_0()
        jtemp29 => jtemp30%jm_append_1(jtemp32%jm_toString_0())
        jtemp28 => jtemp29%jm_append_1(jtemp33%f_NEW_LINE)
        jtemp27 => jtemp28%jm_append_1(jtemp34%jm_toString_0())
        j_message = jtemp27%jm_toString_0()
        call this%f_logUtil%jm_putF_3(j_message, this, 'log')
  end subroutine

  recursive function ColorAtActionScriptCondition_jm_getColorRangeInterface_0(this) result(jresult)
    class(ColorAtActionScriptCondition), target :: this
    class(ColorRangeInterface), pointer :: jresult
        jresult => this%f_colorRangeInterface
        return
  end function

  recursive subroutine ColorAtActionScriptCondition_jm_setColorRangeInterface_1(this, j_colorRangeInterface)
    class(ColorAtActionScriptCondition), target :: this
    class(ColorRangeInterface), target, optional :: j_colorRangeInterface
        this%f_colorRangeInterface => j_colorRangeInterface
  end subroutine
end module ColorAtActionScriptCondition_m

function ColorAtActionScriptCondition_jnew_0_jext() result(this)
  use ColorAtActionScriptCondition_m, only: JObject, ColorAtActionScriptCondition_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ColorAtActionScriptCondition_jnew_0()
end function

