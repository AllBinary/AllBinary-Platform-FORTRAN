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
module MouseActionScriptInput_m
  use JR_m
  use InputEvent_m
  use HashMap_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use BooleanFactory_m
  use StringMaker_m
  use Document_m
  use Node_m
  use NodeList_m
  use Integer_m
  use Long_m
  use BasicProfileActionScriptInput_m
  use MouseActionScriptInputInterface_m
  use Point_m
  use MouseActionScriptInputJPanel_m
  use MouseActionScriptInputData_m
  use MouseInputAutomationProcessor_m
  use Integer_m
  use InputRobotInterface_m
  implicit none

  type, extends(BasicProfileActionScriptInput) :: MouseActionScriptInput
    class(Point), pointer :: f_point => null()
    integer(4) :: f_buttons = 0
    class(MouseActionScriptInputJPanel), pointer :: f_mouseActionScriptInputJPanel => null()
  contains
    procedure :: jm_setPoint_1 => MouseActionScriptInput_jm_setPoint_1
    procedure :: jm_getPoint_0 => MouseActionScriptInput_jm_getPoint_0
    procedure :: jm_getButtonClicks_0 => MouseActionScriptInput_jm_getButtonClicks_0
    procedure :: jm_setButtonClicks_1 => MouseActionScriptInput_jm_setButtonClicks_1
    procedure :: jm_showDialog_0 => MouseActionScriptInput_jm_showDialog_0
    procedure :: jm_toHashMap_0 => MouseActionScriptInput_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => MouseActionScriptInput_jm_toXmlNode_1
    procedure :: jm_process_1 => MouseActionScriptInput_jm_process_1
    procedure :: jm_log_0 => MouseActionScriptInput_jm_log_0
  end type

  ! MouseActionScriptInput used as a MouseActionScriptInputInterface
  type, extends(MouseActionScriptInputInterface) :: MouseActionScriptInput_jas_MouseActionScriptInputInterface
    class(MouseActionScriptInput), pointer :: jtarget => null()
  contains
    procedure :: jm_setPoint_1 => MouseActionScriptInput_jas_MouseActionScriptInputInter_f14ba974
    procedure :: jm_getPoint_0 => MouseActionScriptInput_jas_MouseActionScriptInputInter_7dda5bff
    procedure :: jm_getButtonClicks_0 => MouseActionScriptInput_jas_MouseActionScriptInputInter_565151b0
    procedure :: jm_setButtonClicks_1 => MouseActionScriptInput_jas_MouseActionScriptInputInter_1e47b9bd
    procedure :: jm_log_0 => MouseActionScriptInput_jas_MouseActionScriptInputInter_d92b0281
  end type

  character(len=:), allocatable, save :: MouseActionScriptInput_jcell_NAME
  logical, save :: MouseActionScriptInput_jset_NAME = .false.

