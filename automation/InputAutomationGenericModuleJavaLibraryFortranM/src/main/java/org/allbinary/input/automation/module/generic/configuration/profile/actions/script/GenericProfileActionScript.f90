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
module GenericProfileActionScript_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomSearchHelper_m
  use ProfileActionScriptNodeInterface_m
  use ProfileActionScriptConditionFactory_m
  use ProfileActionScriptConditionInterface_m
  use GenericProfileActionData_m
  use GenericProfileActionJPanel_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  implicit none

  type, extends(DefaultMutableTreeNode) :: GenericProfileActionScript
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GenericProfileActionJPanel), pointer :: f_genericProfileActionJPanel => null()
    class(BasicArrayList), pointer :: f_profileActionConditionInterfaceVector => null()
  contains
    procedure :: jm_addCondition_1 => GenericProfileActionScript_jm_addCondition_1
    procedure :: jm_removeCondition_1 => GenericProfileActionScript_jm_removeCondition_1
    procedure :: jm_toHashMap_0 => GenericProfileActionScript_jm_toHashMap_0
    procedure :: jm_getProfileActionConditionInterfaceVector_0 => GenericProfileActionScript_jm_getProfileActionConditio_c08a120b
    procedure :: jm_setProfileActionConditionInterfaceVector_1 => GenericProfileActionScript_jm_setProfileActionConditio_19488f80
    procedure :: jm_toXmlNode_1 => GenericProfileActionScript_jm_toXmlNode_1
  end type

  ! GenericProfileActionScript used as a ProfileActionScriptNodeInterface
  type, extends(ProfileActionScriptNodeInterface) :: GenericProfileActionScript_jas_ProfileActionScriptNodeInterface
    class(GenericProfileActionScript), pointer :: jtarget => null()
  contains
    procedure :: jm_addCondition_1 => GenericProfileActionScript_jas_ProfileActionScriptNode_f1bd9925
    procedure :: jm_removeCondition_1 => GenericProfileActionScript_jas_ProfileActionScriptNode_eb8589d0
  end type

  character(len=:), allocatable, save :: GenericProfileActionScript_jcell_NAME
  logical, save :: GenericProfileActionScript_jset_NAME = .false.

