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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
module GenericProfileActionScriptJPanel_m
  use JR_m
  use MouseEvent_m
  use JTreeInterface_m
  use CustomTreeNodeInterface_m
  use LogUtil_m
  use CommonStrings_m
  use Dimension_m
  use GridLayout_m
  use MouseAdapter_m
  use GenericProfileActionScript_m
  use JPopupMenu_m
  use JComponent_m
  implicit none

  type, extends(JPanel) :: GenericProfileActionScriptJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(DefaultMutableTreeNode), pointer :: f_defaultMutableTreeNode => null()
    class(GenericProfileActionScript), pointer :: f_genericProfileActionScript => null()
    class(JTree), pointer :: f_actionScriptJTree => null()
    class(JScrollPane), pointer :: f_jScrollPane1 => null()
  contains
    procedure :: jm_updateJTree_0 => GenericProfileActionScriptJPanel_jm_updateJTree_0
    procedure :: jm_getGenericProfileActionScript_0 => GenericProfileActionScriptJPanel_jm_getGenericProfileA_f71cca30
    procedure :: jm_setGenericProfileActionScript_1 => GenericProfileActionScriptJPanel_jm_setGenericProfileA_f2062d3d
    procedure :: jm_getActionScriptJTree_0 => GenericProfileActionScriptJPanel_jm_getActionScriptJTree_0
    procedure :: jm_setActionScriptJTree_1 => GenericProfileActionScriptJPanel_jm_setActionScriptJTree_1
    procedure :: jm_initComponents_0 => GenericProfileActionScriptJPanel_jm_initComponents_0
    procedure :: jm_actionScriptJTreeMouseReleased_1 => GenericProfileActionScriptJPanel_jm_actionScriptJTreeM_b3224db7
    procedure :: jm_actionScriptJTreeMouseClicked_1 => GenericProfileActionScriptJPanel_jm_actionScriptJTreeM_59cac911
  end type

  ! GenericProfileActionScriptJPanel used as a JTreeInterface
  type, extends(JTreeInterface) :: GenericProfileActionScriptJPanel_jas_JTreeInterface
    class(GenericProfileActionScriptJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_updateJTree_0 => GenericProfileActionScriptJPanel_jas_JTreeInterface_jm_9e4f852d
    procedure :: jm_getActionScriptJTree_0 => GenericProfileActionScriptJPanel_jas_JTreeInterface_jm_5ed50b05
  end type


contains

  function GenericProfileActionScriptJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionScriptJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionScriptJPanel)
      jresult => object
    class is (GenericProfileActionScriptJPanel_jas_JTreeInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericProfileActionScriptJPanel_jas_JTreeInterface_jnew(object) result(jresult)
    class(GenericProfileActionScriptJPanel), target :: object
    class(GenericProfileActionScriptJPanel_jas_JTreeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericProfileActionScriptJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine GenericProfileActionScriptJPanel_jas_JTreeInterface_jm_9e4f852d(this)
    class(GenericProfileActionScriptJPanel_jas_JTreeInterface), target :: this
    call this%jtarget%jm_updateJTree_0()
  end subroutine

  recursive function GenericProfileActionScriptJPanel_jas_JTreeInterface_jm_5ed50b05(this) result(jresult)
    class(GenericProfileActionScriptJPanel_jas_JTreeInterface), target :: this
    class(JTree), pointer :: jresult
    jresult => this%jtarget%jm_getActionScriptJTree_0()
  end function

  recursive function GenericProfileActionScriptJPanel_jnew_0() result(this)
    class(GenericProfileActionScriptJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActionScriptJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_defaultMutableTreeNode => DefaultMutableTreeNode_jnew_1('Root')
    
    
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_initComponents_0()
  end function

  recursive subroutine GenericProfileActionScriptJPanel_jm_updateJTree_0(this)
    class(GenericProfileActionScriptJPanel), target :: this
    class(DefaultTreeModel), pointer :: j_defaultTreeModel
    class(JTree), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_defaultTreeModel => DefaultTreeModel_jnew_1(this%jm_getGenericProfileActionScript_0())
        jtemp1 => this%jm_getActionScriptJTree_0()
        call jtemp1%jm_setModel_1(j_defaultTreeModel)
        call this%jm_repaint_0()
        call this%f_logUtil%jm_putF_3('Updated UI', this, 'updateJTree')
  end subroutine

  recursive function GenericProfileActionScriptJPanel_jm_getGenericProfileA_f71cca30(this) result(jresult)
    class(GenericProfileActionScriptJPanel), target :: this
    class(GenericProfileActionScript), pointer :: jresult
        jresult => this%f_genericProfileActionScript
        return
  end function

  recursive subroutine GenericProfileActionScriptJPanel_jm_setGenericProfileA_f2062d3d(this, j_genericProfileActionScript)
    class(GenericProfileActionScriptJPanel), target :: this
    class(GenericProfileActionScript), target, optional :: j_genericProfileActionScript
        this%f_genericProfileActionScript => j_genericProfileActionScript
  end subroutine

  recursive function GenericProfileActionScriptJPanel_jm_getActionScriptJTree_0(this) result(jresult)
    class(GenericProfileActionScriptJPanel), target :: this
    class(JTree), pointer :: jresult
        jresult => this%f_actionScriptJTree
        return
  end function

  recursive subroutine GenericProfileActionScriptJPanel_jm_setActionScriptJTree_1(this, j_actionScriptJTree)
    class(GenericProfileActionScriptJPanel), target :: this
    class(JTree), target, optional :: j_actionScriptJTree
        this%f_actionScriptJTree => j_actionScriptJTree
  end subroutine

  recursive subroutine GenericProfileActionScriptJPanel_jm_initComponents_0(this)
    class(GenericProfileActionScriptJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jScrollPane1 => JScrollPane_jnew_0()
        this%f_actionScriptJTree => JTree_jnew_0()
        call this%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%f_actionScriptJTree%jm_setPreferredSize_1(Dimension_jnew_2(500, 500))
        call this%f_actionScriptJTree%jm_addMouseListener_1(MouseAdapter_jnew_0())
        call this%f_jScrollPane1%jm_setViewportView_1(this%f_actionScriptJTree)
        call this%jm_add_1(this%f_jScrollPane1)
  end subroutine

  recursive subroutine GenericProfileActionScriptJPanel_jm_actionScriptJTreeM_b3224db7(this, j_evt)
    class(GenericProfileActionScriptJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    integer(4) :: j_button
    class(TreePath), pointer :: j_treePath
    class(JObject), pointer :: j_anyType
    class(CustomTreeNodeInterface), pointer :: j_customTreeNodeInterface
    class(JPopupMenu), pointer :: j_jPopupMenu
    class(JTree), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_button = j_evt%jm_getButton_0()
        if ((j_button == MouseEvent_jstatic_BUTTON3())) then
            jtemp2 => this%jm_getActionScriptJTree_0()
            j_treePath => jtemp2%jm_getSelectionPath_0()
            if (associated(j_treePath)) then
                j_anyType => j_treePath%jm_getLastPathComponent_0()
                if ((JR_className(j_anyType) == 'CustomTreeNodeInterface')) then
                    j_customTreeNodeInterface => CustomTreeNodeInterface_jcast(j_anyType)
                    j_jPopupMenu => j_customTreeNodeInterface%jm_getJPopupMenu_0()
                    call j_jPopupMenu%jm_show_3(JComponent_jcast(j_evt%jm_getSource_0()), j_evt%jm_getX_0(), j_evt%jm_getY_0())
                end if
            end if
        end if
  end subroutine

  recursive subroutine GenericProfileActionScriptJPanel_jm_actionScriptJTreeM_59cac911(this, j_evt)
    class(GenericProfileActionScriptJPanel), target :: this
    class(MouseEvent), target, optional :: j_evt
    continue
  end subroutine
end module GenericProfileActionScriptJPanel_m

function GenericProfileActionScriptJPanel_jnew_0_jext() result(this)
  use GenericProfileActionScriptJPanel_m, only: JObject, GenericProfileActionScriptJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericProfileActionScriptJPanel_jnew_0()
end function

