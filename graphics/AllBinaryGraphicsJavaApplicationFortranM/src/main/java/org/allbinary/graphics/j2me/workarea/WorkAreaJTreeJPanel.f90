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
module WorkAreaJTreeJPanel_m
  use JR_m
  use CanvasTreeLabel_m
  use MyCanvasEvent_m
  use MyCanvasEventService_m
  use MyCanvasEventSource_m
  use MyGraphicItemEvent_m
  use MyGraphicItemEventService_m
  use MyGraphicItemEventSource_m
  use LogUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use GridLayout_m
  use MouseAdapter_m
  use MouseEvent_m
  use JTree_m
  implicit none

  type, extends(JPanel) :: WorkAreaJTreeJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(DefaultMutableTreeNode), pointer :: f_rootTreeNode => null()
    class(JTree), pointer :: f_workAreaJTree => null()
    class(BasicArrayList), pointer :: f_highlightedBasicArrayList => null()
    class(JMenuItem), pointer :: f_copyJMenuItem => null()
    class(JMenuItem), pointer :: f_deleteJMenuItem => null()
    class(JPopupMenu), pointer :: f_itemJPopupMenu => null()
    class(JScrollPane), pointer :: f_itemJScrollPane1 => null()
    class(JMenuItem), pointer :: f_rotateJMenuItem => null()
    class(JPanel), pointer :: f_workAreaPropertiesJPanel => null()
  contains
    procedure :: jm_add_1 => WorkAreaJTreeJPanel_jm_add_1
    procedure :: jm_updateTree_0 => WorkAreaJTreeJPanel_jm_updateTree_0
    procedure :: jm_getNode_1 => WorkAreaJTreeJPanel_jm_getNode_1
    procedure :: jm_getNode_1b => WorkAreaJTreeJPanel_jm_getNode_1b
    procedure :: jm_deselectAll_0 => WorkAreaJTreeJPanel_jm_deselectAll_0
    procedure :: jm_selectGraphicItem_1 => WorkAreaJTreeJPanel_jm_selectGraphicItem_1
    procedure :: jm_removeGraphicItem_1 => WorkAreaJTreeJPanel_jm_removeGraphicItem_1
    procedure :: jm_removeCanvas_1 => WorkAreaJTreeJPanel_jm_removeCanvas_1
    procedure :: jm_remove_1 => WorkAreaJTreeJPanel_jm_remove_1
    procedure :: jm_copy_0 => WorkAreaJTreeJPanel_jm_copy_0
    procedure :: jm_copy_1 => WorkAreaJTreeJPanel_jm_copy_1
    procedure :: jm_rotate_2 => WorkAreaJTreeJPanel_jm_rotate_2
    procedure :: jm_getRootTreeNode_0 => WorkAreaJTreeJPanel_jm_getRootTreeNode_0
    procedure :: jm_expand_0 => WorkAreaJTreeJPanel_jm_expand_0
    procedure :: jm_expand_1 => WorkAreaJTreeJPanel_jm_expand_1
    procedure :: jm_initComponents_0 => WorkAreaJTreeJPanel_jm_initComponents_0
    procedure :: jm_rotateJMenuItemMousePressed_1 => WorkAreaJTreeJPanel_jm_rotateJMenuItemMousePressed_1
    procedure :: jm_workAreaJTreeMousePressed_1 => WorkAreaJTreeJPanel_jm_workAreaJTreeMousePressed_1
    procedure :: jm_itemJPopupMenuPopupMenuWillBecomeInvisible_1 => WorkAreaJTreeJPanel_jm_itemJPopupMenuPopupMenuWillBeco_b3c81c30
    procedure :: jm_itemJPopupMenuPopupMenuWillBecomeVisible_1 => WorkAreaJTreeJPanel_jm_itemJPopupMenuPopupMenuWillBeco_9760fff5
    procedure :: jm_copyJMenuItemMousePressed_1 => WorkAreaJTreeJPanel_jm_copyJMenuItemMousePressed_1
    procedure :: jm_deleteJMenuItemMousePressed_1 => WorkAreaJTreeJPanel_jm_deleteJMenuItemMousePressed_1
    procedure :: jm_workAreaPropertiesJPanelMousePressed_1 => WorkAreaJTreeJPanel_jm_workAreaPropertiesJPanelMousePressed_1
  end type


