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
! package org.allbinary.graphics.j2me.workarea.tools
module LinesGraphicItem_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomHelper_m
  use GameInputStrings_m
  use GPoint_m
  use PointFactory_m
  use BasicColorFactory_m
  use StatusFactory_m
  use CanvasDom_m
  use IntegerDimension_m
  use BasicGraphicsPipeline_m
  use LogUtil_m
  use PositionStrings_m
  use CommonStrings_m
  use BasicArrayList_m
  use Node_m
  use NodeList_m
  use KeyEvent_m
  use MouseEvent_m
  use Integer_m
  use Double_m
  use GraphicItemInterface_m
  use Color_m
  use Points_m
  use PointsDomUtil_m
  use Graphics2D_m
  use BasicStroke_m
  use PointsUtil_m
  use Graphics_m
  implicit none

  type, extends(GraphicItemInterface) :: LinesGraphicItem
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GameInputStrings), pointer :: f_gameInputStrings => null()
    class(DefaultMutableTreeNode), pointer :: f_treeNode => null()
    class(BasicArrayList), pointer :: f_pointTreeNodeVector => null()
    class(GPoint), pointer :: f_currentMousePoint => null()
    class(GPoint), pointer :: f_fulcrumPoint => null()
    logical :: f_active = .false.
    real(8) :: f_theta = 0.0d0
    class(Color), pointer :: f_color => null()
    class(Points), pointer :: f_points => null()
  contains
    procedure :: jm_init_0 => LinesGraphicItem_jm_init_0
    procedure :: jm_translate_2 => LinesGraphicItem_jm_translate_2
    procedure :: jm_setRotate_1 => LinesGraphicItem_jm_setRotate_1
    procedure :: jm_addRotate_1 => LinesGraphicItem_jm_addRotate_1
    procedure :: jm_setAngle_1 => LinesGraphicItem_jm_setAngle_1
    procedure :: jm_addAngle_1 => LinesGraphicItem_jm_addAngle_1
    procedure :: jm_getTreeNode_0 => LinesGraphicItem_jm_getTreeNode_0
    procedure :: jm_getName_0 => LinesGraphicItem_jm_getName_0
    procedure :: jm_addPoint_1 => LinesGraphicItem_jm_addPoint_1
    procedure :: jm_addPoint_1b => LinesGraphicItem_jm_addPoint_1b
    procedure :: jm_removePoint_0 => LinesGraphicItem_jm_removePoint_0
    procedure :: jm_isActive_0 => LinesGraphicItem_jm_isActive_0
    procedure :: jm_deactivate_0 => LinesGraphicItem_jm_deactivate_0
    procedure :: jm_activate_0 => LinesGraphicItem_jm_activate_0
    procedure :: jm_duplicatePoints_1 => LinesGraphicItem_jm_duplicatePoints_1
    procedure :: jm_duplicate_0 => LinesGraphicItem_jm_duplicate_0
    procedure :: jm_getAngle_0 => LinesGraphicItem_jm_getAngle_0
    procedure :: jm_setFulcrumPoint_1 => LinesGraphicItem_jm_setFulcrumPoint_1
    procedure :: jm_paint_5 => LinesGraphicItem_jm_paint_5
    procedure :: jm_toDom_1 => LinesGraphicItem_jm_toDom_1
    procedure :: jm_isValid_0 => LinesGraphicItem_jm_isValid_0
    procedure :: jm_getPointsInterface_0 => LinesGraphicItem_jm_getPointsInterface_0
    procedure :: jm_setPointsInterface_1 => LinesGraphicItem_jm_setPointsInterface_1
    procedure :: jm_getColor_0 => LinesGraphicItem_jm_getColor_0
    procedure :: jm_setColor_1 => LinesGraphicItem_jm_setColor_1
    procedure :: jm_mouseClicked_3 => LinesGraphicItem_jm_mouseClicked_3
    procedure :: jm_mouseEntered_1 => LinesGraphicItem_jm_mouseEntered_1
    procedure :: jm_mouseExited_1 => LinesGraphicItem_jm_mouseExited_1
    procedure :: jm_mousePressed_3 => LinesGraphicItem_jm_mousePressed_3
    procedure :: jm_mouseReleased_3 => LinesGraphicItem_jm_mouseReleased_3
    procedure :: jm_mouseDragged_3 => LinesGraphicItem_jm_mouseDragged_3
    procedure :: jm_mouseMoved_3 => LinesGraphicItem_jm_mouseMoved_3
    procedure :: jm_keyPressed_1 => LinesGraphicItem_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => LinesGraphicItem_jm_keyReleased_1
    procedure :: jm_keyTyped_1 => LinesGraphicItem_jm_keyTyped_1
  end type

  character(len=:), allocatable, save :: LinesGraphicItem_jcell_RECT
  logical, save :: LinesGraphicItem_jset_RECT = .false.
  character(len=:), allocatable, save :: LinesGraphicItem_jcell_ARC
  logical, save :: LinesGraphicItem_jset_ARC = .false.
  character(len=:), allocatable, save :: LinesGraphicItem_jcell_STRING
  logical, save :: LinesGraphicItem_jset_STRING = .false.
  character(len=:), allocatable, save :: LinesGraphicItem_jcell_CHAR
  logical, save :: LinesGraphicItem_jset_CHAR = .false.
  character(len=:), allocatable, save :: LinesGraphicItem_jcell_IMAGE
  logical, save :: LinesGraphicItem_jset_IMAGE = .false.
  integer(4), save :: LinesGraphicItem_jcell_item
  logical, save :: LinesGraphicItem_jset_item = .false.
  character(len=:), allocatable, save :: LinesGraphicItem_jcell_NAME
  logical, save :: LinesGraphicItem_jset_NAME = .false.

