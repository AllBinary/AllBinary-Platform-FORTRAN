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
module AlwaysActionScriptCondition_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use Document_m
  use Node_m
  use NodeList_m
  use Long_m
  use Boolean_m
  use BasicProfileActionScriptCondition_m
  use AlwaysActionScriptConditionInterface_m
  use AlwaysActionScriptConditionJPanel_m
  use AlwaysActionScriptConditionData_m
  use Boolean_m
  implicit none

  type, extends(BasicProfileActionScriptCondition) :: AlwaysActionScriptCondition
    class(AlwaysActionScriptConditionJPanel), pointer :: f_alwaysActionScriptConditionJPanel => null()
    logical :: f_isOn = .false.
  contains
    procedure :: jm_init_0 => AlwaysActionScriptCondition_jm_init_0
    procedure :: jm_isIsOn_0 => AlwaysActionScriptCondition_jm_isIsOn_0
    procedure :: jm_setIsOn_1 => AlwaysActionScriptCondition_jm_setIsOn_1
    procedure :: jm_showDialog_0 => AlwaysActionScriptCondition_jm_showDialog_0
    procedure :: jm_toHashMap_0 => AlwaysActionScriptCondition_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => AlwaysActionScriptCondition_jm_toXmlNode_1
    procedure :: jm_shouldProcess_1 => AlwaysActionScriptCondition_jm_shouldProcess_1
    procedure :: jm_log_0 => AlwaysActionScriptCondition_jm_log_0
  end type

  ! AlwaysActionScriptCondition used as a AlwaysActionScriptConditionInterface
  type, extends(AlwaysActionScriptConditionInterface) :: AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_ffa2f265
    class(AlwaysActionScriptCondition), pointer :: jtarget => null()
  contains
    procedure :: jm_isIsOn_0 => AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_fe962c86
    procedure :: jm_setIsOn_1 => AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_8d7924bb
    procedure :: jm_log_0 => AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_7b724093
  end type

  character(len=:), allocatable, save :: AlwaysActionScriptCondition_jcell_NAME
  logical, save :: AlwaysActionScriptCondition_jset_NAME = .false.

contains

  function AlwaysActionScriptCondition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AlwaysActionScriptCondition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AlwaysActionScriptCondition)
      jresult => object
    class is (AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_ffa2f265)
      jresult => object%jtarget
    end select
  end function

  function AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_1c2a5690(object) result(jresult)
    class(AlwaysActionScriptCondition), target :: object
    class(AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_ffa2f265), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AlwaysActionScriptCondition'
    jresult%jtarget => object
  end function

  recursive function AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_fe962c86(this) result(jresult)
    class(AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_ffa2f265), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isIsOn_0()
  end function

  recursive subroutine AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_8d7924bb(this, j_isOn)
    class(AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_ffa2f265), target :: this
    logical, value :: j_isOn
    call this%jtarget%jm_setIsOn_1(j_isOn)
  end subroutine

  recursive subroutine AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_7b724093(this)
    class(AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_ffa2f265), target :: this
    call this%jtarget%jm_log_0()
  end subroutine

  function AlwaysActionScriptCondition_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AlwaysActionScriptCondition_jset_NAME) then
      AlwaysActionScriptCondition_jset_NAME = .true.
      AlwaysActionScriptCondition_jcell_NAME = 'Always On/Off'
    end if
    jresult = AlwaysActionScriptCondition_jcell_NAME
  end function

  subroutine AlwaysActionScriptCondition_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AlwaysActionScriptCondition_jset_NAME = .true.
    AlwaysActionScriptCondition_jcell_NAME = jvalue
  end subroutine

  recursive function AlwaysActionScriptCondition_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(AlwaysActionScriptCondition), pointer :: this
    class(Node), pointer :: j_actionNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_childNode
    character(len=:), allocatable :: j_booleanString
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    logical :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AlwaysActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        j_actionNode => DomSearchHelper_jm_getNode_2(AlwaysActionScriptConditionData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNode)) then
            j_nodeList => j_actionNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_childNode => j_nodeList%jm_item_1(j_index)
                jtemp1 => j_childNode%jm_getNodeName_0()
                if ((jtemp1%jm_compareTo_1(AlwaysActionScriptConditionData_jstatic_IS_ON()) == 0)) then
                    j_booleanString = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp2 = j_booleanString
                    call this%jm_setIsOn_1(jtemp2%jm_booleanValue_0())
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                j_index = j_index + 1
            end do
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%jm_init_0()
  end function

  recursive function AlwaysActionScriptCondition_jnew_0() result(this)
    class(AlwaysActionScriptCondition), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AlwaysActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_init_0()
  end function

  recursive subroutine AlwaysActionScriptCondition_jm_init_0(this)
    class(AlwaysActionScriptCondition), target :: this
        this%f_alwaysActionScriptConditionJPanel => AlwaysActionScriptConditionJPanel_jnew_1(AlwaysActionScriptCondition_jas_AlwaysActionScriptCond_1c2a5690(this))
  end subroutine

  recursive function AlwaysActionScriptCondition_jm_isIsOn_0(this) result(jresult)
    class(AlwaysActionScriptCondition), target :: this
    logical :: jresult
        jresult = this%f_isOn
        return
  end function

  recursive subroutine AlwaysActionScriptCondition_jm_setIsOn_1(this, j_isOn)
    class(AlwaysActionScriptCondition), target :: this
    logical, value :: j_isOn
        this%f_isOn = j_isOn
  end subroutine

  recursive subroutine AlwaysActionScriptCondition_jm_showDialog_0(this)
    class(AlwaysActionScriptCondition), target :: this
    class(JDialog), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => this%f_alwaysActionScriptConditionJPanel%jm_getAlwaysActionJDialog_0()
        call jtemp3%jm_setVisible_1(.true.)
  end subroutine

  recursive function AlwaysActionScriptCondition_jm_toHashMap_0(this) result(jresult)
    class(AlwaysActionScriptCondition), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp4%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(AlwaysActionScriptConditionData_jstatic_IS_ON(), JR_boolString(this%jm_isIsOn_0()))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function AlwaysActionScriptCondition_jm_toXmlNode_1(this, j_document) result(jresult)
    class(AlwaysActionScriptCondition), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%BasicProfileActionScriptCondition%jm_toXmlNode_1(j_document)
        call j_node%jm_appendChild_1(ModDomHelper_jm_createNodeWithValueNodes_3(j_document, AlwaysActionScriptConditionData_jstatic_NAME(), this%jm_toHashMap_0()))
        jresult => j_node
        return
  end function

  recursive function AlwaysActionScriptCondition_jm_shouldProcess_1(this, j_frame) result(jresult)
    class(AlwaysActionScriptCondition), target :: this
    integer(8), value :: j_frame
    logical :: jresult
        if (this%jm_isIsOn_0()) then
            jresult = this%BasicProfileActionScriptCondition%jm_shouldProcess_1(j_frame)
            return
        end if
        jresult = .false.
        return
  end function

  recursive subroutine AlwaysActionScriptCondition_jm_log_0(this)
    class(AlwaysActionScriptCondition), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Is On: ' // JR_boolString(this%jm_isIsOn_0())), this, 'log')
  end subroutine
end module AlwaysActionScriptCondition_m

function AlwaysActionScriptCondition_jnew_0_jext() result(this)
  use AlwaysActionScriptCondition_m, only: JObject, AlwaysActionScriptCondition_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AlwaysActionScriptCondition_jnew_0()
end function