contains

  function GenericProfileActionScript_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionScript), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionScript)
      jresult => object
    class is (GenericProfileActionScript_jas_ProfileActionScriptNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericProfileActionScript_jas_ProfileActionScriptNode_fb56a9d9(object) result(jresult)
    class(GenericProfileActionScript), target :: object
    class(GenericProfileActionScript_jas_ProfileActionScriptNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericProfileActionScript'
    jresult%jtarget => object
  end function

  recursive subroutine GenericProfileActionScript_jas_ProfileActionScriptNode_f1bd9925(this, j_profileActionConditionInterface)
    class(GenericProfileActionScript_jas_ProfileActionScriptNodeInterface), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionConditionInterface
    call this%jtarget%jm_addCondition_1(j_profileActionConditionInterface)
  end subroutine

  recursive subroutine GenericProfileActionScript_jas_ProfileActionScriptNode_eb8589d0(this, j_profileActionConditionInterface)
    class(GenericProfileActionScript_jas_ProfileActionScriptNodeInterface), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionConditionInterface
    call this%jtarget%jm_removeCondition_1(j_profileActionConditionInterface)
  end subroutine

  function GenericProfileActionScript_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActionScript_jset_NAME) then
      GenericProfileActionScript_jset_NAME = .true.
      GenericProfileActionScript_jcell_NAME = 'Root'
    end if
    jresult = GenericProfileActionScript_jcell_NAME
  end function

  subroutine GenericProfileActionScript_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActionScript_jset_NAME = .true.
    GenericProfileActionScript_jcell_NAME = jvalue
  end subroutine

  recursive function GenericProfileActionScript_jnew_2(j_genericProfileActionJPanel, j_node) result(this)
    class(GenericProfileActionJPanel), target, optional :: j_genericProfileActionJPanel
    class(Node), target, optional :: j_node
    class(GenericProfileActionScript), pointer :: this
    class(Node), pointer :: j_actionScriptNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_actionConditionNode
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
    this%jclass = 'GenericProfileActionScript'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        continue ! super()
        this%f_genericProfileActionJPanel => j_genericProfileActionJPanel
        call this%jm_setProfileActionConditionInterfaceVector_1(BasicArrayListD_jnew_0())
        j_actionScriptNode => DomSearchHelper_jm_getNode_2(GenericProfileActionData_jstatic_SCRIPT(), j_node%jm_getChildNodes_0())
        if (associated(j_actionScriptNode)) then
            j_nodeList => j_actionScriptNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_actionConditionNode => j_nodeList%jm_item_1(j_index)
                if ((j_actionConditionNode%jm_getNodeType_0() == Node_jstatic_ELEMENT_NODE())) then
                    call this%jm_addCondition_1(ProfileActionScriptConditionFactory_jm_getInstance_1(j_actionConditionNode))
                end if
                j_index = j_index + 1
            end do
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function GenericProfileActionScript_jnew_1(j_genericProfileActionJPanel) result(this)
    class(GenericProfileActionJPanel), target, optional :: j_genericProfileActionJPanel
    class(GenericProfileActionScript), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActionScript'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        this%f_genericProfileActionJPanel => j_genericProfileActionJPanel
        call this%jm_setProfileActionConditionInterfaceVector_1(BasicArrayListD_jnew_0())
  end function

  recursive subroutine GenericProfileActionScript_jm_addCondition_1(this, j_profileActionScriptNodeInterface)
    class(GenericProfileActionScript), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionScriptNodeInterface
    class(BasicArrayList), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'addCondition')
        jtemp1 => this%jm_getProfileActionConditionInterfaceVector_0()
        jdiscardBoolean = jtemp1%jm_add_1(j_profileActionScriptNodeInterface)
        call this%jm_add_1(j_profileActionScriptNodeInterface)
  end subroutine

  recursive subroutine GenericProfileActionScript_jm_removeCondition_1(this, j_profileActionScriptNodeInterface)
    class(GenericProfileActionScript), target :: this
    class(ProfileActionScriptNodeInterface), target, optional :: j_profileActionScriptNodeInterface
    class(BasicArrayList), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'removeCondition')
        jtemp2 => this%jm_getProfileActionConditionInterfaceVector_0()
        jdiscardBoolean = jtemp2%jm_remove_1(j_profileActionScriptNodeInterface)
        call this%jm_remove_1(j_profileActionScriptNodeInterface)
  end subroutine

  recursive function GenericProfileActionScript_jm_toHashMap_0(this) result(jresult)
    class(GenericProfileActionScript), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp3%jm_createHashMap_0()
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function GenericProfileActionScript_jm_getProfileActionConditio_c08a120b(this) result(jresult)
    class(GenericProfileActionScript), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_profileActionConditionInterfaceVector
        return
  end function

  recursive subroutine GenericProfileActionScript_jm_setProfileActionConditio_19488f80(this, j_profileActionConditionInterfaceVector)
    class(GenericProfileActionScript), target :: this
    class(BasicArrayList), target, optional :: j_profileActionConditionInterfaceVector
        this%f_profileActionConditionInterfaceVector => j_profileActionConditionInterfaceVector
  end subroutine

  recursive function GenericProfileActionScript_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfileActionScript), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(ProfileActionScriptConditionInterface), pointer :: j_profileActionConditionInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(GenericProfileActionData_jstatic_SCRIPT())
        j_vector => this%jm_getProfileActionConditionInterfaceVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_profileActionConditionInterface => ProfileActionScriptConditionInterface_jcast(j_vector%jm_get_1(j_index))
            call j_node%jm_appendChild_1(j_profileActionConditionInterface%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function
end module GenericProfileActionScript_m

