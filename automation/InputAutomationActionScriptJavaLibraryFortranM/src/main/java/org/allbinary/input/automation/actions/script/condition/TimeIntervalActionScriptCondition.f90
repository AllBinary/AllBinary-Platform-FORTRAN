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
module TimeIntervalActionScriptCondition_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use TimeDelayHelper_m
  use Document_m
  use Node_m
  use NodeList_m
  use Integer_m
  use Long_m
  use BasicProfileActionScriptCondition_m
  use TimeIntervalActionScriptConditionInterface_m
  use TimeIntervalActionScriptConditionJPanel_m
  use TimeIntervalActionScriptConditionData_m
  implicit none

  type, extends(BasicProfileActionScriptCondition) :: TimeIntervalActionScriptCondition
    class(TimeIntervalActionScriptConditionJPanel), pointer :: f_timeIntervalActionScriptConditionJPanel => null()
    class(TimeDelayHelper), pointer :: f_timeHelper => null()
  contains
    procedure :: jm_init_0 => TimeIntervalActionScriptCondition_jm_init_0
    procedure :: jm_showDialog_0 => TimeIntervalActionScriptCondition_jm_showDialog_0
    procedure :: jm_toHashMap_0 => TimeIntervalActionScriptCondition_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => TimeIntervalActionScriptCondition_jm_toXmlNode_1
    procedure :: jm_log_0 => TimeIntervalActionScriptCondition_jm_log_0
    procedure :: jm_getTimeDelayHelper_0 => TimeIntervalActionScriptCondition_jm_getTimeDelayHelper_0
    procedure :: jm_setTimeDelayHelper_1 => TimeIntervalActionScriptCondition_jm_setTimeDelayHelper_1
    procedure :: jm_shouldProcess_1 => TimeIntervalActionScriptCondition_jm_shouldProcess_1
  end type

  ! TimeIntervalActionScriptCondition used as a TimeIntervalActionScriptConditionInterface
  type, extends(TimeIntervalActionScriptConditionInterface) :: TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bb4645ab
    class(TimeIntervalActionScriptCondition), pointer :: jtarget => null()
  contains
    procedure :: jm_log_0 => TimeIntervalActionScriptCondition_jas_TimeIntervalActi_c2f13c0d
    procedure :: jm_getTimeDelayHelper_0 => TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bc64aae7
  end type

  character(len=:), allocatable, save :: TimeIntervalActionScriptCondition_jcell_NAME
  logical, save :: TimeIntervalActionScriptCondition_jset_NAME = .false.

