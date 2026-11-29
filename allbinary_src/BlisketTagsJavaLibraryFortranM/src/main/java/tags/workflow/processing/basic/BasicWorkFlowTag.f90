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
! package tags.workflow.processing.basic
module BasicWorkFlowTag_m
  use JR_m
  use DynamicObjectData_m
  use AbResponseHandler_m
  use LogUtil_m
  use StoreWorkFlowTag_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(StoreWorkFlowTag) :: BasicWorkFlowTag
  contains
    procedure :: jm_doStartTag_0 => BasicWorkFlowTag_jm_doStartTag_0
  end type


contains

  function BasicWorkFlowTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicWorkFlowTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicWorkFlowTag)
      jresult => object
    end select
  end function

  recursive function BasicWorkFlowTag_jnew_0() result(this)
    class(BasicWorkFlowTag), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicWorkFlowTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        associate (jstatic_N68586 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N68586%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function BasicWorkFlowTag_jm_doStartTag_0(this) result(jresult)
    class(BasicWorkFlowTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(HashMap), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N68745 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68745%jm_contains_1(jtemp2%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            jtemp3 => this%jm_getPropertiesHashMap_0()
            jdiscardRef => jtemp3%jm_put_2(DynamicObjectData_jstatic_NAME(), 'workflows.template.data.BasicStoreWorkFlow')
            jresult = this%StoreWorkFlowTag%jm_doStartTag_0()
            return
  end function
end module BasicWorkFlowTag_m

function BasicWorkFlowTag_jnew_0_jext() result(this)
  use BasicWorkFlowTag_m, only: JObject, BasicWorkFlowTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicWorkFlowTag_jnew_0()
end function

