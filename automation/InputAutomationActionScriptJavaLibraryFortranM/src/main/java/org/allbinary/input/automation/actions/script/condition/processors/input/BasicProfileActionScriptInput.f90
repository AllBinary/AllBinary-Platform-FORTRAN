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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module BasicProfileActionScriptInput_m
  use JR_m
  use HashMap_m
  use Iterator_m
  use Set_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use BasicProfileActionScriptProcessor_m
  use InputRobotFactory_m
  use InputRobotInterface_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use ABHashtable_m
  use Document_m
  use Node_m
  use Integer_m
  use ProfileActionScriptInputInterface_m
  use GenericProfileActionScriptInputData_m
  use Integer_m
  implicit none

  type, extends(BasicProfileActionScriptProcessor) :: BasicProfileActionScriptInput
    class(InputRobotInterface), pointer :: f_inputRobotInterface => null()
    integer(4) :: f_time = 0
  contains
    procedure :: jm_getTime_0 => BasicProfileActionScriptInput_jm_getTime_0
    procedure :: jm_setTime_1 => BasicProfileActionScriptInput_jm_setTime_1
    procedure :: jm_BasicProfileActionScriptInput_toHashMap_0 => BasicProfileActionScriptInput_jm_BasicProfileActionScr_0c680748
    procedure :: jm_toXmlNode_1 => BasicProfileActionScriptInput_jm_toXmlNode_1
    procedure :: jm_setInputRobotInterface_1 => BasicProfileActionScriptInput_jm_setInputRobotInterface_1
    procedure :: jm_getInputRobotInterface_0 => BasicProfileActionScriptInput_jm_getInputRobotInterface_0
    procedure :: jm_toString_0 => BasicProfileActionScriptInput_jm_toString_0
  end type

  ! BasicProfileActionScriptInput used as a ProfileActionScriptInputInterface
  type, extends(ProfileActionScriptInputInterface) :: BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245
    class(BasicProfileActionScriptInput), pointer :: jtarget => null()
  contains
    procedure :: jm_getTime_0 => BasicProfileActionScriptInput_jas_ProfileActionScriptI_d4a6c1f2
    procedure :: jm_setTime_1 => BasicProfileActionScriptInput_jas_ProfileActionScriptI_c7dbf5ff
    procedure :: jm_setInputRobotInterface_1 => BasicProfileActionScriptInput_jas_ProfileActionScriptI_fde9df0b
    procedure :: jm_getInputRobotInterface_0 => BasicProfileActionScriptInput_jas_ProfileActionScriptI_2dd72c96
  end type