contains

  function TimeIntervalActionScriptCondition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeIntervalActionScriptCondition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeIntervalActionScriptCondition)
      jresult => object
    class is (TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bb4645ab)
      jresult => object%jtarget
    end select
  end function

  function TimeIntervalActionScriptCondition_jas_TimeIntervalActi_48161f0a(object) result(jresult)
    class(TimeIntervalActionScriptCondition), target :: object
    class(TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bb4645ab), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TimeIntervalActionScriptCondition'
    jresult%jtarget => object
  end function

  recursive subroutine TimeIntervalActionScriptCondition_jas_TimeIntervalActi_c2f13c0d(this)
    class(TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bb4645ab), target :: this
    call this%jtarget%jm_log_0()
  end subroutine

  recursive function TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bc64aae7(this) result(jresult)
    class(TimeIntervalActionScriptCondition_jas_TimeIntervalActi_bb4645ab), target :: this
    class(TimeDelayHelper), pointer :: jresult
    jresult => this%jtarget%jm_getTimeDelayHelper_0()
  end function

  function TimeIntervalActionScriptCondition_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TimeIntervalActionScriptCondition_jset_NAME) then
      TimeIntervalActionScriptCondition_jset_NAME = .true.
      TimeIntervalActionScriptCondition_jcell_NAME = 'Time Interval'
    end if
    jresult = TimeIntervalActionScriptCondition_jcell_NAME
  end function

  subroutine TimeIntervalActionScriptCondition_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TimeIntervalActionScriptCondition_jset_NAME = .true.
    TimeIntervalActionScriptCondition_jcell_NAME = jvalue
  end subroutine

  recursive function TimeIntervalActionScriptCondition_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(TimeIntervalActionScriptCondition), pointer :: this
    class(Node), pointer :: j_actionNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_childNode
    character(len=:), allocatable :: j_interval
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeIntervalActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        j_actionNode => DomSearchHelper_jm_getNode_2(TimeIntervalActionScriptConditionData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNode)) then
            j_nodeList => j_actionNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_childNode => j_nodeList%jm_item_1(j_index)
                jtemp1 => j_childNode%jm_getNodeName_0()
                if ((jtemp1%jm_compareTo_1(TimeIntervalActionScriptConditionData_jstatic_TIME()) == 0)) then
                    j_interval = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    call this%jm_setTimeDelayHelper_1(TimeDelayHelper_jnew_1(Integer_jm_parseInt_1(j_interval)))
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

  recursive function TimeIntervalActionScriptCondition_jnew_0() result(this)
    class(TimeIntervalActionScriptCondition), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TimeIntervalActionScriptCondition'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        call this%jm_setTimeDelayHelper_1(TimeDelayHelper_jnew_1(0))
        call this%jm_init_0()
  end function

  recursive subroutine TimeIntervalActionScriptCondition_jm_init_0(this)
    class(TimeIntervalActionScriptCondition), target :: this
        this%f_timeIntervalActionScriptConditionJPanel => TimeIntervalActionScriptConditionJPanel_jnew_1(TimeIntervalActionScriptCondition_jas_TimeIntervalActi_48161f0a(this))
  end subroutine

  recursive subroutine TimeIntervalActionScriptCondition_jm_showDialog_0(this)
    class(TimeIntervalActionScriptCondition), target :: this
    class(JDialog), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%f_timeIntervalActionScriptConditionJPanel%jm_getTimeIntervalActionJDialog_0()
        call jtemp2%jm_setVisible_1(.true.)
  end subroutine

  recursive function TimeIntervalActionScriptCondition_jm_toHashMap_0(this) result(jresult)
    class(TimeIntervalActionScriptCondition), target :: this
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
        jdiscardRef => j_hashMap%jm_put_2(TimeIntervalActionScriptConditionData_jstatic_TIME(), JR_intString(this%f_timeHelper%f_delay))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function TimeIntervalActionScriptCondition_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TimeIntervalActionScriptCondition), target :: this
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
        call j_node%jm_appendChild_1(ModDomHelper_jm_createNodeWithValueNodes_3(j_document, TimeIntervalActionScriptConditionData_jstatic_NAME(), this%jm_toHashMap_0()))
        jresult => j_node
        return
  end function

  recursive subroutine TimeIntervalActionScriptCondition_jm_log_0(this)
    class(TimeIntervalActionScriptCondition), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Time Interval: ' // JR_intString(this%f_timeHelper%f_delay)), this, 'log')
  end subroutine

  recursive function TimeIntervalActionScriptCondition_jm_getTimeDelayHelper_0(this) result(jresult)
    class(TimeIntervalActionScriptCondition), target :: this
    class(TimeDelayHelper), pointer :: jresult
        jresult => this%f_timeHelper
        return
  end function

  recursive subroutine TimeIntervalActionScriptCondition_jm_setTimeDelayHelper_1(this, j_timeHelper)
    class(TimeIntervalActionScriptCondition), target :: this
    class(TimeDelayHelper), target, optional :: j_timeHelper
        this%f_timeHelper => j_timeHelper
  end subroutine

  recursive function TimeIntervalActionScriptCondition_jm_shouldProcess_1(this, j_frame) result(jresult)
    class(TimeIntervalActionScriptCondition), target :: this
    integer(8), value :: j_frame
    logical :: jresult
    class(TimeDelayHelper), pointer :: j_timeHelper
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_timeHelper => this%jm_getTimeDelayHelper_0()
        if (j_timeHelper%jm_isTimeTNT_0()) then
            call j_timeHelper%jm_setStartTimeTNT_0()
            jresult = this%BasicProfileActionScriptCondition%jm_shouldProcess_1(j_frame)
            return
        end if
        jresult = .false.
        return
  end function
end module TimeIntervalActionScriptCondition_m

function TimeIntervalActionScriptCondition_jnew_0_jext() result(this)
  use TimeIntervalActionScriptCondition_m, only: JObject, TimeIntervalActionScriptCondition_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TimeIntervalActionScriptCondition_jnew_0()
end function

