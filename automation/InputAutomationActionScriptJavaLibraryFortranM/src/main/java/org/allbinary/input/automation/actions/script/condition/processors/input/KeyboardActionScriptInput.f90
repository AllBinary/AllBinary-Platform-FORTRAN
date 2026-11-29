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
module KeyboardActionScriptInput_m
  use JR_m
  use KeyEvent_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use KeySingletonFactory_m
  use KeyUtil_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use CommonLabels_m
  use Document_m
  use Node_m
  use NodeList_m
  use Integer_m
  use Long_m
  use Boolean_m
  use BasicProfileActionScriptInput_m
  use KeyboardActionScriptInputInterface_m
  use KeyboardActionScriptInputJPanel_m
  use KeyboardActionScriptInputData_m
  use KeyboardInputAutomationProcessor_m
  use Integer_m
  use ABHashtable_m
  implicit none

  type, extends(BasicProfileActionScriptInput) :: KeyboardActionScriptInput
    integer(4), allocatable :: f_keyArray(:)
    class(KeyboardActionScriptInputJPanel), pointer :: f_keyboardActionScriptInputJPanel => null()
    logical :: f_press = .false.
    logical :: f_release = .false.
    integer(4) :: f_delayBetweenKeys = 0
  contains
    procedure :: jm_getDelayBetweenKeys_0 => KeyboardActionScriptInput_jm_getDelayBetweenKeys_0
    procedure :: jm_setDelayBetweenKeys_1 => KeyboardActionScriptInput_jm_setDelayBetweenKeys_1
    procedure :: jm_isPress_0 => KeyboardActionScriptInput_jm_isPress_0
    procedure :: jm_setPress_1 => KeyboardActionScriptInput_jm_setPress_1
    procedure :: jm_isRelease_0 => KeyboardActionScriptInput_jm_isRelease_0
    procedure :: jm_setRelease_1 => KeyboardActionScriptInput_jm_setRelease_1
    procedure :: jm_isNormal_0 => KeyboardActionScriptInput_jm_isNormal_0
    procedure :: jm_setNormal_0 => KeyboardActionScriptInput_jm_setNormal_0
    procedure :: jm_getKeyArray_0 => KeyboardActionScriptInput_jm_getKeyArray_0
    procedure :: jm_setKeyArray_1 => KeyboardActionScriptInput_jm_setKeyArray_1
    procedure :: jm_showDialog_0 => KeyboardActionScriptInput_jm_showDialog_0
    procedure :: jm_getText_0 => KeyboardActionScriptInput_jm_getText_0
    procedure :: jm_setText_1 => KeyboardActionScriptInput_jm_setText_1
    procedure :: jm_integerArrayValue_1 => KeyboardActionScriptInput_jm_integerArrayValue_1
    procedure :: jm_toHashMap_0 => KeyboardActionScriptInput_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => KeyboardActionScriptInput_jm_toXmlNode_1
    procedure :: jm_process_1 => KeyboardActionScriptInput_jm_process_1
    procedure :: jm_log_0 => KeyboardActionScriptInput_jm_log_0
    procedure :: jm_toString_0 => KeyboardActionScriptInput_jm_toString_0
  end type

  ! KeyboardActionScriptInput used as a KeyboardActionScriptInputInterface
  type, extends(KeyboardActionScriptInputInterface) :: KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77
    class(KeyboardActionScriptInput), pointer :: jtarget => null()
  contains
    procedure :: jm_getDelayBetweenKeys_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_55ddbacc
    procedure :: jm_isPress_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_83e11b76
    procedure :: jm_setPress_1 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_11e32527
    procedure :: jm_isRelease_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_4b95b5ba
    procedure :: jm_setRelease_1 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_613c136b
    procedure :: jm_isNormal_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_9f9fc2d6
    procedure :: jm_setNormal_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_d1deef26
    procedure :: jm_getKeyArray_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_dd21c72d
    procedure :: jm_getText_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_ea390560
    procedure :: jm_setText_1 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_dd6e396d
    procedure :: jm_log_0 => KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_d03a5cc1
  end type

  character(len=:), allocatable, save :: KeyboardActionScriptInput_jcell_NAME
  logical, save :: KeyboardActionScriptInput_jset_NAME = .false.