contains

  function BasicProfileActionScriptInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicProfileActionScriptInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicProfileActionScriptInput)
      jresult => object
    class is (BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245)
      jresult => object%jtarget
    end select
  end function

  function BasicProfileActionScriptInput_jas_ProfileActionScriptI_118562b0(object) result(jresult)
    class(BasicProfileActionScriptInput), target :: object
    class(BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicProfileActionScriptInput'
    jresult%jtarget => object
  end function

  recursive function BasicProfileActionScriptInput_jas_ProfileActionScriptI_d4a6c1f2(this) result(jresult)
    class(BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getTime_0()
  end function

  recursive subroutine BasicProfileActionScriptInput_jas_ProfileActionScriptI_c7dbf5ff(this, j_time)
    class(BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245), target :: this
    integer(4), value :: j_time
    call this%jtarget%jm_setTime_1(j_time)
  end subroutine

  recursive subroutine BasicProfileActionScriptInput_jas_ProfileActionScriptI_fde9df0b(this, j_inputRobotInterface)
    class(BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245), target :: this
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
    call this%jtarget%jm_setInputRobotInterface_1(j_inputRobotInterface)
  end subroutine

  recursive function BasicProfileActionScriptInput_jas_ProfileActionScriptI_2dd72c96(this) result(jresult)
    class(BasicProfileActionScriptInput_jas_ProfileActionScriptI_7a58d245), target :: this
    class(InputRobotInterface), pointer :: jresult
    jresult => this%jtarget%jm_getInputRobotInterface_0()
  end function

  recursive function BasicProfileActionScriptInput_jnew_2(j_label, j_node) result(this)
    character(len=*), intent(in) :: j_label
    class(Node), target, optional :: j_node
    class(BasicProfileActionScriptInput), pointer :: this
    class(Node), pointer :: j_actionNode
    character(len=:), allocatable :: j_inputTypeString
    class(Node), pointer :: j_timeNode
    character(len=:), allocatable :: j_delayString
    integer(4) :: jtemp1
    class(InputRobotFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicProfileActionScriptInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3((this%f_commonStrings%f_START // j_label), this, this%f_commonStrings%f_CONSTRUCTOR)
        j_actionNode => DomSearchHelper_jm_getNode_2(GenericProfileActionScriptInputData_jstatic_TYPE(), j_node%jm_getChildNodes_0())
        j_inputTypeString = DomNodeHelper_jm_getTextNodeValue_1(j_actionNode)
        j_timeNode => DomSearchHelper_jm_getNodeNoThrow_2(GenericProfileActionScriptInputData_jstatic_DELAY(), j_node%jm_getChildNodes_0())
        if (associated(j_timeNode)) then
            j_delayString = DomNodeHelper_jm_getTextNodeValue_1(j_timeNode)
            jtemp1 = Integer_jm_parseInt_1(j_delayString)
            call this%jm_setTime_1(int(jtemp1, 4))
        else
            call this%jm_setTime_1(0)
        end if
        jtemp2 => InputRobotFactory_jm_getInstance_0()
        call this%jm_setInputRobotInterface_1(jtemp2%jm_get_1(j_inputTypeString))
  end function

  recursive function BasicProfileActionScriptInput_jnew_1(j_label) result(this)
    character(len=*), intent(in) :: j_label
    class(BasicProfileActionScriptInput), pointer :: this
    class(InputRobotFactory), pointer :: j_inputRobotFactory
    class(ABHashtable), pointer :: j_hashtable
    class(JObject), pointer :: j_set
    class(Iterator), pointer :: j_iterator
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicProfileActionScriptInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3((this%f_commonStrings%f_START // j_label), this, this%f_commonStrings%f_CONSTRUCTOR)
        j_inputRobotFactory => InputRobotFactory_jm_getInstance_0()
        j_hashtable => ABHashtable_jcast(j_inputRobotFactory%jm_get_0())
        j_set => j_hashtable%jm_keySet_0()
        j_iterator => j_set%jm_iterator_0()
        call this%jm_setInputRobotInterface_1(j_inputRobotFactory%jm_get_1(JR_toString(j_iterator%jm_next_0())))
        call this%jm_setTime_1(0)
  end function

  recursive function BasicProfileActionScriptInput_jm_getTime_0(this) result(jresult)
    class(BasicProfileActionScriptInput), target :: this
    integer(4) :: jresult
        jresult = this%f_time
        return
  end function

  recursive subroutine BasicProfileActionScriptInput_jm_setTime_1(this, j_time)
    class(BasicProfileActionScriptInput), target :: this
    integer(4), value :: j_time
        this%f_time = j_time
  end subroutine

  recursive function BasicProfileActionScriptInput_jm_BasicProfileActionScr_0c680748(this) result(jresult)
    class(BasicProfileActionScriptInput), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp3
    class(InputRobotInterface), pointer :: jtemp4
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
        jtemp4 => this%jm_getInputRobotInterface_0()
        jdiscardRef => j_hashMap%jm_put_2(GenericProfileActionScriptInputData_jstatic_TYPE(), jtemp4%jm_getName_0())
        jdiscardRef => j_hashMap%jm_put_2(GenericProfileActionScriptInputData_jstatic_DELAY(), JR_intString(this%jm_getTime_0()))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function BasicProfileActionScriptInput_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicProfileActionScriptInput), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
        j_node => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, GenericProfileActionScriptInputData_jstatic_NAME(), this%jm_BasicProfileActionScriptInput_toHashMap_0())
        jresult => j_node
        return
  end function

  recursive subroutine BasicProfileActionScriptInput_jm_setInputRobotInterface_1(this, j_inputRobotInterface)
    class(BasicProfileActionScriptInput), target :: this
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
        this%f_inputRobotInterface => j_inputRobotInterface
  end subroutine

  recursive function BasicProfileActionScriptInput_jm_getInputRobotInterface_0(this) result(jresult)
    class(BasicProfileActionScriptInput), target :: this
    class(InputRobotInterface), pointer :: jresult
        jresult => this%f_inputRobotInterface
        return
  end function

  recursive function BasicProfileActionScriptInput_jm_toString_0(this) result(jresult)
    class(BasicProfileActionScriptInput), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringUtil), pointer :: jtemp5
    class(InputRobotInterface), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%BasicProfileActionScriptProcessor%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Input Type: ')
        if (associated(this%jm_getInputRobotInterface_0())) then
            jtemp6 => this%jm_getInputRobotInterface_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%jm_getName_0())
        else
            jtemp5 => StringUtil_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_NULL_STRING)
        end if
        jdiscardRef => j_stringBuffer%jm_append_1(' Time: ')
        jdiscardRef => j_stringBuffer%jm_appendlong_1(int(this%jm_getTime_0(), 8))
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module BasicProfileActionScriptInput_m

function BasicProfileActionScriptInput_jnew_1_jext(p1) result(this)
  use BasicProfileActionScriptInput_m, only: JObject, BasicProfileActionScriptInput_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => BasicProfileActionScriptInput_jnew_1(p1)
end function

