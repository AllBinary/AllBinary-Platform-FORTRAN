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
! package tags
module StoreWorkFlowTag_m
  use JR_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use TransformInfoData_m
  use StoreTagWorkFlowHelperFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use HelperTag_m
  implicit none

  type, extends(HelperTag) :: StoreWorkFlowTag
    character(len=:), allocatable :: f_viewName
    character(len=:), allocatable :: f_viewFile
  contains
    procedure :: jm_setName_1 => StoreWorkFlowTag_jm_setName_1
    procedure :: jm_process_0 => StoreWorkFlowTag_jm_process_0
    procedure :: jm_doStartTag_0 => StoreWorkFlowTag_jm_doStartTag_0
  end type


contains

  function StoreWorkFlowTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreWorkFlowTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreWorkFlowTag)
      jresult => object
    end select
  end function

  recursive function StoreWorkFlowTag_jnew_0() result(this)
    class(StoreWorkFlowTag), pointer :: this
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
    this%jclass = 'StoreWorkFlowTag'
    this%f_viewName = ''
    this%f_viewFile = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue ! super()
        associate (jstatic_N69849 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69849%jm_contains_1(jtemp1%f_JSPTAG)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive subroutine StoreWorkFlowTag_jm_setName_1(this, j_value)
    class(StoreWorkFlowTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp2
    class(TransformInfoData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_viewName = j_value
        jtemp3 => TransformInfoData_jm_getInstance_0()
        jtemp2 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp2%jm_put_2(jtemp3%f_NAME, this%f_viewName)
  end subroutine

  recursive function StoreWorkFlowTag_jm_process_0(this) result(jresult)
    class(StoreWorkFlowTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    integer(4) :: j_result
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70142 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70142%jm_contains_1(jtemp4%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_PROCESS)
            end if
            end associate
            jtemp5 => this%jm_getHelper_0()
            j_helperClass = JR_className(jtemp5)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_PROCESS, null())
            j_result = JR_unboxInt(j_method%jm_invoke_2(this%jm_getHelper_0(), null()))
            jresult = int(j_result, 4)
            return
  end function

  recursive function StoreWorkFlowTag_jm_doStartTag_0(this) result(jresult)
    class(StoreWorkFlowTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70706 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70706%jm_contains_1(jtemp7%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            call this%jm_setHelper_0()
            jresult = this%jm_process_0()
            return
  end function
end module StoreWorkFlowTag_m

function StoreWorkFlowTag_jnew_0_jext() result(this)
  use StoreWorkFlowTag_m, only: JObject, StoreWorkFlowTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StoreWorkFlowTag_jnew_0()
end function

