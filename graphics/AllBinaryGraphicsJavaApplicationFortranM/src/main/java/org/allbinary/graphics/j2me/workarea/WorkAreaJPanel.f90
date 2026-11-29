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
! package org.allbinary.graphics.j2me.workarea
module WorkAreaJPanel_m
  use JR_m
  use EventListener_m
  use HashMap_m
  use LinkedList_m
  use DomHelper_m
  use StatusFactory_m
  use CanvasDom_m
  use CanvasJPanel_m
  use MyCanvasEvent_m
  use MyCanvasEventListener_m
  use MyCanvasEventService_m
  use PropertiesJPanel_m
  use ToolJPanel_m
  use LOGGING_m
  use StdUtil_m
  use LogUtil_m
  use BasicArrayList_m
  use Document_m
  use Node_m
  use GridBagConstraints_m
  use GridLayout_m
  use KeyAdapter_m
  use KeyEvent_m
  use Integer_m
  use Thread_m
  use WorkAreaJPanelInterface_m
  use WorkAreaJTreeJPanel_m
  use Component_m
  use Dimension_m
  use WorkAreaDom_m
  use GridBagLayout_m
  use Grid_m
  implicit none

  type, extends(JPanel) :: WorkAreaJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(LinkedList), pointer :: f_canvasJPanelList => null()
    class(JPanel), pointer :: f_canvasHolderJPanel => null()
    character(len=:), allocatable :: f_name
    integer(4) :: f_selectedFrame = 0
    class(PropertiesJPanel), pointer :: f_propertiesJPanel => null()
    class(WorkAreaJTreeJPanel), pointer :: f_workAreaJTreeJPanel => null()
    logical :: f_isPlaying = .false.
    class(JPanel), pointer :: f_innerJPanel => null()
  contains
    procedure :: jm_initMyComponents_1 => WorkAreaJPanel_jm_initMyComponents_1
    procedure :: jm_getCanvasHashMap_0 => WorkAreaJPanel_jm_getCanvasHashMap_0
    procedure :: jm_play_0 => WorkAreaJPanel_jm_play_0
    procedure :: jm_stop_0 => WorkAreaJPanel_jm_stop_0
    procedure :: jm_isPlaying_0 => WorkAreaJPanel_jm_isPlaying_0
    procedure :: jm_getName_0 => WorkAreaJPanel_jm_getName_0
    procedure :: jm_setName_1 => WorkAreaJPanel_jm_setName_1
    procedure :: jm_disableCanvas_0 => WorkAreaJPanel_jm_disableCanvas_0
    procedure :: jm_enableCanvas_0 => WorkAreaJPanel_jm_enableCanvas_0
    procedure :: jm_deselect_0 => WorkAreaJPanel_jm_deselect_0
    procedure :: jm_select_0 => WorkAreaJPanel_jm_select_0
    procedure :: jm_changeZoom_1 => WorkAreaJPanel_jm_changeZoom_1
    procedure :: jm_getCurrentFrame_0 => WorkAreaJPanel_jm_getCurrentFrame_0
    procedure :: jm_initDuplicate_1 => WorkAreaJPanel_jm_initDuplicate_1
    procedure :: jm_duplicate_1 => WorkAreaJPanel_jm_duplicate_1
    procedure :: jm_autoRotate_2 => WorkAreaJPanel_jm_autoRotate_2
    procedure :: jm_explodeAll_0 => WorkAreaJPanel_jm_explodeAll_0
    procedure :: jm_autoExplode_2 => WorkAreaJPanel_jm_autoExplode_2
    procedure :: jm_autoMirror_0 => WorkAreaJPanel_jm_autoMirror_0
    procedure :: jm_select_1 => WorkAreaJPanel_jm_select_1
    procedure :: jm_select_1b => WorkAreaJPanel_jm_select_1b
    procedure :: jm_toDocument_0 => WorkAreaJPanel_jm_toDocument_0
    procedure :: jm_initComponents_0 => WorkAreaJPanel_jm_initComponents_0
    procedure :: jm_innerJPanelKeyReleased_1 => WorkAreaJPanel_jm_innerJPanelKeyReleased_1
    procedure :: jm_innerJPanelKeyPressed_1 => WorkAreaJPanel_jm_innerJPanelKeyPressed_1
    procedure :: jm_innerJPanelKeyTyped_1 => WorkAreaJPanel_jm_innerJPanelKeyTyped_1
    procedure :: jm_keyPressed_1 => WorkAreaJPanel_jm_keyPressed_1
    procedure :: jm_keyReleased_1 => WorkAreaJPanel_jm_keyReleased_1
    procedure :: jm_keyTyped_1 => WorkAreaJPanel_jm_keyTyped_1
    procedure :: jm_delete_1 => WorkAreaJPanel_jm_delete_1
    procedure :: jm_duplicate_1b => WorkAreaJPanel_jm_duplicate_1b
    procedure :: jm_select_1c => WorkAreaJPanel_jm_select_1c
    procedure :: jm_rotate_1 => WorkAreaJPanel_jm_rotate_1
    procedure :: jm_explode_1 => WorkAreaJPanel_jm_explode_1
    procedure :: jm_autoExplode_1 => WorkAreaJPanel_jm_autoExplode_1
    procedure :: jm_center_0 => WorkAreaJPanel_jm_center_0
    procedure :: jm_center_1 => WorkAreaJPanel_jm_center_1
    procedure :: jm_run_0 => WorkAreaJPanel_jm_run_0
  end type

  ! WorkAreaJPanel used as a WorkAreaJPanelInterface
  type, extends(WorkAreaJPanelInterface) :: WorkAreaJPanel_jas_WorkAreaJPanelInterface
    class(WorkAreaJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_play_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_play_0
    procedure :: jm_stop_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_stop_0
    procedure :: jm_isPlaying_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_isPlaying_0
    procedure :: jm_getName_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_getName_0
    procedure :: jm_deselect_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_deselect_0
    procedure :: jm_select_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_select_0
    procedure :: jm_changeZoom_1 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_changeZoom_1
    procedure :: jm_autoRotate_2 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_autoRotate_2
    procedure :: jm_explodeAll_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_explodeAll_0
    procedure :: jm_autoExplode_2 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_autoExplode_2
    procedure :: jm_autoMirror_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_autoMirror_0
    procedure :: jm_toDocument_0 => WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_toDocument_0
  end type

  ! WorkAreaJPanel used as a MyCanvasEventListener
  type, extends(MyCanvasEventListener) :: WorkAreaJPanel_jas_MyCanvasEventListener
    class(WorkAreaJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_duplicate_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_duplicate_1
    procedure :: jm_select_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_select_1
    procedure :: jm_select_1b => WorkAreaJPanel_jas_MyCanvasEventListener_jm_select_1b
    procedure :: jm_delete_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_delete_1
    procedure :: jm_duplicate_1b => WorkAreaJPanel_jas_MyCanvasEventListener_jm_duplicate_1b
    procedure :: jm_select_1c => WorkAreaJPanel_jas_MyCanvasEventListener_jm_select_1c
    procedure :: jm_rotate_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_rotate_1
    procedure :: jm_explode_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_explode_1
    procedure :: jm_autoExplode_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_autoExplode_1
    procedure :: jm_center_1 => WorkAreaJPanel_jas_MyCanvasEventListener_jm_center_1
  end type

  class(Document), pointer, save :: WorkAreaJPanel_jcell_document => null()
  logical, save :: WorkAreaJPanel_jset_document = .false.

contains

  function WorkAreaJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkAreaJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkAreaJPanel)
      jresult => object
    class is (WorkAreaJPanel_jas_WorkAreaJPanelInterface)
      jresult => object%jtarget
    class is (WorkAreaJPanel_jas_MyCanvasEventListener)
      jresult => object%jtarget
    end select
  end function

  function WorkAreaJPanel_jas_WorkAreaJPanelInterface_jnew(object) result(jresult)
    class(WorkAreaJPanel), target :: object
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WorkAreaJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_play_0(this)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    call this%jtarget%jm_play_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_stop_0(this)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    call this%jtarget%jm_stop_0()
  end subroutine

  recursive function WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_isPlaying_0(this) result(jresult)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isPlaying_0()
  end function

  recursive function WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_getName_0(this) result(jresult)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getName_0()
  end function

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_deselect_0(this)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    call this%jtarget%jm_deselect_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_select_0(this)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    call this%jtarget%jm_select_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_changeZoom_1(this, j_factor)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    integer(4), value :: j_factor
    call this%jtarget%jm_changeZoom_1(j_factor)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_autoRotate_2(this, j_increments, j_totalAngle)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    integer(4), value :: j_increments
    integer(4), value :: j_totalAngle
    call this%jtarget%jm_autoRotate_2(j_increments, j_totalAngle)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_explodeAll_0(this)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    call this%jtarget%jm_explodeAll_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_autoExplode_2(this, j_numberOfFrames, j_explodeType)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    integer(4), value :: j_numberOfFrames
    integer(4), value :: j_explodeType
    call this%jtarget%jm_autoExplode_2(j_numberOfFrames, j_explodeType)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_autoMirror_0(this)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    call this%jtarget%jm_autoMirror_0()
  end subroutine

  recursive function WorkAreaJPanel_jas_WorkAreaJPanelInterface_jm_toDocument_0(this) result(jresult)
    class(WorkAreaJPanel_jas_WorkAreaJPanelInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toDocument_0()
  end function

  function WorkAreaJPanel_jas_MyCanvasEventListener_jnew(object) result(jresult)
    class(WorkAreaJPanel), target :: object
    class(WorkAreaJPanel_jas_MyCanvasEventListener), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WorkAreaJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_duplicate_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MutableTreeNode), target, optional :: j_evt
    call this%jtarget%jm_duplicate_1(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_select_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    integer(4), value :: j_evt
    call this%jtarget%jm_select_1(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_select_1b(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MutableTreeNode), target, optional :: j_evt
    call this%jtarget%jm_select_1b(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_delete_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_delete_1(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_duplicate_1b(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_duplicate_1b(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_select_1c(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_select_1c(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_rotate_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_rotate_1(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_explode_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_explode_1(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_autoExplode_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_autoExplode_1(j_evt)
  end subroutine

  recursive subroutine WorkAreaJPanel_jas_MyCanvasEventListener_jm_center_1(this, j_evt)
    class(WorkAreaJPanel_jas_MyCanvasEventListener), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    call this%jtarget%jm_center_1(j_evt)
  end subroutine

  function WorkAreaJPanel_jstatic_document() result(jresult)
    class(Document), pointer :: jresult
    if (.not. WorkAreaJPanel_jset_document) then
      WorkAreaJPanel_jset_document = .true.
    end if
    jresult => WorkAreaJPanel_jcell_document
  end function

  subroutine WorkAreaJPanel_jsetstatic_document(jvalue)
    class(Document), target, optional :: jvalue
    WorkAreaJPanel_jset_document = .true.
    if (present(jvalue)) then
      WorkAreaJPanel_jcell_document => jvalue
    else
      WorkAreaJPanel_jcell_document => null()
    end if
  end subroutine

  recursive function WorkAreaJPanel_jnew_4(j_name, j_dimension, j_x, j_y) result(this)
    character(len=*), intent(in) :: j_name
    class(Dimension), target, optional :: j_dimension
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(WorkAreaJPanel), pointer :: this
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WorkAreaJPanel'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    this%f_isPlaying = .false.
    
        continue ! try
            call this%jm_initComponents_0()
            this%f_name = j_name
            call this%jm_initMyComponents_1(j_dimension)
            this%f_workAreaJTreeJPanel => WorkAreaJTreeJPanel_jnew_1(this%f_name)
            j_canvasJPanel => CanvasJPanel_jnew_4(this%f_workAreaJTreeJPanel, this%jm_getSize_0(), j_x, j_y)
            jdiscardBoolean = this%f_canvasJPanelList%jm_add_1(j_canvasJPanel)
            this%f_selectedFrame = 0
            call this%f_propertiesJPanel%jm_set_1(this%f_workAreaJTreeJPanel)
            jdiscardBoolean = this%f_canvasHolderJPanel%jm_add_1(Component_jcast(j_canvasJPanel))
  end function

  recursive function WorkAreaJPanel_jnew_2(j_workAreaDom, j_dimension) result(this)
    class(WorkAreaDom), target, optional :: j_workAreaDom
    class(Dimension), target, optional :: j_dimension
    class(WorkAreaJPanel), pointer :: this
    class(BasicArrayList), pointer :: j_canvasNodeList
    integer(4) :: j_numberOfFrames
    class(Node), pointer :: j_node
    class(CanvasJPanel), pointer :: j_canvasJPanel
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WorkAreaJPanel'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    this%f_isPlaying = .false.
    
        continue ! try
            call this%jm_initComponents_0()
            this%f_name = j_workAreaDom%jm_getName_0()
            call this%jm_initMyComponents_1(j_dimension)
            j_canvasNodeList => j_workAreaDom%jm_getCanvasNodes_0()
            j_numberOfFrames = j_canvasNodeList%jm_size_0()
            j_index = 0
            do while ((j_index < j_numberOfFrames))
                j_node => Node_jcast(j_canvasNodeList%jm_get_1(j_index))
                j_canvasJPanel => CanvasJPanel_jnew_3(this%f_workAreaJTreeJPanel, this%jm_getSize_0(), CanvasDom_jnew_1(j_node))
                jdiscardBoolean = this%f_canvasJPanelList%jm_add_1(j_canvasJPanel)
                j_index = j_index + 1
            end do
            this%f_selectedFrame = 0
            jdiscardBoolean = this%f_canvasHolderJPanel%jm_add_1(Component_jcast(this%jm_getCurrentFrame_0()))
            call this%f_propertiesJPanel%jm_set_1(this%f_workAreaJTreeJPanel)
  end function

  recursive subroutine WorkAreaJPanel_jm_initMyComponents_1(this, j_dimension)
    class(WorkAreaJPanel), target :: this
    class(Dimension), target, optional :: j_dimension
    class(GridBagLayout), pointer :: j_gridBagLayout
    class(GridBagConstraints), pointer :: j_gridBagConstraints
    class(ToolJPanel), pointer :: j_toolJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_workAreaJTreeJPanel => WorkAreaJTreeJPanel_jnew_1(this%f_name)
        this%f_canvasHolderJPanel => JPanel_jnew_0()
        call this%f_canvasHolderJPanel%jm_setSize_1(j_dimension)
        call this%f_canvasHolderJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        call this%jm_setSize_1(j_dimension)
        this%f_canvasJPanelList => LinkedList_jnew_0()
        j_gridBagLayout => GridBagLayout_jnew_0()
        j_gridBagConstraints => GridBagConstraints_jnew_0()
        call this%f_innerJPanel%jm_setLayout_1(j_gridBagLayout)
        j_gridBagConstraints%f_gridx = 0
        j_gridBagConstraints%f_gridy = 0
        j_gridBagConstraints%f_gridwidth = 1
        j_gridBagConstraints%f_fill = GridBagConstraints_jstatic_BOTH()
        j_gridBagConstraints%f_weightx = .05d0
        j_gridBagConstraints%f_weighty = .05d0
        j_toolJPanel => ToolJPanel_jnew_0()
        call j_gridBagLayout%jm_setConstraints_2(j_toolJPanel, j_gridBagConstraints)
        jdiscardBoolean = this%f_innerJPanel%jm_add_1(j_toolJPanel)
        j_gridBagConstraints => GridBagConstraints_jnew_0()
        j_gridBagConstraints%f_gridx = 1
        j_gridBagConstraints%f_gridy = 0
        j_gridBagConstraints%f_gridwidth = 6
        j_gridBagConstraints%f_fill = GridBagConstraints_jstatic_BOTH()
        j_gridBagConstraints%f_weightx = 1
        j_gridBagConstraints%f_weighty = 1
        call j_gridBagLayout%jm_setConstraints_2(this%f_canvasHolderJPanel, j_gridBagConstraints)
        jdiscardBoolean = this%f_innerJPanel%jm_add_1(this%f_canvasHolderJPanel)
        j_gridBagConstraints => GridBagConstraints_jnew_0()
        j_gridBagConstraints%f_gridx = 8
        j_gridBagConstraints%f_gridy = 0
        j_gridBagConstraints%f_gridwidth = GridBagConstraints_jstatic_REMAINDER()
        j_gridBagConstraints%f_fill = GridBagConstraints_jstatic_BOTH()
        j_gridBagConstraints%f_weightx = .1d0
        j_gridBagConstraints%f_weighty = .1d0
        this%f_propertiesJPanel => PropertiesJPanel_jnew_0()
        call j_gridBagLayout%jm_setConstraints_2(this%f_propertiesJPanel, j_gridBagConstraints)
        jdiscardBoolean = this%f_innerJPanel%jm_add_1(this%f_propertiesJPanel)
        call MyCanvasEventService_jm_addListener_1(MyCanvasEventListener_jcast(this))
  end subroutine

  recursive function WorkAreaJPanel_jm_getCanvasHashMap_0(this) result(jresult)
    class(WorkAreaJPanel), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_canvasJPanelHashMap
    integer(4) :: j_size
    class(CanvasJPanel), pointer :: j_canvasJPanel
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_canvasJPanelHashMap => jtemp1%jm_createHashMap_0()
        j_size = this%f_canvasJPanelList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_canvasJPanel => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(j_index))
            jdiscardRef => j_canvasJPanelHashMap%jm_put_2(j_canvasJPanel%jm_getTreeNode_0(), j_index)
            j_index = j_index + 1
        end do
        jresult => j_canvasJPanelHashMap
        return
  end function

  recursive subroutine WorkAreaJPanel_jm_play_0(this)
    class(WorkAreaJPanel), target :: this
        this%f_isPlaying = .true.
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_stop_0(this)
    class(WorkAreaJPanel), target :: this
        this%f_isPlaying = .false.
  end subroutine

  recursive function WorkAreaJPanel_jm_isPlaying_0(this) result(jresult)
    class(WorkAreaJPanel), target :: this
    logical :: jresult
        jresult = this%f_isPlaying
        return
  end function

  recursive function WorkAreaJPanel_jm_getName_0(this) result(jresult)
    class(WorkAreaJPanel), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine WorkAreaJPanel_jm_setName_1(this, j_value)
    class(WorkAreaJPanel), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_disableCanvas_0(this)
    class(WorkAreaJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_canvasHolderJPanel%jm_removeAll_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_enableCanvas_0(this)
    class(WorkAreaJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_canvasHolderJPanel%jm_add_1(Component_jcast(this%jm_getCurrentFrame_0()))
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_deselect_0(this)
    class(WorkAreaJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%JPanel%jm_setVisible_1(.false.)
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_select_0(this)
    class(WorkAreaJPanel), target :: this
    class(Component), pointer :: j_component
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%JPanel%jm_setVisible_1(.true.)
        if ((this%f_canvasHolderJPanel%jm_getComponentCount_0() == 1)) then
            j_component => this%f_canvasHolderJPanel%jm_getComponent_1(0)
            if (associated(j_component)) then
                call j_component%jm_repaint_0()
            end if
        end if
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_changeZoom_1(this, j_factor)
    class(WorkAreaJPanel), target :: this
    integer(4), value :: j_factor
    integer(4) :: j_size
    class(CanvasJPanel), pointer :: j_canvasJPanel
    integer(4) :: j_index
    class(Grid), pointer :: jtemp2
    class(Grid), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_canvasJPanelList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_canvasJPanel => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(j_index))
            jtemp3 => j_canvasJPanel%jm_getGrid_0()
            jtemp2 => j_canvasJPanel%jm_getGrid_0()
            call jtemp2%jm_setZoom_1((jtemp3%jm_getZoom_0() + j_factor))
            j_index = j_index + 1
        end do
  end subroutine

  recursive function WorkAreaJPanel_jm_getCurrentFrame_0(this) result(jresult)
    class(WorkAreaJPanel), target :: this
    class(CanvasJPanel), pointer :: jresult
        jresult => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(this%f_selectedFrame))
        return
  end function

  recursive subroutine WorkAreaJPanel_jm_initDuplicate_1(this, j_newCanvasJPanel)
    class(WorkAreaJPanel), target :: this
    class(CanvasJPanel), target, optional :: j_newCanvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_newCanvasJPanel)) then
            jdiscardBoolean = this%f_canvasJPanelList%jm_add_1(j_newCanvasJPanel)
            call this%jm_select_1((this%f_canvasJPanelList%jm_size_0() - 1))
        end if
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_duplicate_1(this, j_treeNode)
    class(WorkAreaJPanel), target :: this
    class(MutableTreeNode), target, optional :: j_treeNode
    class(HashMap), pointer :: j_canvasJPanelHashMap
    integer(4) :: j_frameInteger
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanelHashMap => this%jm_getCanvasHashMap_0()
        if (j_canvasJPanelHashMap%jm_containsKey_1(j_treeNode)) then
            j_frameInteger = JR_unboxInt(j_canvasJPanelHashMap%jm_get_1(j_treeNode))
            j_canvasJPanel => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(int(j_frameInteger, 4)))
            call this%jm_initDuplicate_1(j_canvasJPanel%jm_duplicate_0())
        end if
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_autoRotate_2(this, j_increments, j_totalAngle)
    class(WorkAreaJPanel), target :: this
    integer(4), value :: j_increments
    integer(4), value :: j_totalAngle
    integer(4) :: j_incrementAngle
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(CanvasJPanel), pointer :: j_newCanvasJPanel
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_incrementAngle = ((j_totalAngle / j_increments))
        j_index = 1
        do while ((j_index < j_increments))
            j_canvasJPanel => CanvasJPanel_jcast(this%jm_getCurrentFrame_0())
            j_newCanvasJPanel => j_canvasJPanel%jm_duplicate_0()
            call j_newCanvasJPanel%jm_setAngle_1(real((j_incrementAngle * j_index), 8))
            call this%jm_initDuplicate_1(j_newCanvasJPanel)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_explodeAll_0(this)
    class(WorkAreaJPanel), target :: this
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanel => CanvasJPanel_jcast(this%jm_getCurrentFrame_0())
        call j_canvasJPanel%jm_explodeAll_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_autoExplode_2(this, j_numberOfFrames, j_explodeType)
    class(WorkAreaJPanel), target :: this
    integer(4), value :: j_numberOfFrames
    integer(4), value :: j_explodeType
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(CanvasJPanel), pointer :: j_newCanvasJPanel
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = 1
        do while ((j_index < j_numberOfFrames))
            j_canvasJPanel => CanvasJPanel_jcast(this%jm_getCurrentFrame_0())
            j_newCanvasJPanel => j_canvasJPanel%jm_duplicate_0()
            call j_newCanvasJPanel%jm_explode_2((j_index + 1), j_explodeType)
            call this%jm_initDuplicate_1(j_newCanvasJPanel)
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_autoMirror_0(this)
    class(WorkAreaJPanel), target :: this
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(CanvasJPanel), pointer :: j_newCanvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanel => CanvasJPanel_jcast(this%jm_getCurrentFrame_0())
        j_newCanvasJPanel => j_canvasJPanel%jm_duplicate_0()
        call j_newCanvasJPanel%jm_mirror_0()
        call this%jm_initDuplicate_1(j_newCanvasJPanel)
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_select_1(this, j_index)
    class(WorkAreaJPanel), target :: this
    integer(4), value :: j_index
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((j_index < this%f_canvasJPanelList%jm_size_0())) then
            j_canvasJPanel => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(j_index))
            if (associated(j_canvasJPanel)) then
                call this%f_canvasHolderJPanel%jm_removeAll_0()
                jdiscardBoolean = this%f_canvasHolderJPanel%jm_add_1(j_canvasJPanel)
                this%f_selectedFrame = j_index
                call j_canvasJPanel%jm_changed_0()
                call this%f_canvasHolderJPanel%jm_repaint_0()
                call j_canvasJPanel%jm_repaint_0()
            end if
        end if
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_select_1b(this, j_treeNode)
    class(WorkAreaJPanel), target :: this
    class(MutableTreeNode), target, optional :: j_treeNode
    class(HashMap), pointer :: j_canvasJPanelHashMap
    integer(4) :: j_frameInteger
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanelHashMap => this%jm_getCanvasHashMap_0()
        j_frameInteger = JR_unboxInt(j_canvasJPanelHashMap%jm_get_1(j_treeNode))
        if (.true.) then
            call this%jm_select_1(int(j_frameInteger, 4))
        end if
  end subroutine

  recursive function WorkAreaJPanel_jm_getDocument_0() result(jresult)
    class(Document), pointer :: jresult
        jresult => WorkAreaJPanel_jstatic_document()
        return
  end function

  recursive function WorkAreaJPanel_jm_toDocument_0(this) result(jresult)
    class(WorkAreaJPanel), target :: this
    class(Document), pointer :: jresult
    class(Node), pointer :: j_workAreaNode
    class(Node), pointer :: j_nameNode
    class(Node), pointer :: j_nameTextNode
    class(Node), pointer :: j_framesNode
    integer(4) :: j_size
    class(CanvasJPanel), pointer :: j_canvasJPanel
    integer(4) :: j_index
    class(DomHelper), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => DomHelper_jm_getInstance_0()
        call WorkAreaJPanel_jsetstatic_document(jtemp4%jm_createDocument_0())
        associate (jstaticref1 => WorkAreaJPanel_jstatic_document())
        j_workAreaNode => jstaticref1%jm_createElement_1(WorkAreaDom_jstatic_WORKAREA())
        end associate
        associate (jstaticref2 => WorkAreaJPanel_jstatic_document())
        j_nameNode => jstaticref2%jm_createElement_1(WorkAreaDom_jstatic_NAME())
        end associate
        associate (jstaticref3 => WorkAreaJPanel_jstatic_document())
        j_nameTextNode => jstaticref3%jm_createTextNode_1(this%f_name)
        end associate
        call j_nameNode%jm_appendChild_1(j_nameTextNode)
        associate (jstaticref4 => WorkAreaJPanel_jstatic_document())
        j_framesNode => jstaticref4%jm_createElement_1(WorkAreaDom_jstatic_FRAMES())
        end associate
        j_size = this%f_canvasJPanelList%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_canvasJPanel => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(j_index))
            call j_framesNode%jm_appendChild_1(j_canvasJPanel%jm_toDom_0())
            j_index = j_index + 1
        end do
        call j_workAreaNode%jm_appendChild_1(j_nameNode)
        call j_workAreaNode%jm_appendChild_1(j_framesNode)
        associate (jstaticref5 => WorkAreaJPanel_jstatic_document())
        call jstaticref5%jm_appendChild_1(j_workAreaNode)
        end associate
        jresult => WorkAreaJPanel_jstatic_document()
        return
  end function

  recursive subroutine WorkAreaJPanel_jm_initComponents_0(this)
    class(WorkAreaJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_innerJPanel => JPanel_jnew_0()
        call this%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        call this%f_innerJPanel%jm_addKeyListener_1(KeyAdapter_jnew_0())
        call this%jm_add_1(this%f_innerJPanel)
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_innerJPanelKeyReleased_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(KeyEvent), target, optional :: j_evt
    class(StatusFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StatusFactory_jm_getInstance_0()
        call jtemp5%jm_setStatus_1('Key Pressed1')
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_innerJPanelKeyPressed_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(KeyEvent), target, optional :: j_evt
    class(StatusFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StatusFactory_jm_getInstance_0()
        call jtemp6%jm_setStatus_1('Key Pressed2')
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_innerJPanelKeyTyped_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(KeyEvent), target, optional :: j_evt
    class(StatusFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => StatusFactory_jm_getInstance_0()
        call jtemp7%jm_setStatus_1('Key Pressed3')
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_keyPressed_1(this, j_keyEvent)
    class(WorkAreaJPanel), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    class(CanvasJPanel), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%jm_getCurrentFrame_0()
        call jtemp8%jm_keyPressed_1(j_keyEvent)
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_keyReleased_1(this, j_keyEvent)
    class(WorkAreaJPanel), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_keyTyped_1(this, j_keyEvent)
    class(WorkAreaJPanel), target :: this
    class(KeyEvent), target, optional :: j_keyEvent
    continue
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_delete_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(HashMap), pointer :: j_canvasJPanelHashMap
    integer(4) :: j_frameInt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanelHashMap => this%jm_getCanvasHashMap_0()
        if (j_canvasJPanelHashMap%jm_containsKey_1(j_evt%jm_getTreeNode_0())) then
            call this%f_canvasHolderJPanel%jm_removeAll_0()
            j_frameInt = JR_unboxInt(j_canvasJPanelHashMap%jm_get_1(j_evt%jm_getTreeNode_0()))
            jdiscardRef => this%f_canvasJPanelList%jm_remove_1(int(j_frameInt, 4))
            call this%jm_select_1(int(j_frameInt, 4))
        end if
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_duplicate_1b(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_duplicate_1(j_evt%jm_getTreeNode_0())
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_select_1c(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(StatusFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_select_1(j_evt%jm_getTreeNode_0())
        jtemp9 => StatusFactory_jm_getInstance_0()
        call jtemp9%jm_setStatus_1('Frame Selected')
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_rotate_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(HashMap), pointer :: j_canvasJPanelHashMap
    class(MutableTreeNode), pointer :: j_treeNode
    integer(4) :: j_frameInt
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(StatusFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanelHashMap => this%jm_getCanvasHashMap_0()
        j_treeNode => j_evt%jm_getTreeNode_0()
        j_frameInt = JR_unboxInt(j_canvasJPanelHashMap%jm_get_1(j_evt%jm_getTreeNode_0()))
        j_canvasJPanel => CanvasJPanel_jcast(this%f_canvasJPanelList%jm_get_1(int(j_frameInt, 4)))
        if (associated(j_canvasJPanel)) then
            call j_canvasJPanel%jm_addAngle_1(j_evt%jm_getAngle_0())
            call this%jm_select_1(int(j_frameInt, 4))
        end if
        jtemp10 => StatusFactory_jm_getInstance_0()
        call jtemp10%jm_setStatus_1('Canvas Rotated')
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_explode_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_explodeAll_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_autoExplode_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_autoExplode_2(10, 0)
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_center_0(this)
    class(WorkAreaJPanel), target :: this
    class(CanvasJPanel), pointer :: j_canvasJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasJPanel => CanvasJPanel_jcast(this%jm_getCurrentFrame_0())
        call j_canvasJPanel%jm_center_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_center_1(this, j_evt)
    class(WorkAreaJPanel), target :: this
    class(MyCanvasEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_center_0()
  end subroutine

  recursive subroutine WorkAreaJPanel_jm_run_0(this)
    class(WorkAreaJPanel), target :: this
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            do while (.true.)
                if (this%jm_isPlaying_0()) then
                    j_size = this%f_canvasJPanelList%jm_size_0()
                    j_index = 0
                    do while ((j_index < j_size))
                        if ((.not. this%jm_isPlaying_0())) then
                            exit
                        end if
                        call this%jm_select_1(j_index)
                        call Thread_jm_sleep_1(100)
                        j_index = j_index + 1
                    end do
                else
                    call Thread_jm_sleep_1(500)
                end if
                call Thread_jm_sleep_1(250)
            end do
  end subroutine
end module WorkAreaJPanel_m

