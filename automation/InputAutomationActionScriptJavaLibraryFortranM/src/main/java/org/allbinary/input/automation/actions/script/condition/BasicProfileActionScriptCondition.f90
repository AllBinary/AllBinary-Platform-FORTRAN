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
module BasicProfileActionScriptCondition_m
  use JR_m
  use ActionEvent_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use JTreeInterfaceFactory_m
  use ProfileActionScriptItem_m
  use ProfileActionScriptNodeInterface_m
  use ProfileActionScriptProcessorInterface_m
  use GenericProfileActionScriptInputData_m
  use KeyboardActionScriptInput_m
  use MouseActionScriptInput_m
  use ProfileActionScriptInputFactory_m
  use GenericProfileActionScriptOutputData_m
  use ImageActionScriptOutput_m
  use ProfileActionScriptOutputFactory_m
  use LogUtil_m
  use StringMaker_m
  use Document_m
  use Node_m
  use NodeList_m
  use Long_m
  use ProfileActionScriptConditionInterface_m
  use GenericProfileActionScriptConditionData_m
  use ProfileActionScriptConditionFactory_m
  use JMenu_m
  use JMenuItem_m
  use JTreeInterface_m
  implicit none
  interface
    function TimeIntervalActionScriptCondition_jnew_0_jext() result(this)
      import :: JObject
      class(JObject), pointer :: this
    end function
  end interface
  interface
    function AlwaysActionScriptCondition_jnew_0_jext() result(this)
      import :: JObject
      class(JObject), pointer :: this
    end function
  end interface
  interface
    function ColorAtActionScriptCondition_jnew_0_jext() result(this)
      import :: JObject
      class(JObject), pointer :: this
    end function
  end interface

  type, extends(ProfileActionScriptItem) :: BasicProfileActionScriptCondition
    class(BasicArrayList), pointer :: f_profileActionProcessorInterfaceVector => null()
    class(BasicArrayList), pointer :: f_profileActionConditionInterfaceVector => null()
  contains
    procedure :: jm_addProcessorNodes_1 => BasicProfileActionScriptCondition_jm_addProcessorNodes_1
    procedure :: jm_init_0 => BasicProfileActionScriptCondition_jm_init_0
    procedure :: jm_getConditionJPopupMenu_0 => BasicProfileActionScriptCondition_jm_getConditionJPopupMenu_0
    procedure :: jm_getInputJPopupMenu_0 => BasicProfileActionScriptCondition_jm_getInputJPopupMenu_0
    procedure :: jm_getOutputJPopupMenu_0 => BasicProfileActionScriptCondition_jm_getOutputJPopupMenu_0
    procedure :: jm_addProcessor_1 => BasicProfileActionScriptCondition_jm_addProcessor_1
    procedure :: jm_removeProcessor_1 => BasicProfileActionScriptCondition_jm_removeProcessor_1
    procedure :: jm_removeCondition_1 => BasicProfileActionScriptCondition_jm_removeCondition_1
    procedure :: jm_addCondition_1 => BasicProfileActionScriptCondition_jm_addCondition_1
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptCondition_jm_toXmlNode_1
    procedure :: jm_getProfileActionConditionInterfaceVector_0 => BasicProfileActionScriptCondition_jm_getProfileActionC_f27eadd7
    procedure :: jm_setProfileActionConditionInterfaceVector_1 => BasicProfileActionScriptCondition_jm_setProfileActionC_4b3d2b4c
    procedure :: jm_actionPerformed_1 => BasicProfileActionScriptCondition_jm_actionPerformed_1
    procedure :: jm_getProfileActionProcessorInterfaceVector_0 => BasicProfileActionScriptCondition_jm_getProfileActionP_40d2cb40
    procedure :: jm_setProfileActionProcessorInterfaceVector_1 => BasicProfileActionScriptCondition_jm_setProfileActionP_999148b5
    procedure :: jm_updateTree_0 => BasicProfileActionScriptCondition_jm_updateTree_0
    procedure :: jm_shouldProcess_1 => BasicProfileActionScriptCondition_jm_shouldProcess_1
    procedure :: jm_process_1 => BasicProfileActionScriptCondition_jm_process_1
  end type

  ! BasicProfileActionScriptCondition used as a ProfileActionScriptConditionInterface
  type, extends(ProfileActionScriptConditionInterface) :: BasicProfileActionScriptCondition_jas_ProfileActionScr_04b06b25
    class(BasicProfileActionScriptCondition), pointer :: jtarget => null()
  contains
    procedure :: jm_addProcessor_1 => BasicProfileActionScriptCondition_jas_ProfileActionScr_16513445
    procedure :: jm_removeProcessor_1 => BasicProfileActionScriptCondition_jas_ProfileActionScr_bde4457e
    procedure :: jm_shouldProcess_1 => BasicProfileActionScriptCondition_jas_ProfileActionScr_426c824c
  end type