contains

  function MouseActionScriptInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MouseActionScriptInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MouseActionScriptInput)
      jresult => object
    class is (MouseActionScriptInput_jas_MouseActionScriptInputInterface)
      jresult => object%jtarget
    end select
  end function

  function MouseActionScriptInput_jas_MouseActionScriptInputInterface_jnew(object) result(jresult)
    class(MouseActionScriptInput), target :: object
    class(MouseActionScriptInput_jas_MouseActionScriptInputInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MouseActionScriptInput'
    jresult%jtarget => object
  end function

  recursive subroutine MouseActionScriptInput_jas_MouseActionScriptInputInter_f14ba974(this, j_point)
    class(MouseActionScriptInput_jas_MouseActionScriptInputInterface), target :: this
    class(Point), target, optional :: j_point
    call this%jtarget%jm_setPoint_1(j_point)
  end subroutine

  recursive function MouseActionScriptInput_jas_MouseActionScriptInputInter_7dda5bff(this) result(jresult)
    class(MouseActionScriptInput_jas_MouseActionScriptInputInterface), target :: this
    class(Point), pointer :: jresult
    jresult => this%jtarget%jm_getPoint_0()
  end function

  recursive function MouseActionScriptInput_jas_MouseActionScriptInputInter_565151b0(this) result(jresult)
    class(MouseActionScriptInput_jas_MouseActionScriptInputInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getButtonClicks_0()
  end function

  recursive subroutine MouseActionScriptInput_jas_MouseActionScriptInputInter_1e47b9bd(this, j_buttons)
    class(MouseActionScriptInput_jas_MouseActionScriptInputInterface), target :: this
    integer(4), value :: j_buttons
    call this%jtarget%jm_setButtonClicks_1(j_buttons)
  end subroutine

  recursive subroutine MouseActionScriptInput_jas_MouseActionScriptInputInter_d92b0281(this)
    class(MouseActionScriptInput_jas_MouseActionScriptInputInterface), target :: this
    call this%jtarget%jm_log_0()
  end subroutine

  function MouseActionScriptInput_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MouseActionScriptInput_jset_NAME) then
      MouseActionScriptInput_jset_NAME = .true.
      MouseActionScriptInput_jcell_NAME = 'Mouse'
    end if
    jresult = MouseActionScriptInput_jcell_NAME
  end function

  subroutine MouseActionScriptInput_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    MouseActionScriptInput_jset_NAME = .true.
    MouseActionScriptInput_jcell_NAME = jvalue
  end subroutine

  recursive function MouseActionScriptInput_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(MouseActionScriptInput), pointer :: this
    class(Node), pointer :: j_actionNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_childNode
    class(Node), pointer :: j_mouseXNode
    character(len=:), allocatable :: j_mouseXString
    integer(4) :: j_mouseXInteger
    class(Node), pointer :: j_mouseYNode
    character(len=:), allocatable :: j_mouseYString
    integer(4) :: j_mouseYInteger
    class(Point), pointer :: j_newPoint
    character(len=:), allocatable :: j_buttons
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    integer(4) :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MouseActionScriptInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        this%f_point => Point_jnew_0()
        j_actionNode => DomSearchHelper_jm_getNode_2(MouseActionScriptInputData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNode)) then
            j_nodeList => j_actionNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_childNode => j_nodeList%jm_item_1(j_index)
                jtemp1 => j_childNode%jm_getNodeName_0()
                if ((jtemp1%jm_compareTo_1(MouseActionScriptInputData_jstatic_BUTTONS()) == 0)) then
                    j_buttons = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp3 = Integer_jm_parseInt_1(j_buttons)
                    call this%jm_setButtonClicks_1(int(jtemp3, 4))
                else
                    jtemp2 => j_childNode%jm_getNodeName_0()
                if ((jtemp2%jm_compareTo_1(MouseActionScriptInputData_jstatic_MOVE()) == 0)) then
                    j_mouseXNode => DomSearchHelper_jm_getNode_2(MouseActionScriptInputData_jstatic_MOVE_X(), j_childNode%jm_getChildNodes_0())
                    j_mouseXString = DomNodeHelper_jm_getTextNodeValue_1(j_mouseXNode)
                    j_mouseXInteger = Integer_jm_parseInt_1(j_mouseXString)
                    j_mouseYNode => DomSearchHelper_jm_getNode_2(MouseActionScriptInputData_jstatic_MOVE_Y(), j_childNode%jm_getChildNodes_0())
                    j_mouseYString = DomNodeHelper_jm_getTextNodeValue_1(j_mouseYNode)
                    j_mouseYInteger = Integer_jm_parseInt_1(j_mouseYString)
                    j_newPoint => Point_jnew_2(int(j_mouseXInteger, 4), int(j_mouseYInteger, 4))
                    call this%jm_setPoint_1(j_newPoint)
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                j_index = j_index + 1
            end do
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%jm_setAllowsChildren_1(.false.)
        this%f_mouseActionScriptInputJPanel => MouseActionScriptInputJPanel_jnew_1(MouseActionScriptInput_jas_MouseActionScriptInputInterface_jnew(this))
  end function

  recursive function MouseActionScriptInput_jnew_0() result(this)
    class(MouseActionScriptInput), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MouseActionScriptInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue ! super()
        this%f_point => Point_jnew_0()
        call this%jm_setAllowsChildren_1(.false.)
        this%f_mouseActionScriptInputJPanel => MouseActionScriptInputJPanel_jnew_1(MouseActionScriptInput_jas_MouseActionScriptInputInterface_jnew(this))
  end function

  recursive subroutine MouseActionScriptInput_jm_setPoint_1(this, j_point)
    class(MouseActionScriptInput), target :: this
    class(Point), target, optional :: j_point
        this%f_point => j_point
  end subroutine

  recursive function MouseActionScriptInput_jm_getPoint_0(this) result(jresult)
    class(MouseActionScriptInput), target :: this
    class(Point), pointer :: jresult
        jresult => this%f_point
        return
  end function

  recursive function MouseActionScriptInput_jm_getButtonClicks_0(this) result(jresult)
    class(MouseActionScriptInput), target :: this
    integer(4) :: jresult
        jresult = this%f_buttons
        return
  end function

  recursive subroutine MouseActionScriptInput_jm_setButtonClicks_1(this, j_buttons)
    class(MouseActionScriptInput), target :: this
    integer(4), value :: j_buttons
        this%f_buttons = j_buttons
  end subroutine

  recursive subroutine MouseActionScriptInput_jm_showDialog_0(this)
    class(MouseActionScriptInput), target :: this
    class(JDialog), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => this%f_mouseActionScriptInputJPanel%jm_getMouseActionJDialog_0()
        call jtemp4%jm_setVisible_1(.true.)
  end subroutine

  recursive function MouseActionScriptInput_jm_toHashMap_0(this) result(jresult)
    class(MouseActionScriptInput), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp5%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(MouseActionScriptInputData_jstatic_BUTTONS(), JR_intString(this%jm_getButtonClicks_0()))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function MouseActionScriptInput_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MouseActionScriptInput), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(Node), pointer :: j_mouseNode
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(Point), pointer :: jtemp7
    class(Point), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%BasicProfileActionScriptInput%jm_toXmlNode_1(j_document)
        j_mouseNode => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, MouseActionScriptInputData_jstatic_NAME(), this%jm_toHashMap_0())
        call j_node%jm_appendChild_1(j_mouseNode)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        jtemp7 => this%jm_getPoint_0()
        jdiscardRef => j_hashMap%jm_put_2(MouseActionScriptInputData_jstatic_MOVE_X(), JR_intString(jtemp7%f_x))
        jtemp8 => this%jm_getPoint_0()
        jdiscardRef => j_hashMap%jm_put_2(MouseActionScriptInputData_jstatic_MOVE_Y(), JR_intString(jtemp8%f_y))
        call j_mouseNode%jm_appendChild_1(ModDomHelper_jm_createNodeWithValueNodes_3(j_document, MouseActionScriptInputData_jstatic_MOVE(), j_hashMap))
        jresult => j_node
        return
  end function

  recursive subroutine MouseActionScriptInput_jm_process_1(this, j_frame)
    class(MouseActionScriptInput), target :: this
    integer(8), value :: j_frame
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call MouseInputAutomationProcessor_jm_process_1(this)
  end subroutine

  recursive subroutine MouseActionScriptInput_jm_log_0(this)
    class(MouseActionScriptInput), target :: this
    class(StringMaker), pointer :: j_buttonStringBuffer
    class(BooleanFactory), pointer :: j_booleanFactory
    class(InputRobotInterface), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_buttonStringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_buttonStringBuffer%jm_append_1('1: ')
        j_booleanFactory => BooleanFactory_jm_getInstance_0()
        if (((iand(this%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON1_MASK())) /= 0)) then
            jdiscardRef => j_buttonStringBuffer%jm_append_1(j_booleanFactory%f_TRUE_STRING)
        else
            jdiscardRef => j_buttonStringBuffer%jm_append_1(j_booleanFactory%f_FALSE_STRING)
        end if
        jdiscardRef => j_buttonStringBuffer%jm_append_1(' 2: ')
        if (((iand(this%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON2_MASK())) /= 0)) then
            jdiscardRef => j_buttonStringBuffer%jm_append_1(j_booleanFactory%f_TRUE_STRING)
        else
            jdiscardRef => j_buttonStringBuffer%jm_append_1(j_booleanFactory%f_FALSE_STRING)
        end if
        jdiscardRef => j_buttonStringBuffer%jm_append_1(' 3: ')
        if (((iand(this%jm_getButtonClicks_0(), InputEvent_jstatic_BUTTON3_MASK())) /= 0)) then
            jdiscardRef => j_buttonStringBuffer%jm_append_1(j_booleanFactory%f_TRUE_STRING)
        else
            jdiscardRef => j_buttonStringBuffer%jm_append_1(j_booleanFactory%f_FALSE_STRING)
        end if
        jtemp9 => this%jm_getInputRobotInterface_0()
        call this%f_logUtil%jm_putF_3(((((('Input Type: ' // jtemp9%jm_getName_0()) // ' Point: ') // JR_toString(this%jm_getPoint_0())) // ' Buttons Clicked: ') // j_buttonStringBuffer%jm_toString_0()), this, 'log')
  end subroutine
end module MouseActionScriptInput_m

function MouseActionScriptInput_jnew_0_jext() result(this)
  use MouseActionScriptInput_m, only: JObject, MouseActionScriptInput_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MouseActionScriptInput_jnew_0()
end function