contains

  function KeyboardActionScriptInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyboardActionScriptInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyboardActionScriptInput)
      jresult => object
    class is (KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77)
      jresult => object%jtarget
    end select
  end function

  function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_f7d3b9be(object) result(jresult)
    class(KeyboardActionScriptInput), target :: object
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'KeyboardActionScriptInput'
    jresult%jtarget => object
  end function

  recursive function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_55ddbacc(this) result(jresult)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getDelayBetweenKeys_0()
  end function

  recursive function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_83e11b76(this) result(jresult)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isPress_0()
  end function

  recursive subroutine KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_11e32527(this, j_press)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    logical, value :: j_press
    call this%jtarget%jm_setPress_1(j_press)
  end subroutine

  recursive function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_4b95b5ba(this) result(jresult)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isRelease_0()
  end function

  recursive subroutine KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_613c136b(this, j_release)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    logical, value :: j_release
    call this%jtarget%jm_setRelease_1(j_release)
  end subroutine

  recursive function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_9f9fc2d6(this) result(jresult)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isNormal_0()
  end function

  recursive subroutine KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_d1deef26(this)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    call this%jtarget%jm_setNormal_0()
  end subroutine

  recursive function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_dd21c72d(this) result(jresult)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    integer(4), allocatable :: jresult(:)
    jresult = this%jtarget%jm_getKeyArray_0()
  end function

  recursive function KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_ea390560(this) result(jresult)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getText_0()
  end function

  recursive subroutine KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_dd6e396d(this, j_text)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    character(len=*), intent(in) :: j_text
    call this%jtarget%jm_setText_1(j_text)
  end subroutine

  recursive subroutine KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_d03a5cc1(this)
    class(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_adf7ca77), target :: this
    call this%jtarget%jm_log_0()
  end subroutine

  function KeyboardActionScriptInput_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeyboardActionScriptInput_jset_NAME) then
      KeyboardActionScriptInput_jset_NAME = .true.
      KeyboardActionScriptInput_jcell_NAME = 'Keyboard'
    end if
    jresult = KeyboardActionScriptInput_jcell_NAME
  end function

  subroutine KeyboardActionScriptInput_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    KeyboardActionScriptInput_jset_NAME = .true.
    KeyboardActionScriptInput_jcell_NAME = jvalue
  end subroutine

  recursive function KeyboardActionScriptInput_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(KeyboardActionScriptInput), pointer :: this
    class(Node), pointer :: j_actionNode
    class(NodeList), pointer :: j_nodeList
    class(BasicArrayList), pointer :: j_vector
    class(Node), pointer :: j_childNode
    character(len=:), allocatable :: j_value
    character(len=:), allocatable :: j_time
    character(len=:), allocatable :: j_keyString
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    integer(4) :: jtemp5
    logical :: jsc_N76225
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'KeyboardActionScriptInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_keyArray = [integer(4) :: KeySingletonFactory_jm_getInstance_1(KeyEvent_jstatic_VK_0())]
    
    
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        j_actionNode => DomSearchHelper_jm_getNode_2(KeyboardActionScriptInputData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNode)) then
            j_nodeList => j_actionNode%jm_getChildNodes_0()
            j_vector => BasicArrayListD_jnew_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_childNode => j_nodeList%jm_item_1(j_index)
                jtemp1 => j_childNode%jm_getNodeName_0()
                if (jtemp1%jm_startsWith_1(KeyboardActionScriptInputData_jstatic_KEY())) then
                    j_keyString = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jdiscardBoolean = j_vector%jm_add_1(JR_boxInt(Integer_jm_parseInt_1(j_keyString)))
                else
                    jtemp2 => j_childNode%jm_getNodeName_0()
                if ((jtemp2%jm_compareTo_1(KeyboardActionScriptInputData_jstatic_DELAY_BETWEEN_KEYS()) == 0)) then
                    j_time = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp5 = Integer_jm_parseInt_1(j_time)
                    call this%jm_setDelayBetweenKeys_1(int(jtemp5, 4))
                else
                    jtemp3 => j_childNode%jm_getNodeName_0()
                if ((jtemp3%jm_compareTo_1(KeyboardActionScriptInputData_jstatic_PRESS()) == 0)) then
                    j_value = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    call this%jm_setPress_1(j_value)
                else
                    jtemp4 => j_childNode%jm_getNodeName_0()
                if ((jtemp4%jm_compareTo_1(KeyboardActionScriptInputData_jstatic_RELEASE()) == 0)) then
                    j_value = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    call this%jm_setRelease_1(j_value)
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                end if
                j_index = j_index + 1
            end do
            call this%jm_setKeyArray_1(j_vector%jm_toArrayType_1(JR_newIntArray(j_vector%jm_size_0())))
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%jm_setAllowsChildren_1(.false.)
        jsc_N76225 = (.not. this%jm_isPress_0())
        if (jsc_N76225) then
            jsc_N76225 = (.not. this%jm_isRelease_0())
        end if
        if (jsc_N76225) then
            call this%jm_setNormal_0()
        end if
        this%f_keyboardActionScriptInputJPanel => KeyboardActionScriptInputJPanel_jnew_1(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_f7d3b9be(this))
  end function

  recursive function KeyboardActionScriptInput_jnew_0() result(this)
    class(KeyboardActionScriptInput), pointer :: this
    logical :: jsc_N76395
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'KeyboardActionScriptInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_keyArray = [integer(4) :: KeySingletonFactory_jm_getInstance_1(KeyEvent_jstatic_VK_0())]
    
    
    
    
        continue ! super()
        jsc_N76395 = (.not. this%jm_isPress_0())
        if (jsc_N76395) then
            jsc_N76395 = (.not. this%jm_isRelease_0())
        end if
        if (jsc_N76395) then
            call this%jm_setNormal_0()
        end if
        call this%jm_setAllowsChildren_1(.false.)
        call this%jm_setTime_1(120)
        this%f_keyboardActionScriptInputJPanel => KeyboardActionScriptInputJPanel_jnew_1(KeyboardActionScriptInput_jas_KeyboardActionScriptInpu_f7d3b9be(this))
  end function

  recursive function KeyboardActionScriptInput_jm_getDelayBetweenKeys_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    integer(4) :: jresult
        jresult = this%f_delayBetweenKeys
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_setDelayBetweenKeys_1(this, j_delayBetweenKeys)
    class(KeyboardActionScriptInput), target :: this
    integer(4), value :: j_delayBetweenKeys
        this%f_delayBetweenKeys = j_delayBetweenKeys
  end subroutine

  recursive function KeyboardActionScriptInput_jm_isPress_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    logical :: jresult
        jresult = this%f_press
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_setPress_1(this, j_press)
    class(KeyboardActionScriptInput), target :: this
    logical, value :: j_press
        this%f_press = j_press
  end subroutine

  recursive function KeyboardActionScriptInput_jm_isRelease_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    logical :: jresult
        jresult = this%f_release
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_setRelease_1(this, j_release)
    class(KeyboardActionScriptInput), target :: this
    logical, value :: j_release
        this%f_release = j_release
  end subroutine

  recursive function KeyboardActionScriptInput_jm_isNormal_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    logical :: jresult
    logical :: jsc_N76903
        jsc_N76903 = this%jm_isRelease_0()
        if (jsc_N76903) then
            jsc_N76903 = this%jm_isPress_0()
        end if
        jresult = jsc_N76903
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_setNormal_0(this)
    class(KeyboardActionScriptInput), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setPress_1(.true.)
        call this%jm_setRelease_1(.true.)
  end subroutine

  recursive function KeyboardActionScriptInput_jm_getKeyArray_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    integer(4), allocatable :: jresult(:)
        jresult = this%f_keyArray
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_setKeyArray_1(this, j_keyArray)
    class(KeyboardActionScriptInput), target :: this
    integer(4) :: j_keyArray(:)
    class(CommonLabels), pointer :: jtemp6
        if (.true.) then
            jtemp6 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp6%f_START // JR_intString(size(j_keyArray, 1))), this, 'setKeyArray')
        end if
        this%f_keyArray = j_keyArray
  end subroutine

  recursive subroutine KeyboardActionScriptInput_jm_showDialog_0(this)
    class(KeyboardActionScriptInput), target :: this
    class(JDialog), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => this%f_keyboardActionScriptInputJPanel%jm_getKeyActionJDialog_0()
        call jtemp7%jm_setVisible_1(.true.)
  end subroutine

  recursive function KeyboardActionScriptInput_jm_getText_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%jm_getText_1(this%jm_getKeyArray_0())
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_setText_1(this, j_text)
    class(KeyboardActionScriptInput), target :: this
    character(len=*), intent(in) :: j_text
    integer(4), allocatable :: j_integerArray(:)
    class(CommonLabels), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp8%f_START // j_text), this, 'setText')
        j_integerArray = this%jm_integerArrayValue_1(j_text)
        call this%jm_setKeyArray_1(j_integerArray)
  end subroutine

  recursive function KeyboardActionScriptInput_jm_getText_1(j_integerArray) result(jresult)
    integer(4) :: j_integerArray(:)
    character(len=:), allocatable :: jresult
    integer(4) :: j_index
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_nextInteger
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = 0
        j_stringBuffer => StringMaker_jnew_0()
        do while ((j_index < size(j_integerArray, 1)))
            j_nextInteger = j_integerArray((j_index) + 1)
            if (KeyUtil_jm_isNormallyDisplayed_1(j_nextInteger)) then
                jdiscardRef => j_stringBuffer%jm_append_1(KeyEvent_jm_getKeyText_1(j_nextInteger))
            else
                jdiscardRef => j_stringBuffer%jm_append_1((('&#' // JR_toString(j_nextInteger)) // ';'))
            end if
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function KeyboardActionScriptInput_jm_integerArrayValue_1(this, j_text) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    character(len=*), intent(in) :: j_text
    integer(4), allocatable :: jresult(:)
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_index
    integer(4) :: j_aChar
    integer(4) :: j_endIndex
    character(len=:), allocatable :: j_nextCharString
    integer(4), allocatable :: j_integerArray(:)
    class(CommonLabels), pointer :: jtemp9
    class(CommonLabels), pointer :: jtemp10
    class(ABHashtable), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((jtemp9%f_START // j_text), this, 'integerArrayValue')
        j_vector => BasicArrayListD_jnew_0()
        j_index = 0
        do while ((j_index < len(j_text)))
            j_aChar = JR_charAt(j_text, j_index)
            if ((j_aChar == iachar('&'))) then
                if ((JR_charAt(j_text, (j_index + 1)) == iachar('#'))) then
                    j_endIndex = JR_indexOf(j_text, iachar(';'), (j_index + 1))
                    if ((j_endIndex /= (-1))) then
                        j_nextCharString = JR_substring(j_text, (j_index + 2), j_endIndex)
                        jtemp10 => CommonLabels_jm_getInstance_0()
                        call this%f_logUtil%jm_putF_3(((jtemp10%f_NEXT // ' Char String: ') // j_nextCharString), this, 'integerArrayValue')
                        jdiscardBoolean = j_vector%jm_add_1(JR_boxInt(Integer_jm_parseInt_1(JR_substring(j_nextCharString, j_index, len(j_nextCharString)))))
                        j_index = ((j_index + len(j_nextCharString)) + 3)
                        cycle
                    end if
                end if
            end if
            jtemp11 => KeySingletonFactory_jm_getHashtable_0()
            jdiscardBoolean = j_vector%jm_add_1(jtemp11%jm_get_1(JR_boxString(JR_charString(j_aChar))))
            j_index = j_index + 1
        end do
        j_integerArray = j_vector%jm_toArrayType_1(JR_newIntArray(j_vector%jm_size_0()))
        jresult = j_integerArray
        return
  end function

  recursive function KeyboardActionScriptInput_jm_toHashMap_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp12 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp12%jm_createHashMap_0()
        j_index = 0
        do
            jtemp13 => this%jm_getKeyArray_0()
            if (.not. ((j_index < size(jtemp13, 1)))) exit
            associate (jstaticref1 => this%jm_getKeyArray_0())
            jdiscardRef => j_hashMap%jm_put_2((KeyboardActionScriptInputData_jstatic_KEY() // JR_intString(j_index)), jstaticref1((j_index) + 1))
            end associate
            j_index = j_index + 1
        end do
        jdiscardRef => j_hashMap%jm_put_2(KeyboardActionScriptInputData_jstatic_DELAY_BETWEEN_KEYS(), JR_intString(this%jm_getDelayBetweenKeys_0()))
        jdiscardRef => j_hashMap%jm_put_2(KeyboardActionScriptInputData_jstatic_PRESS(), JR_boolString(this%jm_isPress_0()))
        jdiscardRef => j_hashMap%jm_put_2(KeyboardActionScriptInputData_jstatic_RELEASE(), JR_boolString(this%jm_isRelease_0()))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function KeyboardActionScriptInput_jm_toXmlNode_1(this, j_document) result(jresult)
    class(KeyboardActionScriptInput), target :: this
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
        j_node => this%BasicProfileActionScriptInput%jm_toXmlNode_1(j_document)
        call j_node%jm_appendChild_1(ModDomHelper_jm_createNodeWithValueNodes_3(j_document, KeyboardActionScriptInputData_jstatic_NAME(), this%jm_toHashMap_0()))
        jresult => j_node
        return
  end function

  recursive subroutine KeyboardActionScriptInput_jm_process_1(this, j_frame)
    class(KeyboardActionScriptInput), target :: this
    integer(8), value :: j_frame
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call KeyboardInputAutomationProcessor_jm_process_1(this)
  end subroutine

  recursive subroutine KeyboardActionScriptInput_jm_log_0(this)
    class(KeyboardActionScriptInput), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%jm_toString_0(), this, 'log')
  end subroutine

  recursive function KeyboardActionScriptInput_jm_toString_0(this) result(jresult)
    class(KeyboardActionScriptInput), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%BasicProfileActionScriptInput%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Text: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getText_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' isPress: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isPress_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' isRelease: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isRelease_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Between Key Delay: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getDelayBetweenKeys_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module KeyboardActionScriptInput_m

function KeyboardActionScriptInput_jnew_0_jext() result(this)
  use KeyboardActionScriptInput_m, only: JObject, KeyboardActionScriptInput_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => KeyboardActionScriptInput_jnew_0()
end function

