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
module SelectionTool_m
  use JR_m
  use HashMap_m
  use GPoint_m
  use PointFactory_m
  use BasicColorFactory_m
  use CanvasDom_m
  use CanvasJPanel_m
  use IntegerDimension_m
  use LogUtil_m
  use RectangleCollisionPointUtil_m
  use CommonStrings_m
  use Node_m
  use KeyEvent_m
  use MouseEvent_m
  use Double_m
  use GraphicItemInterface_m
  use Color_m
  use Points_m
  use LinesGraphicItem_m
  use Graphics_m
  use MouseStrings_m
  implicit none

  type, extends(GraphicItemInterface) :: SelectionTool
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CanvasJPanel), pointer :: f_canvasJPanel => null()
    logical :: f_active = .false.
    logical :: f_controlIdDown = .false.
    class(Color), pointer :: f_rectColor => null()
    class(GPoint), pointer :: f_startPoint => null()
    class(GPoint), pointer :: f_endPoint => null()
  contains
    procedure :: jm_setColor_1 => SelectionTool_jm_setColor_1
    procedure :: jm_getTreeNode_0 => SelectionTool_jm_getTreeNode_0
    procedure :: jm_getPointsInterface_0 => SelectionTool_jm_getPointsInterface_0
    procedure :: jm_setPointsInterface_1 => SelectionTool_jm_setPointsInterface_1
    procedure :: jm_isValid_0 => SelectionTool_jm_isValid_0
    procedure :: jm_isActive_0 => SelectionTool_jm_isActive_0
    procedure :: jm_deactivate_0 => SelectionTool_jm_deactivate_0
    procedure :: jm_activate_0 => SelectionTool_jm_activate_0
    procedure :: jm_setFulcrumPoint_1 => SelectionTool_jm_setFulcrumPoint_1
    procedure :: jm_translate_2 => SelectionTool_jm_translate_2
    procedure :: jm_setRotate_1 => SelectionTool_jm_setRotate_1
    procedure :: jm_addRotate_1 => SelectionTool_jm_addRotate_1
    procedure :: jm_setAngle_1 => SelectionTool_jm_setAngle_1
    procedure :: jm_addAngle_1 => SelectionTool_jm_addAngle_1
    procedure :: jm_getAngle_0 => SelectionTool_jm_getAngle_0
    procedure :: jm_makeSelection_0 => SelectionTool_jm_makeSelection_0
    procedure :: jm_getXRect_0 => SelectionTool_jm_getXRect_0
    procedure :: jm_getYRect_0 => SelectionTool_jm_getYRect_0
    procedure :: jm_paint_5 => SelectionTool_jm_paint_5
    procedure :: jm_toDom_1 => SelectionTool_jm_toDom_1
    procedure :: jm_removePoint_0 => SelectionTool_jm_removePoint_0
    procedure :: jm_addPoint_1 => SelectionTool_jm_addPoint_1
    procedure :: jm_getName_0 => SelectionTool_jm_getName_0
    procedure :: jm_mouseClicked_3 => SelectionTool_jm_mouseClicked_3
    procedure :: jm_mouseMoved_3 => SelectionTool_jm_mouseMoved_3
    procedure :: jm_mouseEntered_1 => SelectionTool_jm_mouseEntered_1
    procedure :: jm_mouseExited_1 => SelectionTool_jm_mouseExited_1
    procedure :: jm_mousePressed_3 => SelectionTool_jm_mousePressed_3
    procedure :: jm_mouseReleased_3 => SelectionTool_jm_mouseReleased_3
    procedure :: jm_mouseDragged_3 => SelectionTool_jm_mouseDragged_3
    procedure :: jm_keyPressed_1 => SelectionTool_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => SelectionTool_jm_keyReleased_1
    procedure :: jm_keyTyped_1 => SelectionTool_jm_keyTyped_1
    procedure :: jm_duplicate_0 => SelectionTool_jm_duplicate_0
  end type

  character(len=:), allocatable, save :: SelectionTool_jcell_NAME
  logical, save :: SelectionTool_jset_NAME = .false.

