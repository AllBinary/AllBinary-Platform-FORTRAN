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
! package tags.generic.order.history
module OrderHistoryTag_m
  use JR_m
  use OrderHistoryData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use OrderHistoryHelperFactory_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: OrderHistoryTag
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
    allocate(this)
    this%jclass = 'OrderHistoryTag'
    this%f_status = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue
  end function

  recursive subroutine OrderHistoryTag_jm_setStatus_1(this, j_value)
    class(OrderHistoryTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_status = j_value
  end subroutine

  recursive function OrderHistoryTag_jm_setOrderStatus_0(this) result(jresult)
    class(OrderHistoryTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(OrderHistoryHelperFactory), pointer :: jtemp1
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
            jtemp1 => OrderHistoryHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2('setOrderStatus', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function OrderHistoryTag_jm_doStartTag_0(this) result(jresult)
    class(OrderHistoryTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(HashMap), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_setName_1('Basic Order History View')
            call this%jm_setObjectFile_1('views.generic.order.history.ValidationView')
            if (associated(this%jm_getCommand_0())) then
                jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, OrderHistoryData_jstatic_SETSTATUS()) == 0)) then
                    jtemp5 => this%jm_getPropertiesHashMap_0()
                    jdiscardRef => jtemp5%jm_put_2(OrderHistoryData_jstatic_STATUS(), this%f_status)
                    jtemp6 => this%f_pageContext%jm_getOut_0()
                    call jtemp6%jm_print_1(this%jm_setOrderStatus_0())
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, GLOBALS2_jstatic_VIEW()) == 0)) then
                    continue
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module OrderHistoryTag_m

function OrderHistoryTag_jnew_0_jext() result(this)
  use OrderHistoryTag_m, only: JObject, OrderHistoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OrderHistoryTag_jnew_0()
end function

