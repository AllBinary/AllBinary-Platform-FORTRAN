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
! package admin.taghelpers
module WorkFlowRequestHelper_m
  use JR_m
  use HashMap_m
  use WorkFlowEntityFactory_m
  use LogUtil_m
  use NewWorkFlowFactory_m
  use WorkFlowData_m
  use WorkFlowInterface_m
  use StringUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ModifyTable_m
  use WorkFlowEntity_m
  implicit none

  type, extends(ModifyTable) :: WorkFlowRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(WorkFlowInterface), pointer :: f_workFlowInterface => null()
  contains
    procedure :: jm_delete_0 => WorkFlowRequestHelper_jm_delete_0
    procedure :: jm_insert_0 => WorkFlowRequestHelper_jm_insert_0
    procedure :: jm_update_0 => WorkFlowRequestHelper_jm_update_0
  end type


contains

  function WorkFlowRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowRequestHelper)
      jresult => object
    end select
  end function

  recursive function WorkFlowRequestHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(WorkFlowRequestHelper), pointer :: this
    class(NewWorkFlowFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'WorkFlowRequestHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
        jtemp1 => NewWorkFlowFactory_jm_getInstance_0()
        this%f_workFlowInterface => jtemp1%jm_getInstance_3(this%f_abeClientInformation, j_hashMap, j_pageContext)
  end function

  recursive function WorkFlowRequestHelper_jm_delete_0(this) result(jresult)
    class(WorkFlowRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(WorkFlowEntity), pointer :: jtemp2
    class(WorkFlowEntityFactory), pointer :: jtemp3
    class(WorkFlowData), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(WorkFlowData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringUtil => StringUtil_jm_getInstance_0()
            jtemp3 => WorkFlowEntityFactory_jm_getInstance_0()
            jtemp2 => jtemp3%jm_create2_0()
            call jtemp2%jm_delete_2(this%f_workFlowInterface%jm_getName_0(), j_stringUtil%f_EMPTY_STRING)
            jtemp4 => WorkFlowData_jm_getInstance_0()
            j_success = (((('Successfully Removed the workflow with ' // jtemp4%f_NAME) // '= ') // this%f_workFlowInterface%jm_getName_0()) // ' from ')
            associate (jstatic_N70723 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70723%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'delete()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function WorkFlowRequestHelper_jm_insert_0(this) result(jresult)
    class(WorkFlowRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'New User Successfully added to the Users Table'
            associate (jstatic_N71422 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71422%jm_contains_1(jtemp9%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'add()')
            end if
            end associate
            jresult = j_success
            return
  end function

  recursive function WorkFlowRequestHelper_jm_update_0(this) result(jresult)
    class(WorkFlowRequestHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_success = 'Updated WorkFlow Successfully'
            associate (jstatic_N71809 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71809%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'update()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module WorkFlowRequestHelper_m

