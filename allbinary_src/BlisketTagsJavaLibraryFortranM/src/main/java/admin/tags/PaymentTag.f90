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
module PaymentTag_m
  use JR_m
  use HashMap_m
  use PaymentHelperFactory_m
  use StoreFrontData_m
  use PaymentData_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: PaymentTag
    character(len=:), allocatable :: f_storeName
  contains
    procedure :: jm_setStoreName_1 => PaymentTag_jm_setStoreName_1
    procedure :: jm_select_0 => PaymentTag_jm_select_0
    procedure :: jm_doStartTag_0 => PaymentTag_jm_doStartTag_0
  end type


contains

  function PaymentTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentTag)
      jresult => object
    end select
  end function

  recursive function PaymentTag_jnew_0() result(this)
    class(PaymentTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentTag'
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        call this%jm_setTagHelperFactory_1(PaymentHelperFactory_jas_TagHelperFactoryInterface_jnew(PaymentHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(PaymentHelperFactory_jas_TagHelperFactoryInterface_jnew(PaymentHelperFactory_jnew_0()))
  end function

  recursive subroutine PaymentTag_jm_setStoreName_1(this, j_value)
    class(PaymentTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function PaymentTag_jm_select_0(this) result(jresult)
    class(PaymentTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(PaymentHelperFactory), pointer :: jtemp1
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
            jtemp1 => PaymentHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('select', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function PaymentTag_jm_doStartTag_0(this) result(jresult)
    class(PaymentTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_output
    class(StdUtil), pointer :: jtemp3
    class(StoreFrontData), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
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
                jtemp3 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp3%jm_createHashMap_0()
                jtemp4 => StoreFrontData_jm_getInstance_0()
                jdiscardRef => this%f_propertiesHashMap%jm_put_2(jtemp4%f_NAME, this%f_storeName)
                if (associated(this%jm_getCommand_0())) then
                    jtemp5 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp5, PaymentData_jstatic_SELECT()) == 0)) then
                        j_output = this%jm_select_0()
                        associate (jstatic_N72137 => LogConfigTypes_jstatic_LOGGING())
                        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N72137%jm_contains_1(jtemp6%f_JSPTAGEXTRAOUTPUT)) then
                            jtemp7 => this%f_pageContext%jm_getOut_0()
                            call jtemp7%jm_print_1((j_output // '<br />'))
                        end if
                        end associate
                        jresult = this%f_EVAL_BODY_INCLUDE
                        return
                    else
                        jresult = this%TableTag%jm_doStartTag_0()
                        return
                    end if
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module PaymentTag_m

function PaymentTag_jnew_0_jext() result(this)
  use PaymentTag_m, only: JObject, PaymentTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentTag_jnew_0()
end function

