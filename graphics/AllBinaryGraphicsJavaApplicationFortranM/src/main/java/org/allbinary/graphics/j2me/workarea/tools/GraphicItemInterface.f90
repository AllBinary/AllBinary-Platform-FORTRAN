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
module GraphicItemInterface_m
  use JR_m
  use GPoint_m
  use CanvasDom_m
  use IntegerDimension_m
  use Node_m
  use KeyEvent_m
  use MouseEvent_m
  use Double_m
  use Color_m
  use Points_m
  use Graphics_m
  implicit none

  type, extends(JObject) :: GraphicItemInterface
  contains
    procedure :: jm_getName_0 => GraphicItemInterface_jm_getName_0
    procedure :: jm_setColor_1 => GraphicItemInterface_jm_setColor_1
    procedure :: jm_getTreeNode_0 => GraphicItemInterface_jm_getTreeNode_0
    procedure :: jm_getPointsInterface_0 => GraphicItemInterface_jm_getPointsInterface_0
    procedure :: jm_setPointsInterface_1 => GraphicItemInterface_jm_setPointsInterface_1
    procedure :: jm_isValid_0 => GraphicItemInterface_jm_isValid_0
    procedure :: jm_isActive_0 => GraphicItemInterface_jm_isActive_0
    procedure :: jm_deactivate_0 => GraphicItemInterface_jm_deactivate_0
    procedure :: jm_activate_0 => GraphicItemInterface_jm_activate_0
    procedure :: jm_setFulcrumPoint_1 => GraphicItemInterface_jm_setFulcrumPoint_1
    procedure :: jm_translate_2 => GraphicItemInterface_jm_translate_2
    procedure :: jm_setRotate_1 => GraphicItemInterface_jm_setRotate_1
    procedure :: jm_addRotate_1 => GraphicItemInterface_jm_addRotate_1
    procedure :: jm_setAngle_1 => GraphicItemInterface_jm_setAngle_1
    procedure :: jm_addAngle_1 => GraphicItemInterface_jm_addAngle_1
    procedure :: jm_getAngle_0 => GraphicItemInterface_jm_getAngle_0
    procedure :: jm_paint_5 => GraphicItemInterface_jm_paint_5
    procedure :: jm_toDom_1 => GraphicItemInterface_jm_toDom_1
    procedure :: jm_removePoint_0 => GraphicItemInterface_jm_removePoint_0
    procedure :: jm_addPoint_1 => GraphicItemInterface_jm_addPoint_1
    procedure :: jm_mouseClicked_3 => GraphicItemInterface_jm_mouseClicked_3
    procedure :: jm_mouseEntered_1 => GraphicItemInterface_jm_mouseEntered_1
    procedure :: jm_mouseExited_1 => GraphicItemInterface_jm_mouseExited_1
    procedure :: jm_mousePressed_3 => GraphicItemInterface_jm_mousePressed_3
    procedure :: jm_mouseReleased_3 => GraphicItemInterface_jm_mouseReleased_3
    procedure :: jm_mouseDragged_3 => GraphicItemInterface_jm_mouseDragged_3
    procedure :: jm_mouseMoved_3 => GraphicItemInterface_jm_mouseMoved_3
    procedure :: jm_keyPressed_1 => GraphicItemInterface_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => GraphicItemInterface_jm_keyReleased_1
    procedure :: jm_keyTyped_1 => GraphicItemInterface_jm_keyTyped_1
    procedure :: jm_duplicate_0 => GraphicItemInterface_jm_duplicate_0
  end type