contains

  function SelectionTool_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectionTool), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectionTool)
      jresult => object
    end select
  end function

  function SelectionTool_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SelectionTool_jset_NAME) then
      SelectionTool_jset_NAME = .true.
      SelectionTool_jcell_NAME = 'Selection Tool'
    end if
    jresult = SelectionTool_jcell_NAME
  end function

  subroutine SelectionTool_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SelectionTool_jset_NAME = .true.
    SelectionTool_jcell_NAME = jvalue
  end subroutine

  recursive function SelectionTool_jnew_1(j_canvasJPanel) result(this)
    class(CanvasJPanel), target, optional :: j_canvasJPanel
    class(SelectionTool), pointer :: this
    class(BasicColorFactory), pointer :: jtemp3
    class(PointFactory), pointer :: jtemp4
    allocate(this)
    this%jclass = 'SelectionTool'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    this%f_active = .true.
    
    jtemp3 => BasicColorFactory_jm_getInstance_0()
    this%f_rectColor => Color_jnew_1(jtemp3%f_RED%jm_intValue_0())
    jtemp4 => PointFactory_jm_getInstance_0()
    this%f_startPoint => jtemp4%f_ZERO_ZERO
    this%f_endPoint => this%f_startPoint
        this%f_canvasJPanel => j_canvasJPanel
  end function

  recursive subroutine SelectionTool_jm_setColor_1(this, j_color)
    class(SelectionTool), target :: this
    class(Color), target, optional :: j_color
    continue
  end subroutine

  recursive function SelectionTool_jm_getTreeNode_0(this) result(jresult)
    class(SelectionTool), target :: this
    class(MutableTreeNode), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectionTool_jm_getPointsInterface_0(this) result(jresult)
    class(SelectionTool), target :: this
    class(Points), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine SelectionTool_jm_setPointsInterface_1(this, j_points)
    class(SelectionTool), target :: this
    class(Points), target, optional :: j_points
    continue
  end subroutine

  recursive function SelectionTool_jm_isValid_0(this) result(jresult)
    class(SelectionTool), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function SelectionTool_jm_isActive_0(this) result(jresult)
    class(SelectionTool), target :: this
    logical :: jresult
        jresult = this%f_active
        return
  end function

  recursive subroutine SelectionTool_jm_deactivate_0(this)
    class(SelectionTool), target :: this
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_activate_0(this)
    class(SelectionTool), target :: this
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_setFulcrumPoint_1(this, j_point)
    class(SelectionTool), target :: this
    class(GPoint), target, optional :: j_point
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_translate_2(this, j_x, j_y)
    class(SelectionTool), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_setRotate_1(this, j_theta)
    class(SelectionTool), target :: this
    real(8), value :: j_theta
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_addRotate_1(this, j_theta)
    class(SelectionTool), target :: this
    real(8), value :: j_theta
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_setAngle_1(this, j_angle)
    class(SelectionTool), target :: this
    real(8), value :: j_angle
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_addAngle_1(this, j_angle)
    class(SelectionTool), target :: this
    real(8), value :: j_angle
    continue
  end subroutine

  recursive function SelectionTool_jm_getAngle_0(this) result(jresult)
    class(SelectionTool), target :: this
    real(8) :: jresult
        jresult = 0.0d0
        return
  end function

  recursive subroutine SelectionTool_jm_makeSelection_0(this)
    class(SelectionTool), target :: this
    integer(4) :: j_xRect
    integer(4) :: j_xRect2
    integer(4) :: j_yRect
    integer(4) :: j_yRect2
    class(HashMap), pointer :: j_hashMap
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(Points), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_xRect = this%jm_getXRect_0()
        j_xRect2 = (abs((this%f_endPoint%jm_getX_0() - this%f_startPoint%jm_getX_0())) + j_xRect)
        j_yRect = this%jm_getYRect_0()
        j_yRect2 = (abs((this%f_endPoint%jm_getY_0() - this%f_startPoint%jm_getY_0())) + j_yRect)
        j_hashMap => this%f_canvasJPanel%jm_getGraphicItemHashMap_0()
        jtemp1 => j_hashMap%jm_keySet_0()
        j_graphicItemArray = jtemp1%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => GraphicItemInterface_jcast(j_hashMap%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            if (JR_strEquals(j_item%jm_getName_0(), LinesGraphicItem_jm_getStaticName_0())) then
                jtemp2 => j_item%jm_getPointsInterface_0()
                if (RectangleCollisionPointUtil_jm_allPointsInsideCell_7(j_xRect, j_yRect, j_xRect2, j_yRect2, jtemp2%jm_getPoints_0(), this%f_canvasJPanel%jm_getXPixelsPerWorkAreaPixel_0(), this%f_canvasJPanel%jm_getYPixelsPerWorkAreaPixel_0())) then
                    call j_item%jm_setColor_1(Color_jstatic_YELLOW())
                    call j_item%jm_activate_0()
                else if ((.not. this%f_controlIdDown)) then
                    call j_item%jm_setColor_1(Color_jstatic_WHITE())
                    call j_item%jm_deactivate_0()
                end if
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function SelectionTool_jm_getXRect_0(this) result(jresult)
    class(SelectionTool), target :: this
    integer(4) :: jresult
    integer(4) :: j_xDiff
    integer(4) :: j_xRect
        j_xDiff = (this%f_endPoint%jm_getX_0() - this%f_startPoint%jm_getX_0())
        j_xRect = this%f_startPoint%jm_getX_0()
        if ((j_xDiff < 0)) then
            j_xRect = this%f_endPoint%jm_getX_0()
        end if
        jresult = j_xRect
        return
  end function

  recursive function SelectionTool_jm_getYRect_0(this) result(jresult)
    class(SelectionTool), target :: this
    integer(4) :: jresult
    integer(4) :: j_yDiff
    integer(4) :: j_yRect
        j_yDiff = (this%f_endPoint%jm_getY_0() - this%f_startPoint%jm_getY_0())
        j_yRect = this%f_startPoint%jm_getY_0()
        if ((j_yDiff < 0)) then
            j_yRect = this%f_endPoint%jm_getY_0()
        end if
        jresult = j_yRect
        return
  end function

  recursive subroutine SelectionTool_jm_paint_5(this, j_g, j_canvasAngle, j_dimension, j_x, j_y)
    class(SelectionTool), target :: this
    class(Graphics), target, optional :: j_g
    real(8), value :: j_canvasAngle
    class(IntegerDimension), target, optional :: j_dimension
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4) :: j_xRect
    integer(4) :: j_width
    integer(4) :: j_yRect
    integer(4) :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_g%jm_setColor_1(this%f_rectColor)
        j_xRect = this%jm_getXRect_0()
        j_width = abs((this%f_endPoint%jm_getX_0() - this%f_startPoint%jm_getX_0()))
        j_yRect = this%jm_getYRect_0()
        j_height = abs((this%f_endPoint%jm_getY_0() - this%f_startPoint%jm_getY_0()))
        call j_g%jm_drawRect_4(j_xRect, j_yRect, j_width, j_height)
  end subroutine

  recursive function SelectionTool_jm_toDom_1(this, j_canvasDom) result(jresult)
    class(SelectionTool), target :: this
    class(CanvasDom), target, optional :: j_canvasDom
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function SelectionTool_jm_removePoint_0(this) result(jresult)
    class(SelectionTool), target :: this
    class(GPoint), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine SelectionTool_jm_addPoint_1(this, j_point)
    class(SelectionTool), target :: this
    class(GPoint), target, optional :: j_point
    continue
  end subroutine

  recursive function SelectionTool_jm_getName_0(this) result(jresult)
    class(SelectionTool), target :: this
    character(len=:), allocatable :: jresult
        jresult = SelectionTool_jstatic_NAME()
        return
  end function

  recursive function SelectionTool_jm_getStaticName_0() result(jresult)
    character(len=:), allocatable :: jresult
        jresult = SelectionTool_jstatic_NAME()
        return
  end function

  recursive subroutine SelectionTool_jm_mouseClicked_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_mouseMoved_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_mouseEntered_1(this, j_mouseEvent)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_mouseExited_1(this, j_mouseEvent)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    continue
  end subroutine

  recursive subroutine SelectionTool_jm_mousePressed_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    class(MouseStrings), pointer :: jtemp5
    class(PointFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => MouseStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, jtemp5%f_MOUSE_PRESSED)
        jtemp6 => PointFactory_jm_getInstance_0()
        this%f_startPoint => jtemp6%jm_createXY_2(j_mouseEvent%jm_getX_0(), j_mouseEvent%jm_getY_0())
        this%f_endPoint => this%f_startPoint
  end subroutine

  recursive subroutine SelectionTool_jm_mouseReleased_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    class(MouseStrings), pointer :: jtemp7
    class(PointFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => MouseStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, jtemp7%f_MOUSE_RELEASED)
        jtemp8 => PointFactory_jm_getInstance_0()
        this%f_endPoint => jtemp8%jm_createXY_2(j_mouseEvent%jm_getX_0(), j_mouseEvent%jm_getY_0())
        this%f_active = .false.
        call this%jm_makeSelection_0()
  end subroutine

  recursive subroutine SelectionTool_jm_mouseDragged_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(SelectionTool), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    class(PointFactory), pointer :: jtemp9
        jtemp9 => PointFactory_jm_getInstance_0()
        this%f_endPoint => jtemp9%jm_createXY_2(j_mouseEvent%jm_getX_0(), j_mouseEvent%jm_getY_0())
  end subroutine

  recursive subroutine SelectionTool_jm_keyPressed_1(this, j_keyEvent)
    class(SelectionTool), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
        if ((j_keyEvent%jm_getKeyCode_0() == j_keyEvent%f_VK_CONTROL)) then
            this%f_controlIdDown = .true.
        end if
  end subroutine

  recursive subroutine SelectionTool_jm_keyReleased_1(this, j_keyEvent)
    class(SelectionTool), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
        if ((j_keyEvent%jm_getKeyCode_0() == j_keyEvent%f_VK_CONTROL)) then
            this%f_controlIdDown = .false.
        end if
  end subroutine

  recursive subroutine SelectionTool_jm_keyTyped_1(this, j_keyEvent)
    class(SelectionTool), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive function SelectionTool_jm_duplicate_0(this) result(jresult)
    class(SelectionTool), target :: this
    class(GraphicItemInterface), pointer :: jresult
        jresult => null()
        return
  end function
end module SelectionTool_m

