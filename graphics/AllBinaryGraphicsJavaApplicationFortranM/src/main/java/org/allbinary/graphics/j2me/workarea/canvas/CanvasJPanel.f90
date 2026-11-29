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
! package org.allbinary.graphics.j2me.workarea.canvas
module CanvasJPanel_m
  use JR_m
  use HashMap_m
  use VectorExplosionGenerator_m
  use VectorMirrorGenerator_m
  use VectorCenterGenerator_m
  use GameInputStrings_m
  use GPoint_m
  use PointFactory_m
  use BasicColorFactory_m
  use GraphicsException_m
  use StatusFactory_m
  use WorkAreaJTreeJPanel_m
  use GraphicItemFactory_m
  use GraphicItemInterface_m
  use LinesGraphicItem_m
  use MouseStrings_m
  use Points_m
  use ToolFactory_m
  use MyGraphicItemEvent_m
  use MyGraphicItemEventListener_m
  use MyGraphicItemEventService_m
  use RandomRotationFactory_m
  use LOGGING_m
  use StdUtil_m
  use GuiLog_m
  use LogUtil_m
  use StringMaker_m
  use PositionStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Node_m
  use GridLayout_m
  use KeyEvent_m
  use KeyListener_m
  use MouseEvent_m
  use MouseListener_m
  use MouseMotionListener_m
  use Integer_m
  use Double_m
  use IntegerDimension_m
  use CanvasTreeLabel_m
  use Color_m
  use Grid_m
  use Dimension_m
  use CanvasDom_m
  use Graphics_m
  use Integer_m
  use GraphicsItemInterfaceFactoryInterface_m
  use Double_m
  implicit none

  type, extends(JPanel) :: CanvasJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(GuiLog), pointer :: f_guiLog => null()
    class(GameInputStrings), pointer :: f_gameInputStrings => null()
    class(GraphicItemInterface), pointer :: f_selectedTool => null()
    class(HashMap), pointer :: f_graphicItemHashMap => null()
    class(IntegerDimension), pointer :: f_canvasDimension => null()
    real(8) :: f_angle = 0.0d0
    class(DefaultMutableTreeNode), pointer :: f_canvasTreeNode => null()
    class(CanvasTreeLabel), pointer :: f_frameLabel => null()
    class(WorkAreaJTreeJPanel), pointer :: f_workAreaJTreeJPanel => null()
    class(Grid), pointer :: f_grid => null()
  contains
    procedure :: jm_initMyComponents_0 => CanvasJPanel_jm_initMyComponents_0
    procedure :: jm_getTreeNode_0 => CanvasJPanel_jm_getTreeNode_0
    procedure :: jm_initComponents_0 => CanvasJPanel_jm_initComponents_0
    procedure :: jm_setCanvasSize_2 => CanvasJPanel_jm_setCanvasSize_2
    procedure :: jm_setGrid_1 => CanvasJPanel_jm_setGrid_1
    procedure :: jm_setGrid_2 => CanvasJPanel_jm_setGrid_2
    procedure :: jm_setDefaultGrid_0 => CanvasJPanel_jm_setDefaultGrid_0
    procedure :: jm_getAngle_0 => CanvasJPanel_jm_getAngle_0
    procedure :: jm_setAngle_1 => CanvasJPanel_jm_setAngle_1
    procedure :: jm_addAngle_1 => CanvasJPanel_jm_addAngle_1
    procedure :: jm_explodeAll_0 => CanvasJPanel_jm_explodeAll_0
    procedure :: jm_explode_2 => CanvasJPanel_jm_explode_2
    procedure :: jm_mirror_0 => CanvasJPanel_jm_mirror_0
    procedure :: jm_center_0 => CanvasJPanel_jm_center_0
    procedure :: jm_setNewTool_0 => CanvasJPanel_jm_setNewTool_0
    procedure :: jm_duplicateGraphicItem_1 => CanvasJPanel_jm_duplicateGraphicItem_1
    procedure :: jm_duplicateGraphicItemHashMap_1 => CanvasJPanel_jm_duplicateGraphicItemHashMap_1
    procedure :: jm_getGraphicItemHashMap_0 => CanvasJPanel_jm_getGraphicItemHashMap_0
    procedure :: jm_getXPixelsPerWorkAreaPixel_0 => CanvasJPanel_jm_getXPixelsPerWorkAreaPixel_0
    procedure :: jm_getYPixelsPerWorkAreaPixel_0 => CanvasJPanel_jm_getYPixelsPerWorkAreaPixel_0
    procedure :: jm_getSelectedTool_0 => CanvasJPanel_jm_getSelectedTool_0
    procedure :: jm_drawItems_1 => CanvasJPanel_jm_drawItems_1
    procedure :: jm_drawGrid_1 => CanvasJPanel_jm_drawGrid_1
    procedure :: jm_paint_1 => CanvasJPanel_jm_paint_1
    procedure :: jm_repaint_0 => CanvasJPanel_jm_repaint_0
    procedure :: jm_toDom_0 => CanvasJPanel_jm_toDom_0
    procedure :: jm_changed_0 => CanvasJPanel_jm_changed_0
    procedure :: jm_mouseClicked_1 => CanvasJPanel_jm_mouseClicked_1
    procedure :: jm_mouseEntered_1 => CanvasJPanel_jm_mouseEntered_1
    procedure :: jm_mouseExited_1 => CanvasJPanel_jm_mouseExited_1
    procedure :: jm_mousePressed_1 => CanvasJPanel_jm_mousePressed_1
    procedure :: jm_mouseReleased_1 => CanvasJPanel_jm_mouseReleased_1
    procedure :: jm_mouseDragged_1 => CanvasJPanel_jm_mouseDragged_1
    procedure :: jm_mouseMoved_1 => CanvasJPanel_jm_mouseMoved_1
    procedure :: jm_logMouseEvent_1 => CanvasJPanel_jm_logMouseEvent_1
    procedure :: jm_keyPressed_1 => CanvasJPanel_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => CanvasJPanel_jm_keyReleased_1
    procedure :: jm_keyTyped_1 => CanvasJPanel_jm_keyTyped_1
    procedure :: jm_delete_1 => CanvasJPanel_jm_delete_1
    procedure :: jm_deselect_1 => CanvasJPanel_jm_deselect_1
    procedure :: jm_highlight_1 => CanvasJPanel_jm_highlight_1
    procedure :: jm_duplicate_0 => CanvasJPanel_jm_duplicate_0
    procedure :: jm_duplicate_1 => CanvasJPanel_jm_duplicate_1
    procedure :: jm_rotate_1 => CanvasJPanel_jm_rotate_1
    procedure :: jm_getCanvasDimension_0 => CanvasJPanel_jm_getCanvasDimension_0
    procedure :: jm_setCanvasDimension_1 => CanvasJPanel_jm_setCanvasDimension_1
    procedure :: jm_getGrid_0 => CanvasJPanel_jm_getGrid_0
  end type

  ! CanvasJPanel used as a MouseListener
  type, extends(MouseListener) :: CanvasJPanel_jas_MouseListener
    class(CanvasJPanel), pointer :: jtarget => null()
  end type

  ! CanvasJPanel used as a KeyListener
  type, extends(KeyListener) :: CanvasJPanel_jas_KeyListener
    class(CanvasJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_keyPressed_1 => CanvasJPanel_jas_KeyListener_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => CanvasJPanel_jas_KeyListener_jm_keyReleased_1
  end type

  ! CanvasJPanel used as a MyGraphicItemEventListener
  type, extends(MyGraphicItemEventListener) :: CanvasJPanel_jas_MyGraphicItemEventListener
    class(CanvasJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_delete_1 => CanvasJPanel_jas_MyGraphicItemEventListener_jm_delete_1
    procedure :: jm_deselect_1 => CanvasJPanel_jas_MyGraphicItemEventListener_jm_deselect_1
    procedure :: jm_highlight_1 => CanvasJPanel_jas_MyGraphicItemEventListener_jm_highlight_1
    procedure :: jm_duplicate_1 => CanvasJPanel_jas_MyGraphicItemEventListener_jm_duplicate_1
    procedure :: jm_rotate_1 => CanvasJPanel_jas_MyGraphicItemEventListener_jm_rotate_1
  end type

  integer(4), save :: CanvasJPanel_jcell_frame
  logical, save :: CanvasJPanel_jset_frame = .false.
  class(Color), pointer, save :: CanvasJPanel_jcell_gridColor => null()
  logical, save :: CanvasJPanel_jset_gridColor = .false.
  class(Color), pointer, save :: CanvasJPanel_jcell_backgroundColor => null()
  logical, save :: CanvasJPanel_jset_backgroundColor = .false.

contains

  function CanvasJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CanvasJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CanvasJPanel)
      jresult => object
    class is (CanvasJPanel_jas_MouseListener)
      jresult => object%jtarget
    class is (CanvasJPanel_jas_KeyListener)
      jresult => object%jtarget
    class is (CanvasJPanel_jas_MyGraphicItemEventListener)
      jresult => object%jtarget
    end select
  end function

  function CanvasJPanel_jas_MouseListener_jnew(object) result(jresult)
    class(CanvasJPanel), target :: object
    class(CanvasJPanel_jas_MouseListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CanvasJPanel'
    jresult%jtarget => object
  end function

  function CanvasJPanel_jas_KeyListener_jnew(object) result(jresult)
    class(CanvasJPanel), target :: object
    class(CanvasJPanel_jas_KeyListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CanvasJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine CanvasJPanel_jas_KeyListener_jm_keyPressed_1(this, j_e)
    class(CanvasJPanel_jas_KeyListener), target :: this
    class(KeyEvent), target, optional :: j_e
    call this%jtarget%jm_keyPressed_1(j_e)
  end subroutine

  recursive subroutine CanvasJPanel_jas_KeyListener_jm_keyReleased_1(this, j_e)
    class(CanvasJPanel_jas_KeyListener), target :: this
    class(KeyEvent), target, optional :: j_e
    call this%jtarget%jm_keyReleased_1(j_e)
  end subroutine

  function CanvasJPanel_jas_MyGraphicItemEventListener_jnew(object) result(jresult)
    class(CanvasJPanel), target :: object
    class(CanvasJPanel_jas_MyGraphicItemEventListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CanvasJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine CanvasJPanel_jas_MyGraphicItemEventListener_jm_delete_1(this, j_evt)
    class(CanvasJPanel_jas_MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    call this%jtarget%jm_delete_1(j_evt)
  end subroutine

  recursive subroutine CanvasJPanel_jas_MyGraphicItemEventListener_jm_deselect_1(this, j_evt)
    class(CanvasJPanel_jas_MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    call this%jtarget%jm_deselect_1(j_evt)
  end subroutine

  recursive subroutine CanvasJPanel_jas_MyGraphicItemEventListener_jm_highlight_1(this, j_evt)
    class(CanvasJPanel_jas_MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    call this%jtarget%jm_highlight_1(j_evt)
  end subroutine

  recursive subroutine CanvasJPanel_jas_MyGraphicItemEventListener_jm_duplicate_1(this, j_evt)
    class(CanvasJPanel_jas_MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    call this%jtarget%jm_duplicate_1(j_evt)
  end subroutine

  recursive subroutine CanvasJPanel_jas_MyGraphicItemEventListener_jm_rotate_1(this, j_evt)
    class(CanvasJPanel_jas_MyGraphicItemEventListener), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    call this%jtarget%jm_rotate_1(j_evt)
  end subroutine

  function CanvasJPanel_jstatic_frame() result(jresult)
    integer(4) :: jresult
    if (.not. CanvasJPanel_jset_frame) then
      CanvasJPanel_jset_frame = .true.
      CanvasJPanel_jcell_frame = 0
    end if
    jresult = CanvasJPanel_jcell_frame
  end function

  subroutine CanvasJPanel_jsetstatic_frame(jvalue)
    integer(4), value :: jvalue
    CanvasJPanel_jset_frame = .true.
    CanvasJPanel_jcell_frame = jvalue
  end subroutine

  function CanvasJPanel_jstatic_gridColor() result(jresult)
    class(Color), pointer :: jresult
    class(BasicColorFactory), pointer :: jtemp1
    if (.not. CanvasJPanel_jset_gridColor) then
      CanvasJPanel_jset_gridColor = .true.
      jtemp1 => BasicColorFactory_jm_getInstance_0()
    CanvasJPanel_jcell_gridColor => Color_jnew_1(jtemp1%f_WHITE%jm_intValue_0())
    end if
    jresult => CanvasJPanel_jcell_gridColor
  end function

  subroutine CanvasJPanel_jsetstatic_gridColor(jvalue)
    class(Color), target, optional :: jvalue
    CanvasJPanel_jset_gridColor = .true.
    if (present(jvalue)) then
      CanvasJPanel_jcell_gridColor => jvalue
    else
      CanvasJPanel_jcell_gridColor => null()
    end if
  end subroutine

  function CanvasJPanel_jstatic_backgroundColor() result(jresult)
    class(Color), pointer :: jresult
    class(BasicColorFactory), pointer :: jtemp2
    if (.not. CanvasJPanel_jset_backgroundColor) then
      CanvasJPanel_jset_backgroundColor = .true.
      jtemp2 => BasicColorFactory_jm_getInstance_0()
    CanvasJPanel_jcell_backgroundColor => Color_jnew_1(jtemp2%f_CLEAR_COLOR%jm_intValue_0())
    end if
    jresult => CanvasJPanel_jcell_backgroundColor
  end function

  subroutine CanvasJPanel_jsetstatic_backgroundColor(jvalue)
    class(Color), target, optional :: jvalue
    CanvasJPanel_jset_backgroundColor = .true.
    if (present(jvalue)) then
      CanvasJPanel_jcell_backgroundColor => jvalue
    else
      CanvasJPanel_jcell_backgroundColor => null()
    end if
  end subroutine

  recursive function CanvasJPanel_jnew_4(j_workAreaJTreeJPanel, j_dimension, j_x, j_y) result(this)
    class(WorkAreaJTreeJPanel), target, optional :: j_workAreaJTreeJPanel
    class(Dimension), target, optional :: j_dimension
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(CanvasJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CanvasJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_guiLog => GuiLog_jm_getInstance_0()
    this%f_gameInputStrings => GameInputStrings_jm_getInstance_0()
    this%f_selectedTool => null()
    
    
    this%f_angle = 0.0d0
    
    
    
    
        this%f_grid => Grid_jnew_0()
        continue ! try
            this%f_workAreaJTreeJPanel => j_workAreaJTreeJPanel
            call this%jm_initComponents_0()
            call this%jm_initMyComponents_0()
            call this%jm_setSize_1(j_dimension)
            call this%jm_setCanvasSize_2(j_x, j_y)
  end function

  recursive function CanvasJPanel_jnew_3(j_workAreaJTreeJPanel, j_dimension, j_canvasDom) result(this)
    class(WorkAreaJTreeJPanel), target, optional :: j_workAreaJTreeJPanel
    class(Dimension), target, optional :: j_dimension
    class(CanvasDom), target, optional :: j_canvasDom
    class(CanvasJPanel), pointer :: this
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(MutableTreeNode), pointer :: j_graphicItemTreeNode
    integer(4) :: j_index
    class(IntegerDimension), pointer :: jtemp3
    class(IntegerDimension), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CanvasJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_guiLog => GuiLog_jm_getInstance_0()
    this%f_gameInputStrings => GameInputStrings_jm_getInstance_0()
    this%f_selectedTool => null()
    
    
    this%f_angle = 0.0d0
    
    
    
    
        this%f_grid => Grid_jnew_1(j_canvasDom%jm_getGrid_0())
        continue ! try
            this%f_workAreaJTreeJPanel => j_workAreaJTreeJPanel
            call this%jm_initComponents_0()
            call this%jm_initMyComponents_0()
            call this%jm_setSize_1(j_dimension)
            jtemp3 => j_canvasDom%jm_getDimension_0()
            jtemp4 => j_canvasDom%jm_getDimension_0()
            call this%jm_setCanvasSize_2(jtemp3%jm_getWidth_0(), jtemp4%jm_getHeight_0())
            this%f_graphicItemHashMap => j_canvasDom%jm_getGraphicItemHashMap_0()
            jtemp5 => this%f_graphicItemHashMap%jm_keySet_0()
            j_graphicItemArray = jtemp5%jm_toArray_0()
            j_size = size(j_graphicItemArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_graphicItemTreeNode => MutableTreeNode_jcast(j_graphicItemArray((j_index) + 1)%v)
                jdiscardBoolean = this%f_canvasTreeNode%jm_add_1(j_graphicItemTreeNode)
                j_index = j_index + 1
            end do
            call this%jm_repaint_0()
            call this%jm_setAngle_1(j_canvasDom%jm_getAngle_0())
            call this%f_workAreaJTreeJPanel%jm_updateTree_0()
            call this%f_workAreaJTreeJPanel%jm_expand_0()
            call this%f_workAreaJTreeJPanel%jm_repaint_0()
  end function

  recursive subroutine CanvasJPanel_jm_initMyComponents_0(this)
    class(CanvasJPanel), target :: this
    integer(4) :: jtemp6
    class(StdUtil), pointer :: jtemp7
    class(PointFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 = CanvasJPanel_jstatic_frame()
        this%f_frameLabel => CanvasTreeLabel_jnew_1(('FrameLabel' // jtemp6%jm_toString_0()))
        this%f_canvasTreeNode => DefaultMutableTreeNode_jnew_1(this%f_frameLabel)
        call CanvasJPanel_jsetstatic_frame(CanvasJPanel_jstatic_frame() + 1)
        call this%f_workAreaJTreeJPanel%jm_add_1(this%jm_getTreeNode_0())
        jtemp7 => StdUtil_jm_getInstance_0()
        this%f_graphicItemHashMap => jtemp7%jm_createHashMap_0()
        jtemp8 => PointFactory_jm_getInstance_0()
        this%f_grid%f_grid => jtemp8%jm_createXY_2(0, 0)
        call this%jm_setCanvasDimension_1(IntegerDimension_jnew_2(0, 0))
        this%f_selectedTool => null()
        call this%jm_addKeyListener_1(this)
        call this%jm_addMouseListener_1(this)
        call this%jm_addMouseMotionListener_1(this)
        call MyGraphicItemEventService_jm_addListener_1(CanvasJPanel_jas_MyGraphicItemEventListener_jnew(this))
  end subroutine

  recursive function CanvasJPanel_jm_getTreeNode_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(MutableTreeNode), pointer :: jresult
        jresult => this%f_canvasTreeNode
        return
  end function

  recursive subroutine CanvasJPanel_jm_initComponents_0(this)
    class(CanvasJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setLayout_1(GridLayout_jnew_2(1, 1))
  end subroutine

  recursive subroutine CanvasJPanel_jm_setCanvasSize_2(this, j_x, j_y)
    class(CanvasJPanel), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_grid%f_isGridPossible = .true.
        if ((j_x <= 0)) then
            this%f_grid%f_isGridPossible = .false.
            error stop JR_toString(GraphicsException_jnew_3(('X Size Error: ' // JR_intString(j_x)), this, 'setWorkAreaSize'))
        end if
        if ((j_y <= 0)) then
            this%f_grid%f_isGridPossible = .false.
            error stop JR_toString(GraphicsException_jnew_3(('Y Size Error: ' // JR_intString(j_y)), this, 'setWorkAreaSize'))
        end if
        if ((j_x > this%jm_getWidth_0())) then
            this%f_grid%f_isGridPossible = .false.
        end if
        if ((j_y > this%jm_getHeight_0())) then
            this%f_grid%f_isGridPossible = .false.
        end if
        call this%jm_setCanvasDimension_1(IntegerDimension_jnew_2(j_x, j_y))
        this%f_grid%f_isChanged = .true.
  end subroutine

  recursive subroutine CanvasJPanel_jm_setGrid_1(this, j_point)
    class(CanvasJPanel), target :: this
    class(GPoint), target, optional :: j_point
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setGrid_2(j_point%jm_getX_0(), j_point%jm_getY_0())
  end subroutine

  recursive subroutine CanvasJPanel_jm_setGrid_2(this, j_xSize, j_ySize)
    class(CanvasJPanel), target :: this
    integer(4), value :: j_xSize
    integer(4), value :: j_ySize
    class(IntegerDimension), pointer :: jtemp9
    class(IntegerDimension), pointer :: jtemp10
    class(IntegerDimension), pointer :: jtemp11
    class(IntegerDimension), pointer :: jtemp12
    class(PointFactory), pointer :: jtemp13
        continue ! try
            jtemp9 => this%jm_getCanvasDimension_0()
            if (((j_xSize >= (jtemp9%jm_getWidth_0() / 2)) .or. (j_xSize < 1))) then
                jtemp10 => this%jm_getCanvasDimension_0()
                error stop JR_toString(GraphicsException_jnew_3(((('X Size Error: ' // JR_intString(j_xSize)) // ' WorkArea X: ') // JR_intString(jtemp10%jm_getWidth_0())), this, 'setGrid'))
            end if
            jtemp11 => this%jm_getCanvasDimension_0()
            if (((j_ySize >= (jtemp11%jm_getHeight_0() / 2)) .or. (j_ySize < 1))) then
                jtemp12 => this%jm_getCanvasDimension_0()
                error stop JR_toString(GraphicsException_jnew_3(((('Y Size Error' // JR_intString(j_ySize)) // ' WorkArea Y: ') // JR_intString(jtemp12%jm_getHeight_0())), this, 'setGrid'))
            end if
            jtemp13 => PointFactory_jm_getInstance_0()
            this%f_grid%f_grid => jtemp13%jm_createXY_2(j_xSize, j_ySize)
            this%f_grid%f_isChanged = .true.
  end subroutine

  recursive subroutine CanvasJPanel_jm_setDefaultGrid_0(this)
    class(CanvasJPanel), target :: this
    integer(4) :: j_xPixelsPerWorkAreaPixel
    integer(4) :: j_yPixelsPerWorkAreaPixel
    class(IntegerDimension), pointer :: jtemp14
    class(IntegerDimension), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp14 => this%jm_getCanvasDimension_0()
        j_xPixelsPerWorkAreaPixel = (this%jm_getWidth_0() / jtemp14%jm_getWidth_0())
        jtemp15 => this%jm_getCanvasDimension_0()
        j_yPixelsPerWorkAreaPixel = (this%jm_getHeight_0() / jtemp15%jm_getHeight_0())
        call this%jm_setGrid_2(1, 1)
        this%f_grid%f_isChanged = .true.
  end subroutine

  recursive function CanvasJPanel_jm_getAngle_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    real(8) :: jresult
        jresult = this%f_angle
        return
  end function

  recursive subroutine CanvasJPanel_jm_setAngle_1(this, j_angle)
    class(CanvasJPanel), target :: this
    real(8), value :: j_angle
        this%f_angle = j_angle
  end subroutine

  recursive subroutine CanvasJPanel_jm_addAngle_1(this, j_angle)
    class(CanvasJPanel), target :: this
    real(8), value :: j_angle
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setAngle_1((this%f_angle + j_angle))
  end subroutine

  recursive subroutine CanvasJPanel_jm_explodeAll_0(this)
    class(CanvasJPanel), target :: this
    class(BasicArrayList), pointer :: j_newPoints
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(MutableTreeNode), pointer :: j_graphicItemNode
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(GraphicItemInterface), pointer :: j_newGraphicItem
    class(GPoint), pointer :: j_pointOne
    class(GPoint), pointer :: j_pointTwo
    integer(4) :: j_index
    integer(4) :: j_size2
    class(JObject), pointer :: jtemp16
    class(HashMap), pointer :: jtemp17
    class(HashMap), pointer :: jtemp18
    class(GraphicsItemInterfaceFactoryInterface), pointer :: jtemp19
    class(GraphicItemFactory), pointer :: jtemp20
    class(Points), pointer :: jtemp21
    class(HashMap), pointer :: jtemp22
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newPoints => BasicArrayListD_jnew_0()
        jtemp17 => this%jm_getGraphicItemHashMap_0()
        jtemp16 => jtemp17%jm_keySet_0()
        j_graphicItemArray = jtemp16%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_graphicItemNode => MutableTreeNode_jcast(j_graphicItemArray((j_index) + 1)%v)
            jtemp18 => this%jm_getGraphicItemHashMap_0()
            j_graphicItem => GraphicItemInterface_jcast(jtemp18%jm_get_1(j_graphicItemNode))
            if (JR_strEquals(j_graphicItem%jm_getName_0(), LinesGraphicItem_jm_getStaticName_0())) then
                do
                    jtemp21 => j_graphicItem%jm_getPointsInterface_0()
                    if (.not. ((jtemp21%jm_getSize_0() > 2))) exit
                    jtemp20 => GraphicItemFactory_jm_getInstance_0()
                    jtemp19 => jtemp20%jm_getInstance_1(j_graphicItem%jm_getName_0())
                    j_newGraphicItem => jtemp19%jm_getInstance_1(this)
                    j_pointOne => GPoint_jm_getInstance_1(j_graphicItem%jm_removePoint_0())
                    j_pointTwo => GPoint_jm_getInstance_1(j_graphicItem%jm_removePoint_0())
                    if ((associated(j_pointOne) .and. associated(j_pointTwo))) then
                        call j_newGraphicItem%jm_addPoint_1(j_pointOne)
                        call j_newGraphicItem%jm_addPoint_1(j_pointTwo)
                    end if
                    jdiscardBoolean = j_newPoints%jm_add_1(j_newGraphicItem)
                end do
            end if
            j_index = j_index + 1
        end do
        j_size2 = j_newPoints%jm_size_0()
        j_index = 0
        do while ((j_index < j_size2))
            j_newGraphicItem => GraphicItemInterface_jcast(j_newPoints%jm_get_1(j_index))
            jdiscardBoolean = this%f_canvasTreeNode%jm_add_1(j_newGraphicItem%jm_getTreeNode_0())
            jtemp22 => this%jm_getGraphicItemHashMap_0()
            jdiscardRef => jtemp22%jm_put_2(j_newGraphicItem%jm_getTreeNode_0(), j_newGraphicItem)
            j_index = j_index + 1
        end do
        call this%f_workAreaJTreeJPanel%jm_updateTree_0()
        call this%f_workAreaJTreeJPanel%jm_expand_0()
        call this%f_workAreaJTreeJPanel%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_explode_2(this, j_howMuch, j_explosionType)
    class(CanvasJPanel), target :: this
    integer(4), value :: j_howMuch
    integer(4), value :: j_explosionType
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    class(BasicArrayList), pointer :: j_basicArrayList
    class(Points), pointer :: j_newPoints
    integer(4) :: j_angleDelta
    integer(4) :: j_index
    class(JObject), pointer :: jtemp23
    class(HashMap), pointer :: jtemp24
    class(HashMap), pointer :: jtemp25
    class(VectorExplosionGenerator), pointer :: jtemp26
    class(Points), pointer :: jtemp27
    class(VectorExplosionGenerator), pointer :: jtemp28
    class(RandomRotationFactory), pointer :: jtemp29
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp24 => this%jm_getGraphicItemHashMap_0()
        jtemp23 => jtemp24%jm_keySet_0()
        j_graphicItemArray = jtemp23%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            jtemp25 => this%jm_getGraphicItemHashMap_0()
            j_item => GraphicItemInterface_jcast(jtemp25%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            jtemp27 => j_item%jm_getPointsInterface_0()
            jtemp28 => VectorExplosionGenerator_jm_getInstance_0()
            jtemp26 => VectorExplosionGenerator_jm_getInstance_0()
            j_basicArrayList => jtemp26%jm_createList_3(jtemp27%jm_getPoints_0(), j_howMuch, jtemp28%f_RANDOM)
            j_newPoints => Points_jnew_0()
            call j_newPoints%jm_addPoints_1(j_basicArrayList)
            call j_item%jm_setPointsInterface_1(j_newPoints)
            jtemp29 => RandomRotationFactory_jm_getInstance_0()
            j_angleDelta = jtemp29%jm_getNextRandomAngle_1(j_howMuch)
            call j_item%jm_setAngle_1(real(j_angleDelta, 8))
            j_index = j_index + 1
        end do
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_mirror_0(this)
    class(CanvasJPanel), target :: this
    integer(4) :: j_width
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    class(BasicArrayList), pointer :: j_basicArrayList
    class(Points), pointer :: j_newPoints
    integer(4) :: j_index
    class(IntegerDimension), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(HashMap), pointer :: jtemp32
    class(HashMap), pointer :: jtemp33
    class(VectorMirrorGenerator), pointer :: jtemp34
    class(Points), pointer :: jtemp35
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp30 => this%jm_getCanvasDimension_0()
        j_width = jtemp30%jm_getWidth_0()
        jtemp32 => this%jm_getGraphicItemHashMap_0()
        jtemp31 => jtemp32%jm_keySet_0()
        j_graphicItemArray = jtemp31%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            jtemp33 => this%jm_getGraphicItemHashMap_0()
            j_item => GraphicItemInterface_jcast(jtemp33%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            jtemp35 => j_item%jm_getPointsInterface_0()
            jtemp34 => VectorMirrorGenerator_jm_getInstance_0()
            j_basicArrayList => jtemp34%jm_getInstance_2(jtemp35%jm_getPoints_0(), j_width)
            j_newPoints => Points_jnew_0()
            call j_newPoints%jm_addPoints_1(j_basicArrayList)
            call j_item%jm_setPointsInterface_1(j_newPoints)
            j_index = j_index + 1
        end do
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_center_0(this)
    class(CanvasJPanel), target :: this
    class(VectorCenterGenerator), pointer :: jtemp36
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp36 => VectorCenterGenerator_jnew_0()
        call jtemp36%jm_transform_1(this%jm_getGraphicItemHashMap_0())
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_setNewTool_0(this)
    class(CanvasJPanel), target :: this
    class(MutableTreeNode), pointer :: j_newNode
    class(StatusFactory), pointer :: jtemp37
    class(GraphicsItemInterfaceFactoryInterface), pointer :: jtemp38
    class(ToolFactory), pointer :: jtemp39
    class(HashMap), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp37 => StatusFactory_jm_getInstance_0()
            call jtemp37%jm_setStatus_1('Tool Selected')
            jtemp39 => ToolFactory_jm_getInstance_0()
            jtemp38 => jtemp39%jm_getSelectedToolFactory_0()
            this%f_selectedTool => jtemp38%jm_getInstance_1(this)
            j_newNode => this%f_selectedTool%jm_getTreeNode_0()
            jtemp40 => this%jm_getGraphicItemHashMap_0()
            jdiscardRef => jtemp40%jm_put_2(j_newNode, this%f_selectedTool)
            jdiscardBoolean = this%f_canvasTreeNode%jm_add_1(j_newNode)
            if ((.not. associated(this%jm_getSelectedTool_0()))) then
                error stop JR_toString(GraphicsException_jnew_3('No Tool Selected', this, 'setSelectedTool'))
            end if
  end subroutine

  recursive subroutine CanvasJPanel_jm_duplicateGraphicItem_1(this, j_graphicItem)
    class(CanvasJPanel), target :: this
    class(GraphicItemInterface), target, optional :: j_graphicItem
    class(GraphicItemInterface), pointer :: j_graphicItemClone
    class(HashMap), pointer :: jtemp41
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_graphicItemClone => j_graphicItem%jm_duplicate_0()
        jtemp41 => this%jm_getGraphicItemHashMap_0()
        jdiscardRef => jtemp41%jm_put_2(j_graphicItemClone%jm_getTreeNode_0(), j_graphicItemClone)
        jdiscardBoolean = this%f_canvasTreeNode%jm_add_1(j_graphicItemClone%jm_getTreeNode_0())
  end subroutine

  recursive subroutine CanvasJPanel_jm_duplicateGraphicItemHashMap_1(this, j_hashMap)
    class(CanvasJPanel), target :: this
    class(HashMap), target, optional :: j_hashMap
    type(JRef), allocatable :: j_mutableTreeNodeArray(:)
    integer(4) :: j_size
    class(MutableTreeNode), pointer :: j_treeNode
    class(GraphicItemInterface), pointer :: j_graphicItem
    integer(4) :: j_index
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp42 => j_hashMap%jm_keySet_0()
        j_mutableTreeNodeArray = jtemp42%jm_toArray_0()
        j_size = size(j_mutableTreeNodeArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_treeNode => MutableTreeNode_jcast(j_mutableTreeNodeArray((j_index) + 1)%v)
            j_graphicItem => GraphicItemInterface_jcast(j_hashMap%jm_get_1(j_treeNode))
            call this%jm_duplicateGraphicItem_1(j_graphicItem)
            j_index = j_index + 1
        end do
  end subroutine

  recursive function CanvasJPanel_jm_getGraphicItemHashMap_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_graphicItemHashMap
        return
  end function

  recursive function CanvasJPanel_jm_getXPixelsPerWorkAreaPixel_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    integer(4) :: jresult
    integer(4) :: j_x
    class(Grid), pointer :: jtemp43
    class(IntegerDimension), pointer :: jtemp44
    class(Grid), pointer :: jtemp45
        jtemp43 => this%jm_getGrid_0()
        jtemp44 => this%jm_getCanvasDimension_0()
        j_x = ((jtemp43%f_grid%jm_getX_0() * ((this%jm_getWidth_0() - 10))) / jtemp44%jm_getWidth_0())
        jtemp45 => this%jm_getGrid_0()
        if ((jtemp45%jm_getZoom_0() == 1)) then
            jresult = 1
            return
        else
            jresult = j_x
            return
        end if
  end function

  recursive function CanvasJPanel_jm_getYPixelsPerWorkAreaPixel_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    integer(4) :: jresult
    integer(4) :: j_y
    class(Grid), pointer :: jtemp46
    class(IntegerDimension), pointer :: jtemp47
    class(Grid), pointer :: jtemp48
        jtemp46 => this%jm_getGrid_0()
        jtemp47 => this%jm_getCanvasDimension_0()
        j_y = ((jtemp46%f_grid%jm_getY_0() * ((this%jm_getHeight_0() - 10))) / jtemp47%jm_getHeight_0())
        jtemp48 => this%jm_getGrid_0()
        if ((jtemp48%jm_getZoom_0() == 1)) then
            jresult = 1
            return
        else
            jresult = j_y
            return
        end if
  end function

  recursive function CanvasJPanel_jm_getSelectedTool_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(GraphicItemInterface), pointer :: jresult
        jresult => this%f_selectedTool
        return
  end function

  recursive subroutine CanvasJPanel_jm_drawItems_1(this, j_graphics)
    class(CanvasJPanel), target :: this
    class(Graphics), target, optional :: j_graphics
    real(8) :: j_angleDouble
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    integer(4) :: j_index
    class(JObject), pointer :: jtemp49
    class(HashMap), pointer :: jtemp50
    class(HashMap), pointer :: jtemp51
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_angleDouble = this%f_angle
        jtemp50 => this%jm_getGraphicItemHashMap_0()
        jtemp49 => jtemp50%jm_keySet_0()
        j_graphicItemArray = jtemp49%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            jtemp51 => this%jm_getGraphicItemHashMap_0()
            j_item => GraphicItemInterface_jcast(jtemp51%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            call j_item%jm_paint_5(j_graphics, j_angleDouble, this%jm_getCanvasDimension_0(), this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine CanvasJPanel_jm_drawGrid_1(this, j_graphics)
    class(CanvasJPanel), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4) :: j_xAdjust
    integer(4) :: j_yAdjust
    integer(4) :: j_xLeft
    integer(4) :: j_yUpper
    integer(4) :: j_xRight
    integer(4) :: j_yLower
    integer(4) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_xAdjust = ((mod(this%jm_getWidth_0(), this%jm_getXPixelsPerWorkAreaPixel_0())) / 2)
        j_yAdjust = ((mod(this%jm_getHeight_0(), this%jm_getYPixelsPerWorkAreaPixel_0())) / 2)
        j_xLeft = j_xAdjust
        j_yUpper = j_yAdjust
        j_xRight = (this%jm_getWidth_0() - j_xAdjust)
        j_yLower = (this%jm_getHeight_0() - j_yAdjust)
        call j_graphics%jm_setColor_1(CanvasJPanel_jstatic_gridColor())
        j_value = j_yAdjust
        do while ((j_value <= (this%jm_getHeight_0() - j_yAdjust)))
            call j_graphics%jm_drawLine_4(j_xLeft, j_value, j_xRight, j_value)
            j_value = (j_value + this%jm_getYPixelsPerWorkAreaPixel_0())
        end do
        j_value = j_xAdjust
        do while ((j_value <= (this%jm_getWidth_0() - j_xAdjust)))
            call j_graphics%jm_drawLine_4(j_value, j_yUpper, j_value, j_yLower)
            j_value = (j_value + this%jm_getYPixelsPerWorkAreaPixel_0())
        end do
  end subroutine

  recursive subroutine CanvasJPanel_jm_paint_1(this, j_graphics)
    class(CanvasJPanel), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Grid), pointer :: jtemp52
    class(Grid), pointer :: jtemp53
    class(Grid), pointer :: jtemp54
    class(Grid), pointer :: jtemp55
    real(8) :: jtemp56
    logical :: jsc_N87978
    logical :: jsc_N87982
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp52 => this%jm_getGrid_0()
            if (jtemp52%f_isChanged) then
                call j_graphics%jm_setColor_1(CanvasJPanel_jstatic_backgroundColor())
                call j_graphics%jm_fillRect_4(0, 0, this%jm_getWidth_0(), this%jm_getHeight_0())
                jtemp53 => this%jm_getGrid_0()
                jsc_N87982 = (jtemp53%jm_getZoom_0() > 2)
                if (jsc_N87982) then
                    jtemp54 => this%jm_getGrid_0()
                    jsc_N87982 = jtemp54%f_isGridOn
                end if
                jsc_N87978 = jsc_N87982
                if (jsc_N87978) then
                    jtemp55 => this%jm_getGrid_0()
                    jsc_N87978 = jtemp55%f_isGridPossible
                end if
                if (jsc_N87978) then
                    call this%jm_setDefaultGrid_0()
                    call this%jm_drawGrid_1(j_graphics)
                end if
                call this%jm_drawItems_1(j_graphics)
                jtemp56 = this%jm_getAngle_0()
                call j_graphics%jm_drawString_3(jtemp56%jm_toString_0(), (this%jm_getWidth_0() - 75), (this%jm_getHeight_0() - 15))
                this%f_grid%f_isChanged = .false.
            end if
  end subroutine

  recursive subroutine CanvasJPanel_jm_repaint_0(this)
    class(CanvasJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (associated(this%f_grid)) then
            this%f_grid%f_isChanged = .true.
        end if
        call this%JPanel%jm_repaint_0()
  end subroutine

  recursive function CanvasJPanel_jm_toDom_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(Node), pointer :: jresult
    class(CanvasDom), pointer :: jtemp57
        jtemp57 => CanvasDom_jnew_1(this)
        jresult => jtemp57%jm_toDom_0()
        return
  end function

  recursive subroutine CanvasJPanel_jm_changed_0(this)
    class(CanvasJPanel), target :: this
        this%f_grid%f_isChanged = .true.
  end subroutine

  recursive subroutine CanvasJPanel_jm_mouseClicked_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(StatusFactory), pointer :: jtemp58
    class(MouseStrings), pointer :: jtemp59
    class(GraphicItemInterface), pointer :: jtemp60
    logical :: jsc_N88655
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp59 => MouseStrings_jm_getInstance_0()
        jtemp58 => StatusFactory_jm_getInstance_0()
        call jtemp58%jm_setStatusNoLog_1((jtemp59%f_MOUSE_CLICKED_LABEL // JR_toString(this%jm_logMouseEvent_1(j_mouseEvent))))
        jsc_N88655 = associated(this%jm_getSelectedTool_0())
        if (jsc_N88655) then
            jtemp60 => this%jm_getSelectedTool_0()
            jsc_N88655 = jtemp60%jm_isActive_0()
        end if
        if (jsc_N88655) then
            j_graphicItem => this%jm_getSelectedTool_0()
            call j_graphicItem%jm_mouseClicked_3(j_mouseEvent, this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
        else
            call this%jm_setNewTool_0()
            j_graphicItem => this%jm_getSelectedTool_0()
            if (associated(j_graphicItem)) then
                call j_graphicItem%jm_mouseClicked_3(j_mouseEvent, this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
            end if
        end if
        this%f_grid%f_isChanged = .true.
        call this%jm_repaint_0()
        call this%f_workAreaJTreeJPanel%jm_updateTree_0()
        call this%f_workAreaJTreeJPanel%jm_expand_0()
        call this%f_workAreaJTreeJPanel%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_mouseEntered_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(StatusFactory), pointer :: jtemp61
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp61 => StatusFactory_jm_getInstance_0()
        call jtemp61%jm_setStatusNoLog_1(this%jm_logMouseEvent_1(j_mouseEvent))
  end subroutine

  recursive subroutine CanvasJPanel_jm_mouseExited_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(StatusFactory), pointer :: jtemp62
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp62 => StatusFactory_jm_getInstance_0()
        call jtemp62%jm_setStatusNoLog_1(this%jm_logMouseEvent_1(j_mouseEvent))
  end subroutine

  recursive subroutine CanvasJPanel_jm_mousePressed_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(StatusFactory), pointer :: jtemp63
    class(MouseStrings), pointer :: jtemp64
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp64 => MouseStrings_jm_getInstance_0()
        jtemp63 => StatusFactory_jm_getInstance_0()
        call jtemp63%jm_setStatusNoLog_1((jtemp64%f_MOUSE_PRESSED_LABEL // JR_toString(this%jm_logMouseEvent_1(j_mouseEvent))))
        if (associated(this%jm_getSelectedTool_0())) then
            j_graphicItem => this%jm_getSelectedTool_0()
            call j_graphicItem%jm_mousePressed_3(j_mouseEvent, this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
        end if
        call this%jm_requestFocus_0()
        this%f_grid%f_isChanged = .true.
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_mouseReleased_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(StatusFactory), pointer :: jtemp65
    class(MouseStrings), pointer :: jtemp66
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp66 => MouseStrings_jm_getInstance_0()
        jtemp65 => StatusFactory_jm_getInstance_0()
        call jtemp65%jm_setStatusNoLog_1((jtemp66%f_MOUSE_RELEASED_LABEL // JR_toString(this%jm_logMouseEvent_1(j_mouseEvent))))
        j_graphicItem => this%jm_getSelectedTool_0()
        if (associated(j_graphicItem)) then
            call j_graphicItem%jm_mouseReleased_3(j_mouseEvent, this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
        end if
        call this%jm_requestFocus_0()
        this%f_grid%f_isChanged = .true.
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_mouseDragged_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(StatusFactory), pointer :: jtemp67
    class(MouseStrings), pointer :: jtemp68
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp68 => MouseStrings_jm_getInstance_0()
        jtemp67 => StatusFactory_jm_getInstance_0()
        call jtemp67%jm_setStatusNoLog_1((jtemp68%f_MOUSE_DRAGGED_LABEL // JR_toString(this%jm_logMouseEvent_1(j_mouseEvent))))
        j_graphicItem => this%jm_getSelectedTool_0()
        if (associated(j_graphicItem)) then
            call j_graphicItem%jm_mouseDragged_3(j_mouseEvent, this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
        end if
        call this%jm_requestFocus_0()
        this%f_grid%f_isChanged = .true.
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_mouseMoved_1(this, j_mouseEvent)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(StatusFactory), pointer :: jtemp69
    class(MouseStrings), pointer :: jtemp70
    class(GraphicItemInterface), pointer :: jtemp71
    logical :: jsc_N90327
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp70 => MouseStrings_jm_getInstance_0()
        jtemp69 => StatusFactory_jm_getInstance_0()
        call jtemp69%jm_setStatusNoLog_1((jtemp70%f_MOUSE_MOVED_LABEL // JR_toString(this%jm_logMouseEvent_1(j_mouseEvent))))
        jsc_N90327 = associated(this%jm_getSelectedTool_0())
        if (jsc_N90327) then
            jtemp71 => this%jm_getSelectedTool_0()
            jsc_N90327 = jtemp71%jm_isActive_0()
        end if
        if (jsc_N90327) then
            j_graphicItem => this%jm_getSelectedTool_0()
            call j_graphicItem%jm_mouseMoved_3(j_mouseEvent, this%jm_getXPixelsPerWorkAreaPixel_0(), this%jm_getYPixelsPerWorkAreaPixel_0())
        end if
        call this%jm_requestFocus_0()
        this%f_grid%f_isChanged = .true.
        call this%jm_repaint_0()
  end subroutine

  recursive function CanvasJPanel_jm_logMouseEvent_1(this, j_mouseEvent) result(jresult)
    class(CanvasJPanel), target :: this
    class(MouseEvent), target, optional :: j_mouseEvent
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(PositionStrings), pointer :: jtemp72
    class(CommonSeps), pointer :: jtemp73
    class(PositionStrings), pointer :: jtemp74
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp72 => PositionStrings_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp72%f_X_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1((j_mouseEvent%jm_getX_0() / this%jm_getXPixelsPerWorkAreaPixel_0()))
        jtemp73 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp73%f_SPACE)
        jtemp74 => PositionStrings_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp74%f_Y_LABEL)
        jdiscardRef => j_stringBuffer%jm_appendint_1((j_mouseEvent%jm_getY_0() / this%jm_getYPixelsPerWorkAreaPixel_0()))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine CanvasJPanel_jm_keyPressed_1(this, j_keyEvent)
    class(CanvasJPanel), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_graphicItemInterface
    integer(4) :: j_keyCode
    integer(4) :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(StatusFactory), pointer :: jtemp75
    class(JObject), pointer :: jtemp76
    class(GraphicItemInterface), pointer :: jtemp77
    class(StatusFactory), pointer :: jtemp78
    logical :: jsc_N91779
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp75 => StatusFactory_jm_getInstance_0()
        call jtemp75%jm_setStatus_1('Key Pressed')
        continue ! try
            jtemp76 => this%f_graphicItemHashMap%jm_keySet_0()
            j_graphicItemArray = jtemp76%jm_toArray_0()
            j_size = size(j_graphicItemArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_graphicItemInterface => GraphicItemInterface_jcast(this%f_graphicItemHashMap%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
                j_keyCode = j_keyEvent%jm_getKeyCode_0()
                if (j_graphicItemInterface%jm_isActive_0()) then
                    if ((j_keyCode == j_keyEvent%f_VK_UP)) then
                        call j_graphicItemInterface%jm_translate_2(0, (-1))
                    else if ((j_keyCode == j_keyEvent%f_VK_DOWN)) then
                        call j_graphicItemInterface%jm_translate_2(0, 1)
                    else if ((j_keyCode == j_keyEvent%f_VK_LEFT)) then
                        call j_graphicItemInterface%jm_translate_2((-1), 0)
                    else if ((j_keyCode == j_keyEvent%f_VK_RIGHT)) then
                        call j_graphicItemInterface%jm_translate_2(1, 0)
                    end if
                end if
                j_index = j_index + 1
            end do
        jsc_N91779 = associated(this%jm_getSelectedTool_0())
        if (jsc_N91779) then
            jtemp77 => this%jm_getSelectedTool_0()
            jsc_N91779 = jtemp77%jm_isActive_0()
        end if
        if (jsc_N91779) then
            jtemp78 => StatusFactory_jm_getInstance_0()
            call jtemp78%jm_setStatus_1('Key Pressed for Tool')
            j_graphicItem => this%jm_getSelectedTool_0()
            call j_graphicItem%jm_keyPressed_1(j_keyEvent)
        else
            call this%jm_setNewTool_0()
        end if
        this%f_grid%f_isChanged = .true.
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_keyReleased_1(this, j_keyEvent)
    class(CanvasJPanel), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine CanvasJPanel_jm_keyTyped_1(this, j_keyEvent)
    class(CanvasJPanel), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine CanvasJPanel_jm_delete_1(this, j_evt)
    class(CanvasJPanel), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    class(HashMap), pointer :: jtemp79
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp79 => this%jm_getGraphicItemHashMap_0()
        jdiscardRef => jtemp79%jm_remove_1(j_evt%jm_getTreeNode_0())
        call this%f_workAreaJTreeJPanel%jm_updateTree_0()
        call this%f_workAreaJTreeJPanel%jm_expand_0()
        call this%f_workAreaJTreeJPanel%jm_repaint_0()
  end subroutine

  recursive subroutine CanvasJPanel_jm_deselect_1(this, j_evt)
    class(CanvasJPanel), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    class(GraphicItemInterface), pointer :: j_graphicItemInterface
    class(HashMap), pointer :: jtemp80
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp80 => this%jm_getGraphicItemHashMap_0()
        j_graphicItemInterface => GraphicItemInterface_jcast(jtemp80%jm_get_1(j_evt%jm_getTreeNode_0()))
        if (associated(j_graphicItemInterface)) then
            call j_graphicItemInterface%jm_setColor_1(Color_jstatic_WHITE())
            call j_graphicItemInterface%jm_deactivate_0()
            call this%f_workAreaJTreeJPanel%jm_repaint_0()
        end if
  end subroutine

  recursive subroutine CanvasJPanel_jm_highlight_1(this, j_evt)
    class(CanvasJPanel), target :: this
    class(MyGraphicItemEvent), target, optional :: j_evt
    class(GraphicItemInterface), pointer :: j_graphicItemInterface
    class(HashMap), pointer :: jtemp81
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp81 => this%jm_getGraphicItemHashMap_0()
        j_graphicItemInterface => GraphicItemInterface_jcast(jtemp81%jm_get_1(j_evt%jm_getTreeNode_0()))
        if (associated(j_graphicItemInterface)) then
            call j_graphicItemInterface%jm_setColor_1(Color_jstatic_YELLOW())
            call j_graphicItemInterface%jm_activate_0()
            call this%f_workAreaJTreeJPanel%jm_repaint_0()
        end if
  end subroutine

  recursive function CanvasJPanel_jm_duplicate_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(CanvasJPanel), pointer :: jresult
    class(CanvasJPanel), pointer :: j_newCanvasJPanel
    class(IntegerDimension), pointer :: jtemp82
    class(IntegerDimension), pointer :: jtemp83
    class(Grid), pointer :: jtemp84
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp82 => this%jm_getCanvasDimension_0()
        jtemp83 => this%jm_getCanvasDimension_0()
        j_newCanvasJPanel => CanvasJPanel_jnew_4(this%f_workAreaJTreeJPanel, this%jm_getSize_0(), jtemp82%jm_getWidth_0(), jtemp83%jm_getHeight_0())
        jtemp84 => this%jm_getGrid_0()
        call j_newCanvasJPanel%jm_setGrid_1(jtemp84%jm_getGrid_0())
        call j_newCanvasJPanel%jm_setAngle_1(this%jm_getAngle_0())
        call j_newCanvasJPanel%jm_duplicateGraphicItemHashMap_1(this%jm_getGraphicItemHashMap_0())
        call this%f_workAreaJTreeJPanel%jm_updateTree_0()
        call this%f_workAreaJTreeJPanel%jm_expand_0()
        call this%f_workAreaJTreeJPanel%jm_repaint_0()
        jresult => j_newCanvasJPanel
        return
  end function

  recursive subroutine CanvasJPanel_jm_duplicate_1(this, j_event)
    class(CanvasJPanel), target :: this
    class(MyGraphicItemEvent), target, optional :: j_event
    class(MutableTreeNode), pointer :: j_treeNode
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(HashMap), pointer :: jtemp85
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_treeNode => j_event%jm_getTreeNode_0()
        jtemp85 => this%jm_getGraphicItemHashMap_0()
        j_graphicItem => GraphicItemInterface_jcast(jtemp85%jm_get_1(j_treeNode))
        if (associated(j_graphicItem)) then
            call this%jm_duplicateGraphicItem_1(j_graphicItem)
            call this%f_workAreaJTreeJPanel%jm_updateTree_0()
            call this%f_workAreaJTreeJPanel%jm_expand_0()
            call this%f_workAreaJTreeJPanel%jm_repaint_0()
        end if
  end subroutine

  recursive subroutine CanvasJPanel_jm_rotate_1(this, j_event)
    class(CanvasJPanel), target :: this
    class(MyGraphicItemEvent), target, optional :: j_event
    class(MutableTreeNode), pointer :: j_treeNode
    class(GraphicItemInterface), pointer :: j_graphicItem
    class(HashMap), pointer :: jtemp86
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_treeNode => j_event%jm_getTreeNode_0()
        jtemp86 => this%jm_getGraphicItemHashMap_0()
        j_graphicItem => GraphicItemInterface_jcast(jtemp86%jm_get_1(j_treeNode))
        if (associated(j_graphicItem)) then
            call j_graphicItem%jm_addAngle_1(j_event%jm_getAngle_0())
        end if
  end subroutine

  recursive function CanvasJPanel_jm_getCanvasDimension_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(IntegerDimension), pointer :: jresult
        jresult => this%f_canvasDimension
        return
  end function

  recursive subroutine CanvasJPanel_jm_setCanvasDimension_1(this, j_canvasDimension)
    class(CanvasJPanel), target :: this
    class(IntegerDimension), target, optional :: j_canvasDimension
        this%f_canvasDimension => j_canvasDimension
  end subroutine

  recursive function CanvasJPanel_jm_getGrid_0(this) result(jresult)
    class(CanvasJPanel), target :: this
    class(Grid), pointer :: jresult
        jresult => this%f_grid
        return
  end function
end module CanvasJPanel_m

