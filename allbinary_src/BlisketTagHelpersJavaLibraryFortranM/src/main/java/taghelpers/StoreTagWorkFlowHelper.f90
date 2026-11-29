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
! package taghelpers
module StoreTagWorkFlowHelper_m
  use JR_m
  use HashMap_m
  use TagHelper_m
  use LogUtil_m
  use StoreTagWorkFlowFactory_m
  use StoreWorkFlowInterface_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  implicit none

  type, extends(TagHelper) :: StoreTagWorkFlowHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(StoreWorkFlowInterface), pointer :: f_storeWorkFlowInterface => null()
  contains
    procedure :: jm_process_0 => StoreTagWorkFlowHelper_jm_process_0
  end type


contains

  function StoreTagWorkFlowHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreTagWorkFlowHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreTagWorkFlowHelper)
      jresult => object
    end select
  end function

  recursive function StoreTagWorkFlowHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(StoreTagWorkFlowHelper), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StoreTagWorkFlowFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreTagWorkFlowHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
        associate (jstatic_N69382 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69382%jm_contains_1(jtemp1%f_TAGHELPER)) then
            call this%f_logUtil%jm_putF_3(('Properties: ' // j_hashMap%jm_toString_0()), this, 'StoreTagWorkFlowHelper()')
        end if
        end associate
        jtemp2 => StoreTagWorkFlowFactory_jm_getInstance_0()
        this%f_storeWorkFlowInterface => jtemp2%jm_getInstance_3(this%f_abeClientInformation, j_hashMap, j_pageContext)
  end function

  recursive function StoreTagWorkFlowHelper_jm_process_0(this) result(jresult)
    class(StoreTagWorkFlowHelper), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N69658 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69658%jm_contains_1(jtemp3%f_TAGHELPER)) then
                call this%f_logUtil%jm_putF_3('Process', this, this%f_commonStrings%f_PROCESS)
            end if
            end associate
            jresult = this%f_storeWorkFlowInterface%jm_process_0()
            return
  end function
end module StoreTagWorkFlowHelper_m