contains

  function BasicProfileActionScriptCondition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptCondition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptCondition)
      jresult => object
    class is (BasicProfileActionScriptCondition_jas_ProfileActionScr_04b06b25)
      jresult => object%jtarget
    end select
  end function

  function BasicProfileActionScriptCondition_jas_ProfileActionScr_446a55d0(object) result(jresult)
    class(BasicProfileActionScriptCondition), target :: object
    class(BasicProfileActionScriptCondition_jas_ProfileActionScr_04b06b25), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicProfileActionScriptCondition'
    jresult%jtarget => object
  end function

  recursive subroutine BasicProfileActionScriptCondition_jas_ProfileActionScr_16513445(this, j_profileActionProcessorInterface)
    class(BasicProfileActionScriptCondition_jas_ProfileActionScr_04b06b25), target :: this
    class(ProfileActionScriptProcessorInterface), target, optional :: j_profileActionProcessorInterface
    call this%jtarget%jm_addProcessor_1(j_profileActionProcessorInterface)
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jas_ProfileActionScr_bde4457e(this, j_profileActionProcessorInterface)
    class(BasicProfileActionScriptCondition_jas_ProfileActionScr_04b06b25), target :: this
    class(ProfileActionScriptProcessorInterface), target, optional :: j_profileActionProcessorInterface
    call this%jtarget%jm_removeProcessor_1(j_profileActionProcessorInterface)
  end subroutine

  recursive function BasicProfileActionScriptCondition_jas_ProfileActionScr_426c824c(this, j_frame) result(jresult)
    class(BasicProfileActionScriptCondition_jas_ProfileActionScr_04b06b25), target :: this
    integer(8), value :: j_frame
    logical :: jresult
    jresult = this%jtarget%jm_shouldProcess_1(j_frame)
  end function

  recursive function BasicProfileActionScriptCondition_jnew_2(j_label, j_node) result(this)
    character(len=*), intent(in) :: j_label
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptCondition), pointer :: this
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_actionItemNode
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicProfileActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_init_0()
        j_nodeList => j_node%jm_getChildNodes_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_actionItemNode => j_nodeList%jm_item_1(j_index)
            if ((j_actionItemNode%jm_getNodeType_0() == Node_jstatic_ELEMENT_NODE())) then
                jtemp1 => j_actionItemNode%jm_getNodeName_0()
                if ((jtemp1%jm_compareTo_1(GenericProfileActionScriptConditionData_jstatic_NAME()) == 0)) then
                    call this%jm_addCondition_1(ProfileActionScriptConditionFactory_jm_getInstance_1(j_actionItemNode))
                else
                    jtemp2 => j_actionItemNode%jm_getNodeName_0()
                if ((jtemp2%jm_compareTo_1(GenericProfileActionScriptInputData_jstatic_NAME()) == 0)) then
                    call this%jm_addProcessor_1(ProfileActionScriptInputFactory_jm_getInstance_1(j_actionItemNode))
                else
                    jtemp3 => j_actionItemNode%jm_getNodeName_0()
                if ((jtemp3%jm_compareTo_1(GenericProfileActionScriptOutputData_jstatic_NAME()) == 0)) then
                    call this%jm_addProcessor_1(ProfileActionScriptOutputFactory_jm_getInstance_1(j_actionItemNode))
                end if
                end if
                end if
            end if
            j_index = j_index + 1
        end do
  end function

  recursive function BasicProfileActionScriptCondition_jnew_1(j_label) result(this)
    character(len=*), intent(in) :: j_label
    class(BasicProfileActionScriptCondition), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicProfileActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_init_0()
  end function

  recursive subroutine BasicProfileActionScriptCondition_jm_addProcessorNodes_1(this, j_node)
    class(BasicProfileActionScriptCondition), target :: this
    class(Node), target, optional :: j_node
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_processorActionItemNode
    integer(4) :: j_index
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_nodeList => j_node%jm_getChildNodes_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_processorActionItemNode => j_nodeList%jm_item_1(j_index)
            jtemp4 => j_processorActionItemNode%jm_getNodeName_0()
            if ((jtemp4%jm_compareTo_1(GenericProfileActionScriptInputData_jstatic_NAME()) == 0)) then
                call this%jm_addProcessor_1(ProfileActionScriptInputFactory_jm_getInstance_1(j_processorActionItemNode))
            else
                jtemp5 => j_processorActionItemNode%jm_getNodeName_0()
            if ((jtemp5%jm_compareTo_1(GenericProfileActionScriptOutputData_jstatic_NAME()) == 0)) then
                call this%jm_addProcessor_1(ProfileActionScriptOutputFactory_jm_getInstance_1(j_processorActionItemNode))
            end if
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jm_init_0(this)
    class(BasicProfileActionScriptCondition), target :: this
    class(JPopupMenu), pointer :: jtemp6
    class(JPopupMenu), pointer :: jtemp7
    class(JPopupMenu), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setProfileActionProcessorInterfaceVector_1(BasicArrayListD_jnew_0())
        call this%jm_setProfileActionConditionInterfaceVector_1(BasicArrayListD_jnew_0())
        jtemp6 => this%jm_getJPopupMenu_0()
        jdiscardBoolean = jtemp6%jm_add_1(this%jm_getConditionJPopupMenu_0())
        jtemp7 => this%jm_getJPopupMenu_0()
        jdiscardBoolean = jtemp7%jm_add_1(this%jm_getInputJPopupMenu_0())
        jtemp8 => this%jm_getJPopupMenu_0()
        jdiscardBoolean = jtemp8%jm_add_1(this%jm_getOutputJPopupMenu_0())
  end subroutine

  recursive function BasicProfileActionScriptCondition_jm_getConditionJPopupMenu_0(this) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    class(JMenu), pointer :: jresult
    class(JMenu), pointer :: j_jMenu
    class(JMenuItem), pointer :: j_jMenuItemColorAt
    class(JMenuItem), pointer :: j_jMenuItemAlways
    class(JMenuItem), pointer :: j_jMenuItemTimeInterval
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_jMenu => JMenu_jnew_1(ProfileActionScriptItem_jstatic_NEW_CONDITION())
        j_jMenuItemColorAt => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_COLOR_AT())
        j_jMenuItemAlways => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_ALWAYS())
        j_jMenuItemTimeInterval => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_TIME_INTERVAL())
        call j_jMenuItemColorAt%jm_addActionListener_1(this)
        call j_jMenuItemAlways%jm_addActionListener_1(this)
        call j_jMenuItemTimeInterval%jm_addActionListener_1(this)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemColorAt)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemAlways)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemTimeInterval)
        jresult => j_jMenu
        return
  end function

  recursive function BasicProfileActionScriptCondition_jm_getInputJPopupMenu_0(this) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    class(JMenu), pointer :: jresult
    class(JMenu), pointer :: j_jMenu
    class(JMenuItem), pointer :: j_jMenuItemKey
    class(JMenuItem), pointer :: j_jMenuItemMouse
    class(JMenuItem), pointer :: j_jMenuItemJoystick
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_jMenu => JMenu_jnew_1(ProfileActionScriptItem_jstatic_NEW_INPUT())
        j_jMenuItemKey => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_KEY_INPUT())
        j_jMenuItemMouse => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_MOUSE_INPUT())
        j_jMenuItemJoystick => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_JOYSTICK_INPUT())
        call j_jMenuItemKey%jm_addActionListener_1(this)
        call j_jMenuItemMouse%jm_addActionListener_1(this)
        call j_jMenuItemJoystick%jm_addActionListener_1(this)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemKey)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemMouse)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemJoystick)
        jresult => j_jMenu
        return
  end function

  recursive function BasicProfileActionScriptCondition_jm_getOutputJPopupMenu_0(this) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    class(JMenu), pointer :: jresult
    class(JMenu), pointer :: j_jMenu
    class(JMenuItem), pointer :: j_jMenuItemImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_jMenu => JMenu_jnew_1(ProfileActionScriptItem_jstatic_NEW_OUTPUT())
        j_jMenuItemImage => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_NEW_IMAGE_OUTPUT())
        call j_jMenuItemImage%jm_addActionListener_1(this)
        jdiscardBoolean = j_jMenu%jm_add_1(j_jMenuItemImage)
        jresult => j_jMenu
        return
  end function

  recursive subroutine BasicProfileActionScriptCondition_jm_addProcessor_1(this, j_profileActionProcessorInterface)
    class(BasicProfileActionScriptCondition), target :: this
    class(ProfileActionScriptProcessorInterface), target, optional :: j_profileActionProcessorInterface
    class(BasicArrayList), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'addInput')
        jtemp9 => this%jm_getProfileActionProcessorInterfaceVector_0()
        jdiscardBoolean = jtemp9%jm_add_1(j_profileActionProcessorInterface)
        call this%jm_add_1(j_profileActionProcessorInterface)
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jm_removeProcessor_1(this, j_profileActionProcessorInterface)
    class(BasicProfileActionScriptCondition), target :: this
    class(ProfileActionScriptProcessorInterface), target, optional :: j_profileActionProcessorInterface
    class(BasicArrayList), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'removeInput')
        jtemp10 => this%jm_getProfileActionProcessorInterfaceVector_0()
        jdiscardBoolean = jtemp10%jm_remove_1(j_profileActionProcessorInterface)
        call this%jm_remove_1(j_profileActionProcessorInterface)
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jm_removeCondition_1(this, j_profileActionScriptNodeInterface)
    class(BasicProfileActionScriptCondition), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionScriptNodeInterface
    class(BasicArrayList), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'removeCondition')
        jtemp11 => this%jm_getProfileActionConditionInterfaceVector_0()
        jdiscardBoolean = jtemp11%jm_remove_1(j_profileActionScriptNodeInterface)
        call this%jm_remove_1(j_profileActionScriptNodeInterface)
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jm_addCondition_1(this, j_profileActionScriptNodeInterface)
    class(BasicProfileActionScriptCondition), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionScriptNodeInterface
    class(BasicArrayList), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'addCondition')
        jtemp12 => this%jm_getProfileActionConditionInterfaceVector_0()
        jdiscardBoolean = jtemp12%jm_add_1(j_profileActionScriptNodeInterface)
        call this%jm_add_1(j_profileActionScriptNodeInterface)
  end subroutine

  recursive function BasicProfileActionScriptCondition_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(BasicArrayList), pointer :: j_profileActionConditionInterfaceVector
    integer(4) :: j_size
    class(ProfileActionScriptConditionInterface), pointer :: j_profileActionConditionInterface
    integer(4) :: j_index
    class(BasicArrayList), pointer :: j_profileActionProcessorInterfaceVector
    integer(4) :: j_size2
    class(ProfileActionScriptProcessorInterface), pointer :: j_profileActionProcessorInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(GenericProfileActionScriptConditionData_jstatic_NAME())
        j_profileActionConditionInterfaceVector => this%jm_getProfileActionConditionInterfaceVector_0()
        j_size = j_profileActionConditionInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_profileActionConditionInterface => ProfileActionScriptConditionInterface_jcast(j_profileActionConditionInterfaceVector%jm_get_1(j_index))
            call j_node%jm_appendChild_1(j_profileActionConditionInterface%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        j_profileActionProcessorInterfaceVector => this%jm_getProfileActionProcessorInterfaceVector_0()
        j_size2 = j_profileActionProcessorInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size2))
            j_profileActionProcessorInterface => ProfileActionScriptProcessorInterface_jcast(j_profileActionProcessorInterfaceVector%jm_get_1(j_index))
            call j_node%jm_appendChild_1(j_profileActionProcessorInterface%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function BasicProfileActionScriptCondition_jm_getProfileActionC_f27eadd7(this) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_profileActionConditionInterfaceVector
        return
  end function

  recursive subroutine BasicProfileActionScriptCondition_jm_setProfileActionC_4b3d2b4c(this, j_profileActionConditionInterfaceVector)
    class(BasicProfileActionScriptCondition), target :: this
    class(BasicArrayList), target, optional :: j_profileActionConditionInterfaceVector
        this%f_profileActionConditionInterfaceVector => j_profileActionConditionInterfaceVector
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jm_actionPerformed_1(this, j_actionEvent)
    class(BasicProfileActionScriptCondition), target :: this
    class(ActionEvent), target, optional :: j_actionEvent
    class(ProfileActionScriptNodeInterface), pointer :: j_profileActionScriptNodeInterface
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JTreeInterface), pointer :: jtemp20
    class(JTreeInterfaceFactory), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%ProfileActionScriptItem%jm_actionPerformed_1(j_actionEvent)
            jtemp13 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp13%jm_compareTo_1(ProfileActionScriptItem_jstatic_DELETE()) == 0)) then
                if ((JR_className(this%jm_getParent_0()) == 'ProfileActionScriptNodeInterface')) then
                    j_profileActionScriptNodeInterface => ProfileActionScriptNodeInterface_jcast(this%jm_getParent_0())
                    call j_profileActionScriptNodeInterface%jm_removeCondition_1(this)
                    jtemp21 => JTreeInterfaceFactory_jm_getInstance_0()
                    jtemp20 => jtemp21%jm_getJTreeInterface_0()
                    call jtemp20%jm_updateJTree_0()
                end if
            else
                jtemp14 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp14%jm_compareTo_1(ProfileActionScriptItem_jstatic_NEW_COLOR_AT()) == 0)) then
                call this%jm_addCondition_1(BasicProfileActionScriptCondition_jcast(ColorAtActionScriptCondition_jnew_0_jext()))
                call this%jm_updateTree_0()
            else
                jtemp15 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp15%jm_compareTo_1(ProfileActionScriptItem_jstatic_NEW_ALWAYS()) == 0)) then
                call this%jm_addCondition_1(BasicProfileActionScriptCondition_jcast(AlwaysActionScriptCondition_jnew_0_jext()))
                call this%jm_updateTree_0()
            else
                jtemp16 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp16%jm_compareTo_1(ProfileActionScriptItem_jstatic_NEW_TIME_INTERVAL()) == 0)) then
                call this%jm_addCondition_1(BasicProfileActionScriptCondition_jcast(TimeIntervalActionScriptCondition_jnew_0_jext()))
                call this%jm_updateTree_0()
            else
                jtemp17 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp17%jm_compareTo_1(ProfileActionScriptItem_jstatic_NEW_KEY_INPUT()) == 0)) then
                call this%jm_addProcessor_1(KeyboardActionScriptInput_jnew_0())
                call this%jm_updateTree_0()
            else
                jtemp18 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp18%jm_compareTo_1(ProfileActionScriptItem_jstatic_NEW_MOUSE_INPUT()) == 0)) then
                call this%jm_addProcessor_1(MouseActionScriptInput_jnew_0())
                call this%jm_updateTree_0()
            else
                jtemp19 => j_actionEvent%jm_getActionCommand_0()
            if ((jtemp19%jm_compareTo_1(ProfileActionScriptItem_jstatic_NEW_IMAGE_OUTPUT()) == 0)) then
                call this%jm_addProcessor_1(ImageActionScriptOutput_jnew_0())
                call this%jm_updateTree_0()
            end if
            end if
            end if
            end if
            end if
            end if
            end if
  end subroutine

  recursive function BasicProfileActionScriptCondition_jm_getProfileActionP_40d2cb40(this) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_profileActionProcessorInterfaceVector
        return
  end function

  recursive subroutine BasicProfileActionScriptCondition_jm_setProfileActionP_999148b5(this, j_profileActionProcessorInterfaceVector)
    class(BasicProfileActionScriptCondition), target :: this
    class(BasicArrayList), target, optional :: j_profileActionProcessorInterfaceVector
        this%f_profileActionProcessorInterfaceVector => j_profileActionProcessorInterfaceVector
  end subroutine

  recursive subroutine BasicProfileActionScriptCondition_jm_updateTree_0(this)
    class(BasicProfileActionScriptCondition), target :: this
    class(TreePath), pointer :: j_treePath
    class(JTreeInterface), pointer :: jtemp22
    class(JTreeInterfaceFactory), pointer :: jtemp23
    class(JTree), pointer :: jtemp24
    class(JTreeInterface), pointer :: jtemp25
    class(JTreeInterfaceFactory), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp23 => JTreeInterfaceFactory_jm_getInstance_0()
        jtemp22 => jtemp23%jm_getJTreeInterface_0()
        call jtemp22%jm_updateJTree_0()
        j_treePath => TreePath_jnew_1(this)
        jtemp26 => JTreeInterfaceFactory_jm_getInstance_0()
        jtemp25 => jtemp26%jm_getJTreeInterface_0()
        jtemp24 => jtemp25%jm_getActionScriptJTree_0()
        call jtemp24%jm_expandPath_1(j_treePath)
  end subroutine

  recursive function BasicProfileActionScriptCondition_jm_shouldProcess_1(this, j_frame) result(jresult)
    class(BasicProfileActionScriptCondition), target :: this
    integer(8), value :: j_frame
    logical :: jresult
    class(BasicArrayList), pointer :: j_profileActionConditionInterfaceVector
    integer(4) :: j_size
    class(ProfileActionScriptConditionInterface), pointer :: j_profileActionScriptConditionInterface
    integer(4) :: j_index
        j_profileActionConditionInterfaceVector => this%jm_getProfileActionConditionInterfaceVector_0()
        j_size = j_profileActionConditionInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_profileActionScriptConditionInterface => ProfileActionScriptConditionInterface_jcast(j_profileActionConditionInterfaceVector%jm_get_1(j_index))
            if ((.not. j_profileActionScriptConditionInterface%jm_shouldProcess_1(j_frame))) then
                jresult = .false.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .true.
        return
  end function

  recursive subroutine BasicProfileActionScriptCondition_jm_process_1(this, j_frame)
    class(BasicProfileActionScriptCondition), target :: this
    integer(8), value :: j_frame
    class(BasicArrayList), pointer :: j_profileActionProcessorInterfaceVector
    integer(4) :: j_size
    class(ProfileActionScriptProcessorInterface), pointer :: j_profileActionScriptProcessorInterface
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp27
    class(StringMaker), pointer :: jtemp28
    class(StringMaker), pointer :: jtemp29
    class(StringMaker), pointer :: jtemp30
    class(BasicArrayList), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp31 => this%jm_getProfileActionProcessorInterfaceVector_0()
        jtemp30 => StringMaker_jnew_0()
        jtemp29 => jtemp30%jm_append_1('Start - Processing ')
        jtemp28 => jtemp29%jm_appendint_1(jtemp31%jm_size_0())
        jtemp27 => jtemp28%jm_append_1(' inputs')
        call this%f_logUtil%jm_putF_3(jtemp27%jm_toString_0(), this, this%f_commonStrings%f_PROCESS)
        j_profileActionProcessorInterfaceVector => this%jm_getProfileActionProcessorInterfaceVector_0()
        j_size = j_profileActionProcessorInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_profileActionScriptProcessorInterface => ProfileActionScriptProcessorInterface_jcast(j_profileActionProcessorInterfaceVector%jm_get_1(j_index))
            call j_profileActionScriptProcessorInterface%jm_process_1(j_frame)
            j_index = j_index + 1
        end do
  end subroutine
end module BasicProfileActionScriptCondition_m

function BasicProfileActionScriptCondition_jnew_1_jext(p1) result(this)
  use BasicProfileActionScriptCondition_m, only: JObject, BasicProfileActionScriptCondition_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => BasicProfileActionScriptCondition_jnew_1(p1)
end function

