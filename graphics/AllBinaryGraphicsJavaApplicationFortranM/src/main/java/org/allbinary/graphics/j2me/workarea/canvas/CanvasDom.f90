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
module CanvasDom_m
  use JR_m
  use HashMap_m
  use VectorCenterGenerator_m
  use DomHelper_m
  use GPoint_m
  use GraphicsStrings_m
  use PointFactory_m
  use WorkAreaJPanel_m
  use GraphicItemFactory_m
  use GraphicItemInterface_m
  use LinesGraphicItem_m
  use StdUtil_m
  use BasicArrayList_m
  use Node_m
  use Document_m
  use Integer_m
  use Double_m
  use Boolean_m
  use IntegerDimension_m
  use Grid_m
  use CanvasJPanel_m
  use Double_m
  use Integer_m
  use Boolean_m
  implicit none

  type, extends(JObject) :: CanvasDom
    class(GraphicsStrings), pointer :: f_graphicsStrings => null()
    class(HashMap), pointer :: f_graphicItemHashMap => null()
    real(8) :: f_angle = 0.0d0
    class(IntegerDimension), pointer :: f_dimension => null()
    class(Grid), pointer :: f_grid_u0 => null()
  contains
    procedure :: jm_getAngle_0 => CanvasDom_jm_getAngle_0
    procedure :: jm_getGraphicItemHashMap_0 => CanvasDom_jm_getGraphicItemHashMap_0
    procedure :: jm_setAngle_1 => CanvasDom_jm_setAngle_1
    procedure :: jm_setWorkArea_2 => CanvasDom_jm_setWorkArea_2
    procedure :: jm_setGrid_2 => CanvasDom_jm_setGrid_2
    procedure :: jm_getPointNode_2 => CanvasDom_jm_getPointNode_2
    procedure :: jm_toDom_0 => CanvasDom_jm_toDom_0
    procedure :: jm_getDimension_0 => CanvasDom_jm_getDimension_0
    procedure :: jm_setDimension_1 => CanvasDom_jm_setDimension_1
    procedure :: jm_getGrid_0 => CanvasDom_jm_getGrid_0
  end type

  character(len=:), allocatable, save :: CanvasDom_jcell_FRAME
  logical, save :: CanvasDom_jset_FRAME = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_ROTATE
  logical, save :: CanvasDom_jset_ROTATE = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_SIZE
  logical, save :: CanvasDom_jset_SIZE = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_X
  logical, save :: CanvasDom_jset_X = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_Y
  logical, save :: CanvasDom_jset_Y = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_ZOOM
  logical, save :: CanvasDom_jset_ZOOM = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_GRID
  logical, save :: CanvasDom_jset_GRID = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_ENABLED
  logical, save :: CanvasDom_jset_ENABLED = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_POSSIBLE
  logical, save :: CanvasDom_jset_POSSIBLE = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_GRAPHICITEMS
  logical, save :: CanvasDom_jset_GRAPHICITEMS = .false.
  character(len=:), allocatable, save :: CanvasDom_jcell_REAL_SIZE
  logical, save :: CanvasDom_jset_REAL_SIZE = .false.

