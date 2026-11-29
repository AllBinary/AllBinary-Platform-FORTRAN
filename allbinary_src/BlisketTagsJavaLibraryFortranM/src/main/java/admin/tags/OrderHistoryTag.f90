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
! package admin.tags
module OrderHistoryTag_m
  use JR_m
  use OrderHistoryHelperFactory_m
  use OrderHistoryRequestHelperFactory_m
  use OrderHistoryData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: OrderHistoryTag
    character(len=:), allocatable :: f_status
  contains
    procedure :: jm_setStatus_1 => OrderHistoryTag_jm_setStatus_1
    procedure :: jm_setOrderStatus_0 => OrderHistoryTag_jm_setOrderStatus_0
    procedure :: jm_doStartTag_0 => OrderHistoryTag_jm_doStartTag_0
  end type


contains

  function OrderHistoryTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryTag)
      jresult => object
    end select
  end function

  recursive function OrderHistoryTag_jnew_0() result(this)
    class(OrderHistoryTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OrderHistoryTag'
    this%f_status = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setTagHelperFactory_1(OrderHistoryHelperFactory_jas_TagHelperFactoryInterface_jnew(OrderHistoryHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(OrderHistoryRequestHelperFactory_jas_TagHelperFactoryI_0d7cd16d(OrderHistoryRequestHelperFactory_jnew_0()))
  end function

  recursive subroutine OrderHistoryTag_jm_setStatus_1(this, j_value)
    class(OrderHistoryTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_status = j_value
  end subroutine

  recursive function OrderHistoryTag_jm_setOrderStatus_0(this) result(jresult)
    class(OrderHistoryTag), target :: this
    character(len=:), allocatable :: jresult
    class(HttpServletRequest), pointer :: j_request
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    type(JRef), allocatable :: j_methodParams(:)
    class(Method), pointer :: j_method
    type(JRef), allocatable :: j_methodArgs(:)
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(OrderHistoryRequestHelperFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_request => HttpServletRequest_jcast(this%f_pageContext%jm_getRequest_0())
            jtemp1 => OrderHistoryRequestHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            if (.false.) then
                j_helperClass = JR_className(j_anyType)
                j_method => j_helperClass%jm_getMethod_2('setOrderStatus', null())
                j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
                jresult = j_result
                return
            else
                j_helperClass = JR_className(j_anyType)
                j_methodParams = [JString :: JString(JR_className(this%f_status))]
                j_method => j_helperClass%jm_getMethod_2('setOrderStatus', j_methodParams)
                j_methodArgs = [JRef :: JRef(this%f_status)]
                j_result = JR_toString(j_method%jm_invoke_2(j_anyType, j_methodArgs))
                jresult = j_result
                return
            end if
  end function

  recursive function OrderHistoryTag_jm_doStartTag_0(this) result(jresult)
    class(OrderHistoryTag), target :: this
    integer(4) :: jresult
    class(HashMap), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%jm_isEnabled_0()) then
                if (associated(this%jm_getCommand_0())) then
                    jtemp3 => this%jm_getPropertiesHashMap_0()
                    jdiscardRef => jtemp3%jm_put_2(OrderHistoryData_jstatic_STATUS(), this%f_status)
                    jtemp4 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp4, OrderHistoryData_jstatic_SETSTATUS()) == 0)) then
                        jdiscardString = this%jm_setOrderStatus_0()
                    else
                        jresult = this%TableTag%jm_doStartTag_0()
                        return
                    end if
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module OrderHistoryTag_m

function OrderHistoryTag_jnew_0_jext() result(this)
  use OrderHistoryTag_m, only: JObject, OrderHistoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OrderHistoryTag_jnew_0()
end function

