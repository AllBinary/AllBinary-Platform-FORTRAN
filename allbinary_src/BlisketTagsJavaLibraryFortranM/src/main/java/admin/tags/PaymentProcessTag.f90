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
module PaymentProcessTag_m
  use JR_m
  use PaymentProcessHelperFactory_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: PaymentProcessTag
  contains
    procedure :: jm_process_0 => PaymentProcessTag_jm_process_0
    procedure :: jm_doStartTag_0 => PaymentProcessTag_jm_doStartTag_0
  end type


contains

  function PaymentProcessTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessTag)
      jresult => object
    end select
  end function

  recursive function PaymentProcessTag_jnew_0() result(this)
    class(PaymentProcessTag), pointer :: this
    allocate(this)
    this%jclass = 'PaymentProcessTag'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function PaymentProcessTag_jm_process_0(this) result(jresult)
    class(PaymentProcessTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_helperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    class(PaymentProcessHelperFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => PaymentProcessHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_helperClass = JR_className(j_anyType)
            j_method => j_helperClass%jm_getMethod_2(this%f_commonStrings%f_PROCESS, null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function PaymentProcessTag_jm_doStartTag_0(this) result(jresult)
    class(PaymentProcessTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(JObject), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
    logical :: jsc_N70867
    logical :: jsc_N70871
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 = this%jm_getCommand_0()
            jsc_N70871 = (JR_compareTo(jtemp4, GLOBALS2_jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0)
            if (.not. jsc_N70871) then
                jtemp5 = this%jm_getCommand_0()
                jsc_N70871 = (JR_compareTo(jtemp5, GLOBALS2_jstatic_AUTHORIZEORDERANDEVALBODY()) == 0)
            end if
            jsc_N70867 = jsc_N70871
            if (.not. jsc_N70867) then
                jtemp6 = this%jm_getCommand_0()
                jsc_N70867 = (JR_compareTo(jtemp6, GLOBALS2_jstatic_AUTHORIZEFORMEVALBODYONERROR()) == 0)
            end if
            if (jsc_N70867) then
                jtemp7 => this%f_pageContext%jm_getOut_0()
                call jtemp7%jm_print_1((JR_toString(this%jm_process_0()) // '<br />'))
                jtemp8 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp8, GLOBALS2_jstatic_AUTHORIZEORDEREVALBODYONERROR()) == 0)) then
                    jresult = this%f_SKIP_BODY
                return
                else
                    jresult = this%f_EVAL_BODY_INCLUDE
                return
                end if
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end function
end module PaymentProcessTag_m

function PaymentProcessTag_jnew_0_jext() result(this)
  use PaymentProcessTag_m, only: JObject, PaymentProcessTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentProcessTag_jnew_0()
end function