contains

  function GraphicItemInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GraphicItemInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GraphicItemInterface)
      jresult => object
    end select
  end function

  function GraphicItemInterface_jnew_0() result(this)
    class(GraphicItemInterface), pointer :: this
    allocate(this)
    this%jclass = 'GraphicItemInterface'
  end function

  recursive function GraphicItemInterface_jm_getName_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.getName'
  end function

  recursive subroutine GraphicItemInterface_jm_setColor_1(this, j_color)
    class(GraphicItemInterface), target :: this
    class(Color), target, optional :: j_color
    error stop 'AbstractMethodError: GraphicItemInterface.setColor'
  end subroutine

  recursive function GraphicItemInterface_jm_getTreeNode_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    class(MutableTreeNode), pointer :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.getTreeNode'
  end function

  recursive function GraphicItemInterface_jm_getPointsInterface_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    class(Points), pointer :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.getPointsInterface'
  end function

  recursive subroutine GraphicItemInterface_jm_setPointsInterface_1(this, j_points)
    class(GraphicItemInterface), target :: this
    class(Points), target, optional :: j_points
    error stop 'AbstractMethodError: GraphicItemInterface.setPointsInterface'
  end subroutine

  recursive function GraphicItemInterface_jm_isValid_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.isValid'
  end function

  recursive function GraphicItemInterface_jm_isActive_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.isActive'
  end function

  recursive subroutine GraphicItemInterface_jm_deactivate_0(this)
    class(GraphicItemInterface), target :: this
    error stop 'AbstractMethodError: GraphicItemInterface.deactivate'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_activate_0(this)
    class(GraphicItemInterface), target :: this
    error stop 'AbstractMethodError: GraphicItemInterface.activate'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_setFulcrumPoint_1(this, j_point)
    class(GraphicItemInterface), target :: this
    class(GPoint), target, optional :: j_point
    error stop 'AbstractMethodError: GraphicItemInterface.setFulcrumPoint'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_translate_2(this, j_x, j_y)
    class(GraphicItemInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    error stop 'AbstractMethodError: GraphicItemInterface.translate'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_setRotate_1(this, j_theta)
    class(GraphicItemInterface), target :: this
    real(8), value :: j_theta
    error stop 'AbstractMethodError: GraphicItemInterface.setRotate'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_addRotate_1(this, j_theta)
    class(GraphicItemInterface), target :: this
    real(8), value :: j_theta
    error stop 'AbstractMethodError: GraphicItemInterface.addRotate'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_setAngle_1(this, j_angle)
    class(GraphicItemInterface), target :: this
    real(8), value :: j_angle
    error stop 'AbstractMethodError: GraphicItemInterface.setAngle'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_addAngle_1(this, j_angle)
    class(GraphicItemInterface), target :: this
    real(8), value :: j_angle
    error stop 'AbstractMethodError: GraphicItemInterface.addAngle'
  end subroutine

  recursive function GraphicItemInterface_jm_getAngle_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    real(8) :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.getAngle'
  end function

  recursive subroutine GraphicItemInterface_jm_paint_5(this, j_g, j_canvasAngle, j_dimension, j_x, j_y)
    class(GraphicItemInterface), target :: this
    class(Graphics), target, optional :: j_g
    real(8), value :: j_canvasAngle
    class(IntegerDimension), target, optional :: j_dimension
    integer(4), value :: j_x
    integer(4), value :: j_y
    error stop 'AbstractMethodError: GraphicItemInterface.paint'
  end subroutine

  recursive function GraphicItemInterface_jm_toDom_1(this, j_canvasDom) result(jresult)
    class(GraphicItemInterface), target :: this
    class(CanvasDom), target, optional :: j_canvasDom
    class(Node), pointer :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.toDom'
  end function

  recursive function GraphicItemInterface_jm_removePoint_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    class(GPoint), pointer :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.removePoint'
  end function

  recursive subroutine GraphicItemInterface_jm_addPoint_1(this, j_point)
    class(GraphicItemInterface), target :: this
    class(GPoint), target, optional :: j_point
    error stop 'AbstractMethodError: GraphicItemInterface.addPoint'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mouseClicked_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    error stop 'AbstractMethodError: GraphicItemInterface.mouseClicked'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mouseEntered_1(this, j_mouseEvent)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    error stop 'AbstractMethodError: GraphicItemInterface.mouseEntered'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mouseExited_1(this, j_mouseEvent)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    error stop 'AbstractMethodError: GraphicItemInterface.mouseExited'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mousePressed_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    error stop 'AbstractMethodError: GraphicItemInterface.mousePressed'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mouseReleased_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    error stop 'AbstractMethodError: GraphicItemInterface.mouseReleased'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mouseDragged_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    error stop 'AbstractMethodError: GraphicItemInterface.mouseDragged'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_mouseMoved_3(this, j_mouseEvent, j_xPixelsPerCell, j_yPixelsPerCell)
    class(GraphicItemInterface), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    integer(4), value :: j_xPixelsPerCell
    integer(4), value :: j_yPixelsPerCell
    error stop 'AbstractMethodError: GraphicItemInterface.mouseMoved'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_keyPressed_1(this, j_keyEvent)
    class(GraphicItemInterface), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    error stop 'AbstractMethodError: GraphicItemInterface.keyPressed'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_keyReleased_1(this, j_keyEvent)
    class(GraphicItemInterface), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    error stop 'AbstractMethodError: GraphicItemInterface.keyReleased'
  end subroutine

  recursive subroutine GraphicItemInterface_jm_keyTyped_1(this, j_keyEvent)
    class(GraphicItemInterface), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    error stop 'AbstractMethodError: GraphicItemInterface.keyTyped'
  end subroutine

  recursive function GraphicItemInterface_jm_duplicate_0(this) result(jresult)
    class(GraphicItemInterface), target :: this
    class(GraphicItemInterface), pointer :: jresult
    error stop 'AbstractMethodError: GraphicItemInterface.duplicate'
  end function
end module GraphicItemInterface_m