contains

  function LinesGraphicItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LinesGraphicItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LinesGraphicItem)
      jresult => object
    end select
  end function

  function LinesGraphicItem_jstatic_RECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinesGraphicItem_jset_RECT) then
      LinesGraphicItem_jset_RECT = .true.
      LinesGraphicItem_jcell_RECT = 'rect'
    end if
    jresult = LinesGraphicItem_jcell_RECT
  end function

  subroutine LinesGraphicItem_jsetstatic_RECT(jvalue)
    character(len=*), intent(in) :: jvalue
    LinesGraphicItem_jset_RECT = .true.
    LinesGraphicItem_jcell_RECT = jvalue
  end subroutine

  function LinesGraphicItem_jstatic_ARC() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinesGraphicItem_jset_ARC) then
      LinesGraphicItem_jset_ARC = .true.
      LinesGraphicItem_jcell_ARC = 'arc'
    end if
    jresult = LinesGraphicItem_jcell_ARC
  end function

  subroutine LinesGraphicItem_jsetstatic_ARC(jvalue)
    character(len=*), intent(in) :: jvalue
    LinesGraphicItem_jset_ARC = .true.
    LinesGraphicItem_jcell_ARC = jvalue
  end subroutine

  function LinesGraphicItem_jstatic_STRING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinesGraphicItem_jset_STRING) then
      LinesGraphicItem_jset_STRING = .true.
      LinesGraphicItem_jcell_STRING = 'string'
    end if
    jresult = LinesGraphicItem_jcell_STRING
  end function

  subroutine LinesGraphicItem_jsetstatic_STRING(jvalue)
    character(len=*), intent(in) :: jvalue
    LinesGraphicItem_jset_STRING = .true.
    LinesGraphicItem_jcell_STRING = jvalue
  end subroutine

  function LinesGraphicItem_jstatic_CHAR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinesGraphicItem_jset_CHAR) then
      LinesGraphicItem_jset_CHAR = .true.
      LinesGraphicItem_jcell_CHAR = 'char'
    end if
    jresult = LinesGraphicItem_jcell_CHAR
  end function

  subroutine LinesGraphicItem_jsetstatic_CHAR(jvalue)
    character(len=*), intent(in) :: jvalue
    LinesGraphicItem_jset_CHAR = .true.
    LinesGraphicItem_jcell_CHAR = jvalue
  end subroutine

  function LinesGraphicItem_jstatic_IMAGE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinesGraphicItem_jset_IMAGE) then
      LinesGraphicItem_jset_IMAGE = .true.
      LinesGraphicItem_jcell_IMAGE = 'image'
    end if
    jresult = LinesGraphicItem_jcell_IMAGE
  end function

  subroutine LinesGraphicItem_jsetstatic_IMAGE(jvalue)
    character(len=*), intent(in) :: jvalue
    LinesGraphicItem_jset_IMAGE = .true.
    LinesGraphicItem_jcell_IMAGE = jvalue
  end subroutine

  function LinesGraphicItem_jstatic_item() result(jresult)
    integer(4) :: jresult
    if (.not. LinesGraphicItem_jset_item) then
      LinesGraphicItem_jset_item = .true.
      LinesGraphicItem_jcell_item = 0
    end if
    jresult = LinesGraphicItem_jcell_item
  end function

  subroutine LinesGraphicItem_jsetstatic_item(jvalue)
    integer(4), value :: jvalue
    LinesGraphicItem_jset_item = .true.
    LinesGraphicItem_jcell_item = jvalue
  end subroutine

  function LinesGraphicItem_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinesGraphicItem_jset_NAME) then
      LinesGraphicItem_jset_NAME = .true.
      LinesGraphicItem_jcell_NAME = 'Line Tool'
    end if
    jresult = LinesGraphicItem_jcell_NAME
  end function

  subroutine LinesGraphicItem_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    LinesGraphicItem_jset_NAME = .true.
    LinesGraphicItem_jcell_NAME = jvalue
  end subroutine

  recursive function LinesGraphicItem_jnew_0() result(this)
    class(LinesGraphicItem), pointer :: this
    class(BasicColorFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LinesGraphicItem'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_gameInputStrings => GameInputStrings_jm_getInstance_0()
    
    
    
    
    this%f_active = .false.
    this%f_theta = 0.0d0
    jtemp1 => BasicColorFactory_jm_getInstance_0()
    this%f_color => Color_jnew_1(jtemp1%f_WHITE%jm_intValue_0())
    
        this%f_points => Points_jnew_0()
        continue ! try
            call this%jm_init_0()
            this%f_active = .true.
  end function

  recursive function LinesGraphicItem_jnew_1(j_linesNode) result(this)
    class(Node), target, optional :: j_linesNode
    class(LinesGraphicItem), pointer :: this
    class(BasicArrayList), pointer :: j_lineNodes
    integer(4) :: j_numberOfLines
    class(Node), pointer :: j_lineNode
    class(BasicArrayList), pointer :: j_pointNodes
    class(Node), pointer :: j_pointOneNode
    class(Node), pointer :: j_pointTwoNode
    integer(4) :: j_index
    class(DomHelper), pointer :: jtemp2
    class(DomHelper), pointer :: jtemp3
    class(DomHelper), pointer :: jtemp4
    class(PointsDomUtil), pointer :: jtemp5
    class(DomHelper), pointer :: jtemp6
    class(PointsDomUtil), pointer :: jtemp7
    class(BasicColorFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LinesGraphicItem'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_gameInputStrings => GameInputStrings_jm_getInstance_0()
    
    
    
    
    this%f_active = .false.
    this%f_theta = 0.0d0
    jtemp1 => BasicColorFactory_jm_getInstance_0()
    this%f_color => Color_jnew_1(jtemp1%f_WHITE%jm_intValue_0())
    
        this%f_points => Points_jnew_0()
        call this%jm_init_0()
        this%f_active = .false.
        jtemp2 => DomHelper_jm_getInstance_0()
        j_lineNodes => jtemp2%jm_getWithoutTextNodes_1(j_linesNode%jm_getChildNodes_0())
        j_numberOfLines = j_lineNodes%jm_size_0()
        j_index = 0
        do while ((j_index < j_numberOfLines))
            j_lineNode => Node_jcast(j_lineNodes%jm_get_1(j_index))
            jtemp3 => DomHelper_jm_getInstance_0()
            j_pointNodes => jtemp3%jm_getWithoutTextNodes_1(j_lineNode%jm_getChildNodes_0())
            jtemp5 => PointsDomUtil_jm_getInstance_0()
            jtemp4 => DomHelper_jm_getInstance_0()
            j_pointOneNode => jtemp4%jm_searchNodeList_2(jtemp5%f_POINTONE, j_pointNodes)
            call this%jm_addPoint_1(j_pointOneNode%jm_getChildNodes_0())
            if ((j_index == (j_numberOfLines - 1))) then
                jtemp7 => PointsDomUtil_jm_getInstance_0()
                jtemp6 => DomHelper_jm_getInstance_0()
                j_pointTwoNode => jtemp6%jm_searchNodeList_2(jtemp7%f_POINTTWO, j_pointNodes)
                call this%jm_addPoint_1(j_pointTwoNode%jm_getChildNodes_0())
            end if
            j_index = j_index + 1
        end do
        if ((j_numberOfLines == 0)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive subroutine LinesGraphicItem_jm_init_0(this)
    class(LinesGraphicItem), target :: this
    class(PointsDomUtil), pointer :: jtemp8
    class(PointFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => PointsDomUtil_jm_getInstance_0()
        this%f_treeNode => DefaultMutableTreeNode_jnew_1((jtemp8%f_LINES // JR_intString(LinesGraphicItem_jstatic_item())))
        call LinesGraphicItem_jsetstatic_item(LinesGraphicItem_jstatic_item() + 1)
        call this%f_points%jm_init_0()
        this%f_pointTreeNodeVector => BasicArrayListD_jnew_0()
        jtemp9 => PointFactory_jm_getInstance_0()
        this%f_fulcrumPoint => jtemp9%jm_createXY_2(0, 0)
  end subroutine

  recursive subroutine LinesGraphicItem_jm_translate_2(this, j_x, j_y)
    class(LinesGraphicItem), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(BasicGraphicsPipeline), pointer :: j_basicGraphicsPipeline
    class(StatusFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StatusFactory_jm_getInstance_0()
        call jtemp10%jm_setStatus_1(('Translating: ' // this%f_points%jm_getPoints_0()))
        j_basicGraphicsPipeline => BasicGraphicsPipeline_jnew_1(this%f_points%jm_getPoints_0())
        call j_basicGraphicsPipeline%jm_translate_2(j_x, j_y)
        this%f_points => Points_jnew_0()
        call this%f_points%jm_addPoints_1(j_basicGraphicsPipeline%jm_getMatrix_0())
  end subroutine

  recursive subroutine LinesGraphicItem_jm_setRotate_1(this, j_theta)
    class(LinesGraphicItem), target :: this
    real(8), value :: j_theta
        do while ((j_theta > (2.0d0 * Math_jstatic_PI())))
            j_theta = (j_theta - (2.0d0 * Math_jstatic_PI()))
        end do
        do while ((j_theta < 0.0d0))
            j_theta = (j_theta + (2.0d0 * Math_jstatic_PI()))
        end do
        this%f_theta = j_theta
  end subroutine

  recursive subroutine LinesGraphicItem_jm_addRotate_1(this, j_theta)
    class(LinesGraphicItem), target :: this
    real(8), value :: j_theta
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setRotate_1((this%f_theta + j_theta))
  end subroutine

  recursive subroutine LinesGraphicItem_jm_setAngle_1(this, j_angle)
    class(LinesGraphicItem), target :: this
    real(8), value :: j_angle
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setRotate_1(toRadians(j_angle))
  end subroutine

  recursive subroutine LinesGraphicItem_jm_addAngle_1(this, j_angle)
    class(LinesGraphicItem), target :: this
    real(8), value :: j_angle
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setRotate_1((this%f_theta + toRadians(j_angle)))
  end subroutine

  recursive function LinesGraphicItem_jm_getTreeNode_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    class(MutableTreeNode), pointer :: jresult
        jresult => MutableTreeNode_jcast(this%f_treeNode)
        return
  end function

  recursive function LinesGraphicItem_jm_getName_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    character(len=:), allocatable :: jresult
        jresult = LinesGraphicItem_jstatic_NAME()
        return
  end function

  recursive function LinesGraphicItem_jm_getStaticName_0() result(jresult)
    character(len=:), allocatable :: jresult
        jresult = LinesGraphicItem_jstatic_NAME()
        return
  end function

  recursive subroutine LinesGraphicItem_jm_addPoint_1(this, j_pointNodes)
    class(LinesGraphicItem), target :: this
    class(NodeList), target, optional :: j_pointNodes
    class(BasicArrayList), pointer :: j_list
    class(Node), pointer :: j_xNode
    class(Node), pointer :: j_xTextNode
    integer(4) :: j_xInteger
    class(Node), pointer :: j_yNode
    class(Node), pointer :: j_yTextNode
    integer(4) :: j_yInteger
    class(GPoint), pointer :: j_point
    class(DomHelper), pointer :: jtemp11
    class(DomHelper), pointer :: jtemp12
    class(PositionStrings), pointer :: jtemp13
    class(DomHelper), pointer :: jtemp14
    class(PositionStrings), pointer :: jtemp15
    class(PointFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => DomHelper_jm_getInstance_0()
        j_list => jtemp11%jm_getWithoutTextNodes_1(j_pointNodes)
        jtemp13 => PositionStrings_jm_getInstance_0()
        jtemp12 => DomHelper_jm_getInstance_0()
        j_xNode => jtemp12%jm_searchNodeList_2(jtemp13%f_X, j_list)
        j_xTextNode => j_xNode%jm_getFirstChild_0()
        j_xInteger = j_xTextNode%jm_getNodeValue_0()
        jtemp15 => PositionStrings_jm_getInstance_0()
        jtemp14 => DomHelper_jm_getInstance_0()
        j_yNode => jtemp14%jm_searchNodeList_2(jtemp15%f_Y, j_list)
        j_yTextNode => j_yNode%jm_getFirstChild_0()
        j_yInteger = j_yTextNode%jm_getNodeValue_0()
        jtemp16 => PointFactory_jm_getInstance_0()
        j_point => jtemp16%jm_createXY_2(int(j_xInteger, 4), int(j_yInteger, 4))
        call this%jm_addPoint_1b(j_point)
  end subroutine

  recursive subroutine LinesGraphicItem_jm_addPoint_1b(this, j_point)
    class(LinesGraphicItem), target :: this
    class(GPoint), target, optional :: j_point
    class(BasicArrayList), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => this%f_points%jm_getPoints_0()
        jdiscardBoolean = jtemp17%jm_add_1(j_point)
        call this%f_logUtil%jm_putF_3(j_point%jm_toString_0(), this, 'addPoint')
        jdiscardBoolean = this%f_pointTreeNodeVector%jm_add_1(DefaultMutableTreeNode_jnew_1(j_point%jm_toString_0()))
        jdiscardBoolean = this%f_treeNode%jm_add_1(DefaultMutableTreeNode_jcast(this%f_pointTreeNodeVector%jm_get_1((this%f_pointTreeNodeVector%jm_size_0() - 1))))
  end subroutine

  recursive function LinesGraphicItem_jm_removePoint_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    class(GPoint), pointer :: jresult
    class(GPoint), pointer :: j_point
    integer(4) :: j_lastPoint
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_point => null()
        if ((this%f_points%jm_getSize_0() > 0)) then
            j_lastPoint = (this%f_points%jm_getSize_0() - 1)
            jtemp18 => this%f_points%jm_getPoints_0()
            j_point => GPoint_jcast(jtemp18%jm_removeAt_1(j_lastPoint))
            j_index = (this%f_pointTreeNodeVector%jm_size_0() - 1)
            if ((j_index > 0)) then
                jdiscardRef => this%f_treeNode%jm_remove_1(DefaultMutableTreeNode_jcast(this%f_pointTreeNodeVector%jm_get_1(j_index)))
                jdiscardBoolean = this%f_pointTreeNodeVector%jm_remove_1(j_index)
            end if
        end if
        jresult => j_point
        return
  end function

  recursive function LinesGraphicItem_jm_isActive_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    logical :: jresult
        jresult = this%f_active
        return
  end function

  recursive subroutine LinesGraphicItem_jm_deactivate_0(this)
    class(LinesGraphicItem), target :: this
        this%f_active = .false.
  end subroutine

  recursive subroutine LinesGraphicItem_jm_activate_0(this)
    class(LinesGraphicItem), target :: this
        this%f_active = .true.
  end subroutine

  recursive subroutine LinesGraphicItem_jm_duplicatePoints_1(this, j_list)
    class(LinesGraphicItem), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(GPoint), pointer :: j_point
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp19
    class(PointFactory), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_point => GPoint_jcast(j_list%jm_get_1(j_index))
            if (associated(j_point)) then
                jtemp20 => PointFactory_jm_getInstance_0()
                jtemp19 => this%f_points%jm_getPoints_0()
                jdiscardBoolean = jtemp19%jm_add_1(jtemp20%jm_createXY_2(j_point%jm_getX_0(), j_point%jm_getY_0()))
                jdiscardBoolean = this%f_pointTreeNodeVector%jm_add_1(DefaultMutableTreeNode_jnew_1(j_point%jm_toString_0()))
                jdiscardBoolean = this%f_treeNode%jm_add_1(DefaultMutableTreeNode_jcast(this%f_pointTreeNodeVector%jm_get_1((this%f_pointTreeNodeVector%jm_size_0() - 1))))
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function LinesGraphicItem_jm_duplicate_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    class(GraphicItemInterface), pointer :: jresult
    class(LinesGraphicItem), pointer :: j_linesGraphicItem
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_linesGraphicItem => LinesGraphicItem_jnew_0()
        call j_linesGraphicItem%jm_duplicatePoints_1(this%f_points%jm_getPoints_0())
        call j_linesGraphicItem%jm_deactivate_0()
        jresult => j_linesGraphicItem
        return
  end function

  recursive function LinesGraphicItem_jm_getAngle_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    real(8) :: jresult
        jresult = toDegrees(this%f_theta)
        return
  end function

  recursive subroutine LinesGraphicItem_jm_setFulcrumPoint_1(this, j_point)
    class(LinesGraphicItem), target :: this
    class(GPoint), target, optional :: j_point
        this%f_fulcrumPoint => j_point
  end subroutine

  recursive subroutine LinesGraphicItem_jm_paint_5(this, j_g, j_canvasAngle, j_dimension, j_x, j_y)
    class(LinesGraphicItem), target :: this
    class(Graphics), target, optional :: j_g
    real(8), value :: j_canvasAngle
    class(IntegerDimension), target, optional :: j_dimension
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Graphics2D), pointer :: j_graphics
    class(BasicArrayList), pointer :: j_tempPointVector
    integer(4) :: j_size
    class(GPoint), pointer :: j_firstPoint
    class(GPoint), pointer :: j_secondPoint
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp21
    class(PointsUtil), pointer :: jtemp22
    class(PointFactory), pointer :: jtemp23
    class(BasicArrayList), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_graphics => Graphics2D_jcast(j_g)
            call j_graphics%jm_setColor_1(this%jm_getColor_0())
            call j_graphics%jm_setStroke_1(BasicStroke_jnew_1(j_x))
            if ((this%jm_isActive_0() .and. associated(this%f_currentMousePoint))) then
                jtemp21 => this%f_points%jm_getPoints_0()
                jdiscardBoolean = jtemp21%jm_add_1(this%f_currentMousePoint)
            end if
            jtemp23 => PointFactory_jm_getInstance_0()
            jtemp22 => PointsUtil_jm_getInstance_0()
            j_tempPointVector => jtemp22%jm_doTransforms_3(this%f_points%jm_getPoints_0(), j_canvasAngle, jtemp23%jm_createXY_2(j_dimension%jm_getWidth_0(), j_dimension%jm_getHeight_0()))
            if ((this%jm_isActive_0() .and. associated(this%f_currentMousePoint))) then
                jtemp24 => this%f_points%jm_getPoints_0()
                this%f_currentMousePoint => GPoint_jcast(jtemp24%jm_removeAt_1((this%f_points%jm_getSize_0() - 1)))
            end if
            j_size = j_tempPointVector%jm_size_0()
            j_firstPoint => null()
            if ((j_size > 0)) then
                j_firstPoint => GPoint_jcast(j_tempPointVector%jm_get_1(0))
            end if
            j_index = 1
            do while ((j_index < j_size))
                j_secondPoint => GPoint_jcast(j_tempPointVector%jm_get_1(j_index))
                call j_graphics%jm_drawLine_4((((j_firstPoint%jm_getX_0() * j_x)) - ((j_x / 4))), (((j_firstPoint%jm_getY_0() * j_y)) - ((j_y / 4))), (((j_secondPoint%jm_getX_0() * j_x)) - ((j_x / 4))), (((j_secondPoint%jm_getY_0() * j_y)) - ((j_y / 4))))
                j_firstPoint => j_secondPoint
                j_index = j_index + 1
            end do
  end subroutine

  recursive function LinesGraphicItem_jm_toDom_1(this, j_canvasDom) result(jresult)
    class(LinesGraphicItem), target :: this
    class(CanvasDom), target, optional :: j_canvasDom
    class(Node), pointer :: jresult
    class(PointsDomUtil), pointer :: jtemp25
        jtemp25 => PointsDomUtil_jm_getInstance_0()
        jresult => jtemp25%jm_toDom_2(j_canvasDom, this%f_points%jm_getPoints_0())
        return
  end function

  recursive function LinesGraphicItem_jm_isValid_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    logical :: jresult
        jresult = this%f_points%jm_isValid_0()
        return
  end function

  recursive function LinesGraphicItem_jm_getPointsInterface_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    class(Points), pointer :: jresult
        jresult => this%f_points
        return
  end function

  recursive subroutine LinesGraphicItem_jm_setPointsInterface_1(this, j_points)
    class(LinesGraphicItem), target :: this
    class(Points), target, optional :: j_points
        this%f_points => j_points
  end subroutine

  recursive function LinesGraphicItem_jm_getColor_0(this) result(jresult)
    class(LinesGraphicItem), target :: this
    class(Color), pointer :: jresult
        jresult => this%f_color
        return
  end function

  recursive subroutine LinesGraphicItem_jm_setColor_1(this, j_color)
    class(LinesGraphicItem), target :: this
    class(Color), target, optional :: j_color
        this%f_color => j_color
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mouseClicked_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    class(GPoint), pointer :: j_mousePoint
    class(GPoint), pointer :: j_point
    class(PointFactory), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(StatusFactory), pointer :: jtemp29
    class(PointFactory), pointer :: jtemp30
    class(StatusFactory), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp27 => j_mouseEvent%jm_getPoint_0()
            jtemp28 => j_mouseEvent%jm_getPoint_0()
            jtemp26 => PointFactory_jm_getInstance_0()
            j_mousePoint => jtemp26%jm_createXY_2(jtemp27%f_x, jtemp28%f_y)
            if (((iand(j_mouseEvent%jm_getModifiers_0(), j_mouseEvent%f_BUTTON1_MASK)) == j_mouseEvent%f_BUTTON1_MASK)) then
                jtemp30 => PointFactory_jm_getInstance_0()
                j_point => jtemp30%jm_createXY_2((j_mousePoint%jm_getX_0() / j_xPixelsPerCell), (j_mousePoint%jm_getY_0() / j_yPixelsPerCell))
                jtemp31 => StatusFactory_jm_getInstance_0()
                call jtemp31%jm_setStatus_1(('Line Point Added: ' // j_point%jm_toString_0()))
                call this%jm_addPoint_1b(j_point)
            else if (((iand(j_mouseEvent%jm_getModifiers_0(), j_mouseEvent%f_BUTTON3_MASK)) == j_mouseEvent%f_BUTTON3_MASK)) then
                jtemp29 => StatusFactory_jm_getInstance_0()
                call jtemp29%jm_setStatus_1('Line Point Removed')
                jdiscardRef => this%jm_removePoint_0()
            end if
            this%f_currentMousePoint => j_mousePoint
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mouseEntered_1(this, j_mouseEvent)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    continue
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mouseExited_1(this, j_mouseEvent)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    continue
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mousePressed_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    continue
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mouseReleased_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    continue
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mouseDragged_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    continue
  end subroutine

  recursive subroutine LinesGraphicItem_jm_mouseMoved_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(LinesGraphicItem), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    class(GPoint), pointer :: j_mousePoint
    class(GPoint), pointer :: j_point
    class(PointFactory), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(PointFactory), pointer :: jtemp35
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp33 => j_mouseEvent%jm_getPoint_0()
            jtemp34 => j_mouseEvent%jm_getPoint_0()
            jtemp32 => PointFactory_jm_getInstance_0()
            j_mousePoint => jtemp32%jm_createXY_2(jtemp33%f_x, jtemp34%f_y)
            jtemp35 => PointFactory_jm_getInstance_0()
            j_point => jtemp35%jm_createXY_2((j_mousePoint%jm_getX_0() / j_xPixelsPerCell), (j_mousePoint%jm_getY_0() / j_yPixelsPerCell))
            this%f_currentMousePoint => j_point
  end subroutine

  recursive subroutine LinesGraphicItem_jm_keyPressed_1(this, j_keyEvent)
    class(LinesGraphicItem), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    integer(4) :: j_keyCode
    class(StatusFactory), pointer :: jtemp36
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_keyCode = j_keyEvent%jm_getKeyCode_0()
            if ((j_keyCode == j_keyEvent%f_VK_ESCAPE)) then
                jtemp36 => StatusFactory_jm_getInstance_0()
                call jtemp36%jm_setStatus_1('Deactivated')
                call this%jm_deactivate_0()
            else if ((j_keyCode == j_keyEvent%f_VK_UP)) then
                call this%jm_translate_2(0, (-1))
            else if ((j_keyCode == j_keyEvent%f_VK_DOWN)) then
                call this%jm_translate_2(0, 1)
            else if ((j_keyCode == j_keyEvent%f_VK_LEFT)) then
                call this%jm_translate_2((-1), 0)
            else if ((j_keyCode == j_keyEvent%f_VK_RIGHT)) then
                call this%jm_translate_2(1, 0)
            end if
  end subroutine

  recursive subroutine LinesGraphicItem_jm_keyReleased_1(this, j_keyEvent)
    class(LinesGraphicItem), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine LinesGraphicItem_jm_keyTyped_1(this, j_keyEvent)
    class(LinesGraphicItem), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine
end module LinesGraphicItem_m