contains

  function CanvasDom_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CanvasDom), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CanvasDom)
      jresult => object
    end select
  end function

  function CanvasDom_jstatic_FRAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_FRAME) then
      CanvasDom_jset_FRAME = .true.
      CanvasDom_jcell_FRAME = 'frame'
    end if
    jresult = CanvasDom_jcell_FRAME
  end function

  subroutine CanvasDom_jsetstatic_FRAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_FRAME = .true.
    CanvasDom_jcell_FRAME = jvalue
  end subroutine

  function CanvasDom_jstatic_ROTATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_ROTATE) then
      CanvasDom_jset_ROTATE = .true.
      CanvasDom_jcell_ROTATE = 'rotate'
    end if
    jresult = CanvasDom_jcell_ROTATE
  end function

  subroutine CanvasDom_jsetstatic_ROTATE(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_ROTATE = .true.
    CanvasDom_jcell_ROTATE = jvalue
  end subroutine

  function CanvasDom_jstatic_SIZE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_SIZE) then
      CanvasDom_jset_SIZE = .true.
      CanvasDom_jcell_SIZE = 'size'
    end if
    jresult = CanvasDom_jcell_SIZE
  end function

  subroutine CanvasDom_jsetstatic_SIZE(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_SIZE = .true.
    CanvasDom_jcell_SIZE = jvalue
  end subroutine

  function CanvasDom_jstatic_X() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_X) then
      CanvasDom_jset_X = .true.
      CanvasDom_jcell_X = 'X'
    end if
    jresult = CanvasDom_jcell_X
  end function

  subroutine CanvasDom_jsetstatic_X(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_X = .true.
    CanvasDom_jcell_X = jvalue
  end subroutine

  function CanvasDom_jstatic_Y() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_Y) then
      CanvasDom_jset_Y = .true.
      CanvasDom_jcell_Y = 'Y'
    end if
    jresult = CanvasDom_jcell_Y
  end function

  subroutine CanvasDom_jsetstatic_Y(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_Y = .true.
    CanvasDom_jcell_Y = jvalue
  end subroutine

  function CanvasDom_jstatic_ZOOM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_ZOOM) then
      CanvasDom_jset_ZOOM = .true.
      CanvasDom_jcell_ZOOM = 'zoom'
    end if
    jresult = CanvasDom_jcell_ZOOM
  end function

  subroutine CanvasDom_jsetstatic_ZOOM(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_ZOOM = .true.
    CanvasDom_jcell_ZOOM = jvalue
  end subroutine

  function CanvasDom_jstatic_GRID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_GRID) then
      CanvasDom_jset_GRID = .true.
      CanvasDom_jcell_GRID = 'grid'
    end if
    jresult = CanvasDom_jcell_GRID
  end function

  subroutine CanvasDom_jsetstatic_GRID(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_GRID = .true.
    CanvasDom_jcell_GRID = jvalue
  end subroutine

  function CanvasDom_jstatic_ENABLED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_ENABLED) then
      CanvasDom_jset_ENABLED = .true.
      CanvasDom_jcell_ENABLED = 'enabled'
    end if
    jresult = CanvasDom_jcell_ENABLED
  end function

  subroutine CanvasDom_jsetstatic_ENABLED(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_ENABLED = .true.
    CanvasDom_jcell_ENABLED = jvalue
  end subroutine

  function CanvasDom_jstatic_POSSIBLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_POSSIBLE) then
      CanvasDom_jset_POSSIBLE = .true.
      CanvasDom_jcell_POSSIBLE = 'possible'
    end if
    jresult = CanvasDom_jcell_POSSIBLE
  end function

  subroutine CanvasDom_jsetstatic_POSSIBLE(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_POSSIBLE = .true.
    CanvasDom_jcell_POSSIBLE = jvalue
  end subroutine

  function CanvasDom_jstatic_GRAPHICITEMS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_GRAPHICITEMS) then
      CanvasDom_jset_GRAPHICITEMS = .true.
      CanvasDom_jcell_GRAPHICITEMS = 'graphicItems'
    end if
    jresult = CanvasDom_jcell_GRAPHICITEMS
  end function

  subroutine CanvasDom_jsetstatic_GRAPHICITEMS(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_GRAPHICITEMS = .true.
    CanvasDom_jcell_GRAPHICITEMS = jvalue
  end subroutine

  function CanvasDom_jstatic_REAL_SIZE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CanvasDom_jset_REAL_SIZE) then
      CanvasDom_jset_REAL_SIZE = .true.
      CanvasDom_jcell_REAL_SIZE = 'realSize'
    end if
    jresult = CanvasDom_jcell_REAL_SIZE
  end function

  subroutine CanvasDom_jsetstatic_REAL_SIZE(jvalue)
    character(len=*), intent(in) :: jvalue
    CanvasDom_jset_REAL_SIZE = .true.
    CanvasDom_jcell_REAL_SIZE = jvalue
  end subroutine

  recursive function CanvasDom_jnew_1(j_canvasNode) result(this)
    class(Node), target, optional :: j_canvasNode
    class(CanvasDom), pointer :: this
    character(len=:), allocatable :: j_name
    class(Node), pointer :: j_angleNode
    class(Node), pointer :: j_angleTextNode
    real(8) :: j_angle
    class(Node), pointer :: j_sizeNode
    class(Node), pointer :: j_xNode
    class(Node), pointer :: j_xTextNode
    integer(4) :: j_x
    class(Node), pointer :: j_yNode
    class(Node), pointer :: j_yTextNode
    integer(4) :: j_y
    class(Node), pointer :: j_zoomNode
    class(Node), pointer :: j_zoomTextNode
    class(Node), pointer :: j_gridNode
    class(Node), pointer :: j_gridSizeNode
    class(Node), pointer :: j_gridXNode
    class(Node), pointer :: j_gridXTextNode
    integer(4) :: j_gridX
    class(Node), pointer :: j_gridYNode
    class(Node), pointer :: j_gridYTextNode
    integer(4) :: j_gridY
    class(Node), pointer :: j_enableNode
    class(Node), pointer :: j_enableTextNode
    class(Node), pointer :: j_possibleNode
    class(Node), pointer :: j_possibleTextNode
    class(BasicArrayList), pointer :: j_graphicItemNodeList
    class(PointFactory), pointer :: jtemp1
    class(StdUtil), pointer :: jtemp2
    class(DomHelper), pointer :: jtemp3
    real(8) :: jtemp4
    class(DomHelper), pointer :: jtemp5
    class(DomHelper), pointer :: jtemp6
    integer(4) :: jtemp7
    class(DomHelper), pointer :: jtemp8
    integer(4) :: jtemp9
    class(DomHelper), pointer :: jtemp10
    integer(4) :: jtemp11
    class(DomHelper), pointer :: jtemp12
    class(DomHelper), pointer :: jtemp13
    class(DomHelper), pointer :: jtemp14
    integer(4) :: jtemp15
    class(DomHelper), pointer :: jtemp16
    integer(4) :: jtemp17
    class(DomHelper), pointer :: jtemp18
    logical :: jtemp19
    class(DomHelper), pointer :: jtemp20
    logical :: jtemp21
    class(DomHelper), pointer :: jtemp22
    class(GraphicItemFactory), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CanvasDom'
    this%f_graphicsStrings => GraphicsStrings_jm_getInstance_0()
    
    
    
    
        this%f_grid_u0 => Grid_jnew_0()
        jtemp1 => PointFactory_jm_getInstance_0()
        this%f_grid_u0%f_grid => jtemp1%jm_createXY_2(0, 0)
        this%f_dimension => IntegerDimension_jnew_2(0, 0)
        j_name = j_canvasNode%jm_getNodeName_0()
        if ((JR_compareTo(j_name, CanvasDom_jstatic_FRAME()) == 0)) then
            jtemp2 => StdUtil_jm_getInstance_0()
            this%f_graphicItemHashMap => jtemp2%jm_createHashMap_0()
            jtemp3 => DomHelper_jm_getInstance_0()
            j_angleNode => jtemp3%jm_searchNodeList_2(CanvasDom_jstatic_ROTATE(), j_canvasNode%jm_getChildNodes_0())
            j_angleTextNode => j_angleNode%jm_getFirstChild_0()
            jtemp4 = j_angleTextNode%jm_getNodeValue_0()
            j_angle = jtemp4%jm_doubleValue_0()
            call this%jm_setAngle_1(j_angle)
            jtemp5 => DomHelper_jm_getInstance_0()
            j_sizeNode => jtemp5%jm_searchNodeList_2(CanvasDom_jstatic_SIZE(), j_canvasNode%jm_getChildNodes_0())
            jtemp6 => DomHelper_jm_getInstance_0()
            j_xNode => jtemp6%jm_searchNodeList_2(CanvasDom_jstatic_X(), j_sizeNode%jm_getChildNodes_0())
            j_xTextNode => j_xNode%jm_getFirstChild_0()
            jtemp7 = j_xTextNode%jm_getNodeValue_0()
            j_x = jtemp7%jm_intValue_0()
            jtemp8 => DomHelper_jm_getInstance_0()
            j_yNode => jtemp8%jm_searchNodeList_2(CanvasDom_jstatic_Y(), j_sizeNode%jm_getChildNodes_0())
            j_yTextNode => j_yNode%jm_getFirstChild_0()
            jtemp9 = j_yTextNode%jm_getNodeValue_0()
            j_y = jtemp9%jm_intValue_0()
            call this%jm_setWorkArea_2(j_x, j_y)
            jtemp10 => DomHelper_jm_getInstance_0()
            j_zoomNode => jtemp10%jm_searchNodeList_2(CanvasDom_jstatic_ZOOM(), j_canvasNode%jm_getChildNodes_0())
            j_zoomTextNode => j_zoomNode%jm_getFirstChild_0()
            jtemp11 = j_zoomTextNode%jm_getNodeValue_0()
            call this%f_grid_u0%jm_setZoom_1(jtemp11%jm_intValue_0())
            jtemp12 => DomHelper_jm_getInstance_0()
            j_gridNode => jtemp12%jm_searchNodeList_2(CanvasDom_jstatic_GRID(), j_canvasNode%jm_getChildNodes_0())
            jtemp13 => DomHelper_jm_getInstance_0()
            j_gridSizeNode => jtemp13%jm_searchNodeList_2(CanvasDom_jstatic_SIZE(), j_gridNode%jm_getChildNodes_0())
            jtemp14 => DomHelper_jm_getInstance_0()
            j_gridXNode => jtemp14%jm_searchNodeList_2(CanvasDom_jstatic_X(), j_gridSizeNode%jm_getChildNodes_0())
            j_gridXTextNode => j_gridXNode%jm_getFirstChild_0()
            jtemp15 = j_gridXTextNode%jm_getNodeValue_0()
            j_gridX = jtemp15%jm_intValue_0()
            jtemp16 => DomHelper_jm_getInstance_0()
            j_gridYNode => jtemp16%jm_searchNodeList_2(CanvasDom_jstatic_Y(), j_gridSizeNode%jm_getChildNodes_0())
            j_gridYTextNode => j_gridYNode%jm_getFirstChild_0()
            jtemp17 = j_gridYTextNode%jm_getNodeValue_0()
            j_gridY = jtemp17%jm_intValue_0()
            call this%jm_setGrid_2(j_gridX, j_gridY)
            jtemp18 => DomHelper_jm_getInstance_0()
            j_enableNode => jtemp18%jm_searchNodeList_2(CanvasDom_jstatic_ENABLED(), j_gridNode%jm_getChildNodes_0())
            j_enableTextNode => j_enableNode%jm_getFirstChild_0()
            jtemp19 = j_enableTextNode%jm_getNodeValue_0()
            call this%f_grid_u0%jm_showGrid_1(jtemp19%jm_booleanValue_0())
            jtemp20 => DomHelper_jm_getInstance_0()
            j_possibleNode => jtemp20%jm_searchNodeList_2(CanvasDom_jstatic_POSSIBLE(), j_gridNode%jm_getChildNodes_0())
            j_possibleTextNode => j_possibleNode%jm_getFirstChild_0()
            jtemp21 = j_possibleTextNode%jm_getNodeValue_0()
            this%f_grid_u0%f_isGridPossible = jtemp21%jm_booleanValue_0()
            jtemp22 => DomHelper_jm_getInstance_0()
            j_graphicItemNodeList => jtemp22%jm_getChildrenWithoutTextNodes_2(CanvasDom_jstatic_GRAPHICITEMS(), j_canvasNode%jm_getChildNodes_0())
            if (associated(j_graphicItemNodeList)) then
                jtemp23 => GraphicItemFactory_jm_getInstance_0()
                this%f_graphicItemHashMap => jtemp23%jm_getInstance_1(j_graphicItemNodeList)
            end if
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function CanvasDom_jnew_1b(j_canvasJPanel) result(this)
    class(CanvasJPanel), target, optional :: j_canvasJPanel
    class(CanvasDom), pointer :: this
    allocate(this)
    this%jclass = 'CanvasDom'
    this%f_graphicsStrings => GraphicsStrings_jm_getInstance_0()
    
    
    
    
        this%f_angle = j_canvasJPanel%jm_getAngle_0()
        this%f_graphicItemHashMap => j_canvasJPanel%jm_getGraphicItemHashMap_0()
        this%f_dimension => j_canvasJPanel%jm_getCanvasDimension_0()
        this%f_grid_u0 => Grid_jnew_1(j_canvasJPanel%jm_getGrid_0())
        this%f_angle = j_canvasJPanel%jm_getAngle_0()
  end function

  recursive function CanvasDom_jm_getAngle_0(this) result(jresult)
    class(CanvasDom), target :: this
    real(8) :: jresult
        jresult = this%f_angle
        return
  end function

  recursive function CanvasDom_jm_getGraphicItemHashMap_0(this) result(jresult)
    class(CanvasDom), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_graphicItemHashMap
        return
  end function

  recursive subroutine CanvasDom_jm_setAngle_1(this, j_angle)
    class(CanvasDom), target :: this
    real(8), value :: j_angle
        this%f_angle = j_angle
  end subroutine

  recursive subroutine CanvasDom_jm_setWorkArea_2(this, j_x, j_y)
    class(CanvasDom), target :: this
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
        call this%jm_setDimension_1(IntegerDimension_jnew_2(j_x, j_y))
  end subroutine

  recursive subroutine CanvasDom_jm_setGrid_2(this, j_gridX, j_gridY)
    class(CanvasDom), target :: this
    integer(4), value :: j_gridX
    integer(4), value :: j_gridY
    class(PointFactory), pointer :: jtemp24
        jtemp24 => PointFactory_jm_getInstance_0()
        this%f_grid_u0%f_grid => jtemp24%jm_createXY_2(j_gridX, j_gridY)
  end subroutine

  recursive function CanvasDom_jm_getPointNode_2(this, j_point, j_pointName) result(jresult)
    class(CanvasDom), target :: this
    class(GPoint), target, optional :: j_point
    character(len=*), intent(in) :: j_pointName
    class(Node), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_pointNode
    class(Node), pointer :: j_xNode
    class(Node), pointer :: j_xTextNode
    class(Node), pointer :: j_yNode
    class(Node), pointer :: j_yTextNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => WorkAreaJPanel_jm_getDocument_0()
        j_pointNode => Node_jcast(j_document%jm_createElement_1(j_pointName))
        j_xNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_X()))
        j_xTextNode => Node_jcast(j_document%jm_createTextNode_1(JR_intString(j_point%jm_getX_0())))
        call j_xNode%jm_appendChild_1(j_xTextNode)
        j_yNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_Y()))
        j_yTextNode => Node_jcast(j_document%jm_createTextNode_1(JR_intString(j_point%jm_getY_0())))
        call j_yNode%jm_appendChild_1(j_yTextNode)
        call j_pointNode%jm_appendChild_1(j_xNode)
        call j_pointNode%jm_appendChild_1(j_yNode)
        jresult => j_pointNode
        return
  end function

  recursive function CanvasDom_jm_toDom_0(this) result(jresult)
    class(CanvasDom), target :: this
    class(Node), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_frameNode
    class(Node), pointer :: j_angleNode
    class(Node), pointer :: j_angleTextNode
    class(Node), pointer :: j_sizeNode
    class(Node), pointer :: j_zoomNode
    class(Node), pointer :: j_zoomTextNode
    class(Node), pointer :: j_gridNode
    class(Node), pointer :: j_gridSizeNode
    class(Node), pointer :: j_enableNode
    class(Node), pointer :: j_enableTextNode
    class(Node), pointer :: j_possibleNode
    class(Node), pointer :: j_possibleTextNode
    class(Node), pointer :: j_realSizeNode
    class(VectorCenterGenerator), pointer :: j_vectorCenterGenerator
    class(Node), pointer :: j_widthNode
    class(Node), pointer :: j_widthTextNode
    class(Node), pointer :: j_heightNode
    class(Node), pointer :: j_heightTextNode
    class(Node), pointer :: j_graphicItemNode
    type(JRef), allocatable :: j_graphicItemArray(:)
    integer(4) :: j_size
    class(GraphicItemInterface), pointer :: j_item
    integer(4) :: j_index
    real(8) :: jtemp25
    class(PointFactory), pointer :: jtemp26
    class(IntegerDimension), pointer :: jtemp27
    class(IntegerDimension), pointer :: jtemp28
    integer(4) :: jtemp29
    class(Grid), pointer :: jtemp30
    class(Grid), pointer :: jtemp31
    logical :: jtemp32
    class(Grid), pointer :: jtemp33
    logical :: jtemp34
    class(Grid), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(HashMap), pointer :: jtemp37
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => WorkAreaJPanel_jm_getDocument_0()
        j_frameNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_FRAME()))
        j_angleNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_ROTATE()))
        jtemp25 = this%jm_getAngle_0()
        j_angleTextNode => Node_jcast(j_document%jm_createTextNode_1(jtemp25%jm_toString_0()))
        call j_angleNode%jm_appendChild_1(j_angleTextNode)
        jtemp27 => this%jm_getDimension_0()
        jtemp28 => this%jm_getDimension_0()
        jtemp26 => PointFactory_jm_getInstance_0()
        j_sizeNode => Node_jcast(this%jm_getPointNode_2(jtemp26%jm_createXY_2(jtemp27%jm_getWidth_0(), jtemp28%jm_getHeight_0()), CanvasDom_jstatic_SIZE()))
        j_zoomNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_ZOOM()))
        jtemp30 => this%jm_getGrid_0()
        jtemp29 = jtemp30%jm_getZoom_0()
        j_zoomTextNode => Node_jcast(j_document%jm_createTextNode_1(jtemp29%jm_toString_0()))
        call j_zoomNode%jm_appendChild_1(j_zoomTextNode)
        j_gridNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_GRID()))
        jtemp31 => this%jm_getGrid_0()
        j_gridSizeNode => Node_jcast(this%jm_getPointNode_2(jtemp31%f_grid, CanvasDom_jstatic_SIZE()))
        call j_gridNode%jm_appendChild_1(j_gridSizeNode)
        j_enableNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_ENABLED()))
        jtemp33 => this%jm_getGrid_0()
        jtemp32 = jtemp33%jm_isGridOn_0()
        j_enableTextNode => Node_jcast(j_document%jm_createTextNode_1(jtemp32%jm_toString_0()))
        call j_enableNode%jm_appendChild_1(j_enableTextNode)
        call j_gridNode%jm_appendChild_1(j_enableNode)
        j_possibleNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_POSSIBLE()))
        jtemp35 => this%jm_getGrid_0()
        jtemp34 = jtemp35%jm_isGridPossible_0()
        j_possibleTextNode => Node_jcast(j_document%jm_createTextNode_1(jtemp34%jm_toString_0()))
        call j_possibleNode%jm_appendChild_1(j_possibleTextNode)
        call j_gridNode%jm_appendChild_1(j_possibleNode)
        j_realSizeNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_REAL_SIZE()))
        j_vectorCenterGenerator => VectorCenterGenerator_jnew_0()
        call j_vectorCenterGenerator%jm_calculate_1(this%jm_getGraphicItemHashMap_0())
        j_widthNode => Node_jcast(j_document%jm_createElement_1(this%f_graphicsStrings%f_WIDTH))
        j_widthTextNode => Node_jcast(j_document%jm_createTextNode_1(JR_intString(j_vectorCenterGenerator%jm_getWidth_0())))
        call j_widthNode%jm_appendChild_1(j_widthTextNode)
        call j_realSizeNode%jm_appendChild_1(j_widthNode)
        j_heightNode => Node_jcast(j_document%jm_createElement_1(this%f_graphicsStrings%f_HEIGHT))
        j_heightTextNode => Node_jcast(j_document%jm_createTextNode_1(JR_intString(j_vectorCenterGenerator%jm_getHeight_0())))
        call j_heightNode%jm_appendChild_1(j_heightTextNode)
        call j_realSizeNode%jm_appendChild_1(j_heightNode)
        call j_frameNode%jm_appendChild_1(j_angleNode)
        call j_frameNode%jm_appendChild_1(j_sizeNode)
        call j_frameNode%jm_appendChild_1(j_zoomNode)
        call j_frameNode%jm_appendChild_1(j_gridNode)
        call j_frameNode%jm_appendChild_1(j_realSizeNode)
        j_graphicItemNode => Node_jcast(j_document%jm_createElement_1(CanvasDom_jstatic_GRAPHICITEMS()))
        jtemp37 => this%jm_getGraphicItemHashMap_0()
        jtemp36 => jtemp37%jm_keySet_0()
        j_graphicItemArray = jtemp36%jm_toArray_0()
        j_size = size(j_graphicItemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => GraphicItemInterface_jcast(this%f_graphicItemHashMap%jm_get_1(j_graphicItemArray((j_index) + 1)%v))
            if (JR_strEquals(j_item%jm_getName_0(), LinesGraphicItem_jm_getStaticName_0())) then
                if (j_item%jm_isValid_0()) then
                    call j_graphicItemNode%jm_appendChild_1(j_item%jm_toDom_1(this))
                end if
            end if
            j_index = j_index + 1
        end do
        call j_frameNode%jm_appendChild_1(j_graphicItemNode)
        jresult => j_frameNode
        return
  end function

  recursive function CanvasDom_jm_getDimension_0(this) result(jresult)
    class(CanvasDom), target :: this
    class(IntegerDimension), pointer :: jresult
        jresult => this%f_dimension
        return
  end function

  recursive subroutine CanvasDom_jm_setDimension_1(this, j_dimension)
    class(CanvasDom), target :: this
    class(IntegerDimension), target, optional :: j_dimension
        this%f_dimension => j_dimension
  end subroutine

  recursive function CanvasDom_jm_getGrid_0(this) result(jresult)
    class(CanvasDom), target :: this
    class(Grid), pointer :: jresult
        jresult => this%f_grid_u0
        return
  end function
end module CanvasDom_m

