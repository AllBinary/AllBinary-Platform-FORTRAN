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
module PaymentGatewayTag_m
  use JR_m
  use PaymentGatewayHelperFactory_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: PaymentGatewayTag
  contains
    procedure :: jm_process_0 => PaymentGatewayTag_jm_process_0
    procedure :: jm_doStartTag_0 => PaymentGatewayTag_jm_doStartTag_0
  end type


contains

  function PaymentGatewayTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayTag)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayTag_jnew_0() result(this)
    class(PaymentGatewayTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGatewayTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        call this%jm_setTagHelperFactory_1(PaymentGatewayHelperFactory_jas_TagHelperFactoryInterface_jnew(PaymentGatewayHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(PaymentGatewayHelperFactory_jas_TagHelperFactoryInterface_jnew(PaymentGatewayHelperFactory_jnew_0()))
  end function

  recursive function PaymentGatewayTag_jm_process_0(this) result(jresult)
    class(PaymentGatewayTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    class(PaymentGatewayHelperFactory), pointer :: jtemp1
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
            jtemp1 => PaymentGatewayHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_PROCESS, null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function PaymentGatewayTag_jm_doStartTag_0(this) result(jresult)
    class(PaymentGatewayTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: j_output
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(JObject), pointer :: jtemp6
    character(len=:), allocatable :: jtemp7
    logical :: jsc_N70788
    logical :: jsc_N70792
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
                jtemp3 = this%jm_getCommand_0()
                jsc_N70792 = (JR_compareTo(jtemp3, GLOBALS2_jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0)
                if (.not. jsc_N70792) then
                    jtemp4 = this%jm_getCommand_0()
                    jsc_N70792 = (JR_compareTo(jtemp4, GLOBALS2_jstatic_AUTHORIZEORDERANDEVALBODY()) == 0)
                end if
                jsc_N70788 = jsc_N70792
                if (.not. jsc_N70788) then
                    jtemp5 = this%jm_getCommand_0()
                    jsc_N70788 = (JR_compareTo(jtemp5, GLOBALS2_jstatic_AUTHORIZEFORMEVALBODYONERROR()) == 0)
                end if
                if (jsc_N70788) then
                    j_output = this%jm_process_0()
                    block
                        jtemp6 => this%f_pageContext%jm_getOut_0()
                        call jtemp6%jm_print_1((j_output // '<br />'))
                    end block
                    jtemp7 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp7, GLOBALS2_jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0)) then
                        jresult = this%f_SKIP_BODY
                        return
                    else
                        jresult = this%f_EVAL_BODY_INCLUDE
                        return
                    end if
                else
                    jresult = this%TableTag%jm_doStartTag_0()
                    return
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module PaymentGatewayTag_m

function PaymentGatewayTag_jnew_0_jext() result(this)
  use PaymentGatewayTag_m, only: JObject, PaymentGatewayTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentGatewayTag_jnew_0()
end function

