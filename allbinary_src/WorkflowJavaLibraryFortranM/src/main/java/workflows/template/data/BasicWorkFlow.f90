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
! package workflows.template.data
module BasicWorkFlow_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use WorkFlowData_m
  use WorkFlowInterface_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformFactory_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Boolean_m
  implicit none

  type, extends(WorkFlowInterface) :: BasicWorkFlow
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(ValidationComponentInterface), pointer :: f_validationDomNodeInterface => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
  contains
    procedure :: jm_getName_0 => BasicWorkFlow_jm_getName_0
    procedure :: jm_getPropertiesHashMap_0 => BasicWorkFlow_jm_getPropertiesHashMap_0
    procedure :: jm_getPageContext_0 => BasicWorkFlow_jm_getPageContext_0
    procedure :: jm_process_0 => BasicWorkFlow_jm_process_0
  end type


contains

  function BasicWorkFlow_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicWorkFlow), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicWorkFlow)
      jresult => object
    end select
  end function

  recursive function BasicWorkFlow_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicWorkFlow), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(TransformFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicWorkFlow'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    
        associate (jstatic_N70284 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70284%jm_contains_1(jtemp1%f_WORKFLOW)) then
            call this%f_logUtil%jm_putF_3(('Properties: ' // j_propertiesHashMap%jm_toString_0()), this, 'BasicWorkFlow()')
        end if
        end associate
        this%f_propertiesHashMap => j_propertiesHashMap
        this%f_pageContext => j_pageContext
        jtemp2 => TransformFactory_jm_getInstance_0()
        this%f_validationDomNodeInterface => ValidationComponentInterface_jcast(jtemp2%jm_getInstance_3(this%f_abeClientInformation, j_propertiesHashMap, j_pageContext))
  end function

  recursive function BasicWorkFlow_jm_getName_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: jtemp3
    class(WorkFlowData), pointer :: jtemp4
        jtemp4 => WorkFlowData_jm_getInstance_0()
        jtemp3 => this%jm_getPropertiesHashMap_0()
        jresult = JR_toString(jtemp3%jm_get_1(jtemp4%f_NAME))
        return
  end function

  recursive function BasicWorkFlow_jm_getPropertiesHashMap_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_propertiesHashMap
        return
  end function

  recursive function BasicWorkFlow_jm_getPageContext_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    class(PageContext), pointer :: jresult
        jresult => this%f_pageContext
        return
  end function

  recursive function BasicWorkFlow_jm_process_0(this) result(jresult)
    class(BasicWorkFlow), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp5
    logical :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70809 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70809%jm_contains_1(jtemp5%f_WORKFLOW)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_PROCESS)
        end if
        end associate
        jtemp6 = this%f_validationDomNodeInterface%jm_isValid_0()
        if (jtemp6) then
            jtemp8 => this%f_pageContext%jm_getOut_0()
            call jtemp8%jm_print_1(this%f_validationDomNodeInterface%jm_view_0())
            jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
            return
        else
            jtemp7 => this%f_pageContext%jm_getOut_0()
            call jtemp7%jm_print_1(this%f_validationDomNodeInterface%jm_validationInfo_0())
            jresult = TagSupport_jstatic_SKIP_BODY()
            return
        end if
  end function
end module BasicWorkFlow_m