contains

  function WorkAreaJTreeJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkAreaJTreeJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkAreaJTreeJPanel)
      jresult => object
    end select
  end function

  recursive function WorkAreaJTreeJPanel_jnew_1(j_workAreaName) result(this)
    character(len=*), intent(in) :: j_workAreaName
    class(WorkAreaJTreeJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'WorkAreaJTreeJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        this%f_rootTreeNode => DefaultMutableTreeNode_jnew_1(j_workAreaName)
        call this%f_workAreaPropertiesJPanel%jm_removeAll_0()
        call this%jm_updateTree_0()
        this%f_highlightedBasicArrayList => BasicArrayListD_jnew_0()
  end function

  recursive subroutine WorkAreaJTreeJPanel_jm_add_1(this, j_treeNode)
    class(WorkAreaJTreeJPanel), target :: this
    class(MutableTreeNode), target, optional :: j_treeNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_rootTreeNode%jm_add_1(j_treeNode)
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_updateTree_0(this)
    class(WorkAreaJTreeJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_workAreaJTree => JTree_jnew_1(this%f_rootTreeNode)
        call this%f_workAreaJTree%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%f_workAreaPropertiesJPanel%jm_removeAll_0()
        jdiscardBoolean = this%f_workAreaPropertiesJPanel%jm_add_1(this%f_workAreaJTree)
  end subroutine

  recursive function WorkAreaJTreeJPanel_jm_getNode_1(this, j_treePathArray) result(jresult)
    class(WorkAreaJTreeJPanel), target :: this
    type(JRef) :: j_treePathArray(:)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_basicArrayList
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_basicArrayList => BasicArrayListD_jnew_0()
        if (.true.) then
            j_index = 0
            do while ((j_index < size(j_treePathArray, 1)))
                jdiscardBoolean = j_basicArrayList%jm_add_1(this%jm_getNode_1(TreePath_jcast(j_treePathArray((j_index) + 1)%v)))
                j_index = j_index + 1
            end do
        end if
        jresult => j_basicArrayList
        return
  end function

  recursive function WorkAreaJTreeJPanel_jm_getNode_1b(this, j_treePath) result(jresult)
    class(WorkAreaJTreeJPanel), target :: this
    class(TreePath), target, optional :: j_treePath
    class(DefaultMutableTreeNode), pointer :: jresult
    type(JRef), allocatable :: j_obj(:)
    class(DefaultMutableTreeNode), pointer :: j_node
        if (present(j_treePath)) then
            j_obj = j_treePath%jm_getPath_0()
            if (allocated(j_obj)) then
                j_node => DefaultMutableTreeNode_jcast(j_obj(((size(j_obj, 1) - 1)) + 1)%v)
                jresult => j_node
                return
            end if
        end if
        jresult => null()
        return
  end function

  recursive subroutine WorkAreaJTreeJPanel_jm_deselectAll_0(this)
    class(WorkAreaJTreeJPanel), target :: this
    integer(4) :: j_size
    class(DefaultMutableTreeNode), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_highlightedBasicArrayList%jm_size_0()
        call this%f_logUtil%jm_putF_3(('size: ' // JR_intString(j_size)), this, 'deselectAll')
        j_index = 0
        do while ((j_index < j_size))
            j_node => DefaultMutableTreeNode_jcast(this%f_highlightedBasicArrayList%jm_get_1(j_index))
            call MyGraphicItemEventService_jm_fire_1(MyGraphicItemEvent_jnew_1(MyGraphicItemEventSource_jnew_2(MyGraphicItemEventService_jstatic_DESELECT(), j_node)))
            j_index = j_index + 1
        end do
        call this%f_highlightedBasicArrayList%jm_clear_0()
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_selectGraphicItem_1(this, j_node)
    class(WorkAreaJTreeJPanel), target :: this
    class(DefaultMutableTreeNode), target, optional :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_highlightedBasicArrayList%jm_add_1(j_node)
        call MyGraphicItemEventService_jm_fire_1(MyGraphicItemEvent_jnew_1(MyGraphicItemEventSource_jnew_2(MyGraphicItemEventService_jstatic_SELECT(), j_node)))
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_removeGraphicItem_1(this, j_node)
    class(WorkAreaJTreeJPanel), target :: this
    class(DefaultMutableTreeNode), target, optional :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call MyGraphicItemEventService_jm_fire_1(MyGraphicItemEvent_jnew_1(MyGraphicItemEventSource_jnew_2(MyGraphicItemEventService_jstatic_DELETE(), j_node)))
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_removeCanvas_1(this, j_node)
    class(WorkAreaJTreeJPanel), target :: this
    class(DefaultMutableTreeNode), target, optional :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_2(MyCanvasEventService_jstatic_DELETE(), j_node)))
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_remove_1(this, j_treePath)
    class(WorkAreaJTreeJPanel), target :: this
    class(TreePath), target, optional :: j_treePath
    class(DefaultMutableTreeNode), pointer :: j_node
    class(DefaultMutableTreeNode), pointer :: j_parent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%jm_getNode_1b(j_treePath)
        if (associated(j_node)) then
            if ((JR_className(j_node%jm_getUserObject_0()) == 'CanvasTreeLabel')) then
                call this%jm_removeCanvas_1(j_node)
            else
                call this%jm_removeGraphicItem_1(j_node)
            end if
        end if
        j_parent => DefaultMutableTreeNode_jcast(j_node%jm_getParent_0())
        jdiscardRef => j_parent%jm_remove_1(j_node)
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_copy_0(this)
    class(WorkAreaJTreeJPanel), target :: this
    class(TreePath), pointer :: j_treePath
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_treePath => this%f_workAreaJTree%jm_getSelectionPath_0()
        call this%jm_copy_1(j_treePath)
        call this%jm_updateTree_0()
        call this%jm_expand_0()
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_copy_1(this, j_treePath)
    class(WorkAreaJTreeJPanel), target :: this
    class(TreePath), target, optional :: j_treePath
    class(DefaultMutableTreeNode), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%jm_getNode_1b(j_treePath)
        if (associated(j_node)) then
            if ((JR_className(j_node%jm_getUserObject_0()) == 'CanvasTreeLabel')) then
                call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_2(MyCanvasEventService_jstatic_DUPLICATE(), j_node)))
            else
                call MyGraphicItemEventService_jm_fire_1(MyGraphicItemEvent_jnew_1(MyGraphicItemEventSource_jnew_2(MyGraphicItemEventService_jstatic_DUPLICATE(), j_node)))
            end if
        end if
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_rotate_2(this, j_treePath, j_angle)
    class(WorkAreaJTreeJPanel), target :: this
    class(TreePath), target, optional :: j_treePath
    real(8), value :: j_angle
    class(DefaultMutableTreeNode), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%jm_getNode_1b(j_treePath)
        if (associated(j_node)) then
            if ((JR_className(j_node%jm_getUserObject_0()) == 'CanvasTreeLabel')) then
                call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_3(MyCanvasEventService_jstatic_ROTATE(), j_angle, j_node)))
            else
                call MyGraphicItemEventService_jm_fire_1(MyGraphicItemEvent_jnew_1(MyGraphicItemEventSource_jnew_3(MyGraphicItemEventService_jstatic_ROTATE(), j_angle, j_node)))
            end if
        end if
  end subroutine

  recursive function WorkAreaJTreeJPanel_jm_getRootTreeNode_0(this) result(jresult)
    class(WorkAreaJTreeJPanel), target :: this
    class(MutableTreeNode), pointer :: jresult
        jresult => this%f_rootTreeNode
        return
  end function

  recursive subroutine WorkAreaJTreeJPanel_jm_expand_0(this)
    class(WorkAreaJTreeJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_workAreaJTree%jm_expandRow_1(0)
        call this%f_workAreaJTree%jm_expandRow_1(1)
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_expand_1(this, j_treePath)
    class(WorkAreaJTreeJPanel), target :: this
    class(TreePath), target, optional :: j_treePath
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_workAreaJTree%jm_expandPath_1(j_treePath)
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_initComponents_0(this)
    class(WorkAreaJTreeJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_itemJPopupMenu => JPopupMenu_jnew_0()
        this%f_deleteJMenuItem => JMenuItem_jnew_0()
        this%f_copyJMenuItem => JMenuItem_jnew_0()
        this%f_rotateJMenuItem => JMenuItem_jnew_0()
        this%f_itemJScrollPane1 => JScrollPane_jnew_0()
        this%f_workAreaPropertiesJPanel => JPanel_jnew_0()
        call this%f_itemJPopupMenu%jm_addPopupMenuListener_1(PopupMenuListener_jnew_0())
        call this%f_deleteJMenuItem%jm_setText_1('Delete')
        call this%f_deleteJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_itemJPopupMenu%jm_add_1(this%f_deleteJMenuItem)
        call this%f_copyJMenuItem%jm_setText_1('Copy')
        call this%f_copyJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_itemJPopupMenu%jm_add_1(this%f_copyJMenuItem)
        call this%f_rotateJMenuItem%jm_setText_1('Rotate 45*')
        call this%f_rotateJMenuItem%jm_addMouseListener_1(MouseAdapter_jnew_0())
        jdiscardBoolean = this%f_itemJPopupMenu%jm_add_1(this%f_rotateJMenuItem)
        call this%jm_setLayout_1(GridLayout_jnew_2(1, 1))
        call this%f_workAreaPropertiesJPanel%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%f_workAreaPropertiesJPanel%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%f_itemJScrollPane1%jm_setViewportView_1(this%f_workAreaPropertiesJPanel)
        call this%jm_add_1(this%f_itemJScrollPane1)
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_rotateJMenuItemMousePressed_1(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(TreePath), pointer :: j_treePath
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_treePath => this%f_workAreaJTree%jm_getSelectionPath_0()
            call this%jm_rotate_2(j_treePath, 45)
            call this%jm_updateTree_0()
            call this%jm_expand_0()
            call this%jm_repaint_0()
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_workAreaJTreeMousePressed_1(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_selectedTreePathArray(:)
    class(BasicArrayList), pointer :: j_list
    class(DefaultMutableTreeNode), pointer :: j_defaultMutableTreeNode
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
            j_selectedTreePathArray = this%f_workAreaJTree%jm_getSelectionPaths_0()
            j_list => this%jm_getNode_1(j_selectedTreePathArray)
            if ((j_list%jm_size_0() > 0)) then
                if (((iand(j_evt%jm_getModifiers_0(), j_evt%f_BUTTON3_MASK)) == j_evt%f_BUTTON3_MASK)) then
                    j_index = 0
                    do while ((j_index < size(j_selectedTreePathArray, 1)))
                        j_defaultMutableTreeNode => DefaultMutableTreeNode_jcast(j_list%jm_get_1(j_index))
                        if ((JR_className(j_defaultMutableTreeNode%jm_getUserObject_0()) == 'CanvasTreeLabel')) then
                            call this%f_itemJPopupMenu%jm_show_3(this, j_evt%jm_getX_0(), j_evt%jm_getY_0())
                        else
                            call this%f_itemJPopupMenu%jm_show_3(this, j_evt%jm_getX_0(), j_evt%jm_getY_0())
                        end if
                        j_index = j_index + 1
                    end do
                end if
                if (((iand(j_evt%jm_getModifiers_0(), j_evt%f_BUTTON1_MASK)) == j_evt%f_BUTTON1_MASK)) then
                    call this%jm_deselectAll_0()
                    j_index = 0
                    do while ((j_index < size(j_selectedTreePathArray, 1)))
                        j_defaultMutableTreeNode => DefaultMutableTreeNode_jcast(j_list%jm_get_1(j_index))
                        if ((JR_className(j_defaultMutableTreeNode%jm_getUserObject_0()) == 'CanvasTreeLabel')) then
                            call MyCanvasEventService_jm_fire_1(MyCanvasEvent_jnew_1(MyCanvasEventSource_jnew_2(MyCanvasEventService_jstatic_SELECT(), j_defaultMutableTreeNode)))
                        else
                            call this%jm_selectGraphicItem_1(j_defaultMutableTreeNode)
                        end if
                        j_index = j_index + 1
                    end do
                end if
            end if
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_itemJPopupMenuPopupMenuWillBeco_b3c81c30(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(PopupMenuEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_itemJPopupMenuPopupMenuWillBeco_9760fff5(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(PopupMenuEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_copyJMenuItemMousePressed_1(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_copy_0()
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_deleteJMenuItemMousePressed_1(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_selectedTreePathArray(:)
    class(TreePath), pointer :: j_treePath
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
            j_selectedTreePathArray = this%f_workAreaJTree%jm_getSelectionPaths_0()
            j_index = 0
            do while ((j_index < size(j_selectedTreePathArray, 1)))
                j_treePath => TreePath_jcast(j_selectedTreePathArray((j_index) + 1)%v)
                call this%jm_remove_1(j_treePath)
                call this%jm_updateTree_0()
                call this%jm_expand_0()
                call this%jm_repaint_0()
                j_index = j_index + 1
            end do
  end subroutine

  recursive subroutine WorkAreaJTreeJPanel_jm_workAreaPropertiesJPanelMousePressed_1(this, j_evt)
    class(WorkAreaJTreeJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    continue
  end subroutine
end module WorkAreaJTreeJPanel_m

function WorkAreaJTreeJPanel_jnew_1_jext(p1) result(this)
  use WorkAreaJTreeJPanel_m, only: JObject, WorkAreaJTreeJPanel_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => WorkAreaJTreeJPanel_jnew_1(p1)
end function

