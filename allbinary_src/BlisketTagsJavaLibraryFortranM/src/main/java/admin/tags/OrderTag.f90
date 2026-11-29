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
module OrderTag_m
  use JR_m
  use HashMap_m
  use OrderHelperFactory_m
  use StoreFrontData_m
  use PaymentGatewayData_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(CustomTagSupport) :: OrderTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_storeName
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_setCommand_1 => OrderTag_jm_setCommand_1
    procedure :: jm_setStoreName_1 => OrderTag_jm_setStoreName_1
    procedure :: jm_process_0 => OrderTag_jm_process_0
    procedure :: jm_setPaymentGateway_0 => OrderTag_jm_setPaymentGateway_0
    procedure :: jm_doStartTag_0 => OrderTag_jm_doStartTag_0
  end type


contains

  function OrderTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderTag)
      jresult => object
    end select
  end function

  recursive function OrderTag_jnew_0() result(this)
    class(OrderTag), pointer :: this
    allocate(this)
    this%jclass = 'OrderTag'
    this%f_command = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue
  end function

  recursive subroutine OrderTag_jm_setCommand_1(this, j_command)
    class(OrderTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine OrderTag_jm_setStoreName_1(this, j_value)
    class(OrderTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function OrderTag_jm_process_0(this) result(jresult)
    class(OrderTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(OrderHelperFactory), pointer :: jtemp1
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
            jtemp1 => OrderHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_PROCESS, null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function OrderTag_jm_setPaymentGateway_0(this) result(jresult)
    class(OrderTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    logical :: j_result
    character(len=:), allocatable :: j_error
    class(OrderHelperFactory), pointer :: jtemp3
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
            jtemp3 => OrderHelperFactory_jnew_0()
            j_anyType => jtemp3%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('setPaymentGateway', null())
            j_result = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function OrderTag_jm_doStartTag_0(this) result(jresult)
    class(OrderTag), target :: this
    integer(4) :: jresult
    class(StdUtil), pointer :: jtemp5
    class(StoreFrontData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (.true.) then
                jtemp5 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp5%jm_createHashMap_0()
                jtemp6 => StoreFrontData_jm_getInstance_0()
                jdiscardRef => this%f_propertiesHashMap%jm_put_2(jtemp6%f_NAME, this%f_storeName)
                if ((JR_compareTo(this%f_command, GLOBALS2_jstatic_PROCESS()) == 0)) then
                    jdiscardString = this%jm_process_0()
                else
                    associate (jstatic_N72871 => PaymentGatewayData_jstatic_NAME())
                if ((JR_compareTo(this%f_command, JR_toString(jstatic_N72871)) == 0)) then
                    if (JR_same(this%jm_setPaymentGateway_0(), .true.)) then
                        jresult = TagSupport_jstatic_EVAL_BODY_INCLUDE()
                        return
                    end if
                end if
                end associate
                end if
            end if
            jresult = TagSupport_jstatic_SKIP_BODY()
            return
  end function
end module OrderTag_m

function OrderTag_jnew_0_jext() result(this)
  use OrderTag_m, only: JObject, OrderTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OrderTag_jnew_0()
end function

