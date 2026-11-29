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
! package tags.generic.payment
module PaymentTag_m
  use JR_m
  use PaymentData_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: PaymentTag
  contains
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
    allocate(this)
    this%jclass = 'PaymentTag'
        continue
  end function

  recursive function PaymentTag_jm_doStartTag_0(this) result(jresult)
    class(PaymentTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    logical :: jsc_N67632
    logical :: jsc_N67636
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_setName_1('Basic Payment View')
            call this%jm_setObjectFile_1('views.generic.payment.ValidationView')
            if (associated(this%jm_getCommand_0())) then
                jtemp1 = this%jm_getCommand_0()
                jsc_N67636 = (JR_compareTo(jtemp1, PaymentData_jstatic_VIEW()) == 0)
                if (.not. jsc_N67636) then
                    jtemp2 = this%jm_getCommand_0()
                    jsc_N67636 = (JR_compareTo(jtemp2, PaymentData_jstatic_CHANGE()) == 0)
                end if
                jsc_N67632 = jsc_N67636
                if (.not. jsc_N67632) then
                    jtemp3 = this%jm_getCommand_0()
                    jsc_N67632 = (JR_compareTo(jtemp3, PaymentData_jstatic_ADDNEW()) == 0)
                end if
                if (jsc_N67632) then
                    continue
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, this%f_commonStrings%f_INSERT) == 0)) then
                    continue
                else
                    jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, this%f_commonStrings%f_DELETE) == 0)) then
                    jresult = this%f_EVAL_BODY_INCLUDE
                    return
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, PaymentData_jstatic_SELECT()) == 0)) then
                    jresult = this%f_EVAL_BODY_INCLUDE
                    return
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module PaymentTag_m

function PaymentTag_jnew_0_jext() result(this)
  use PaymentTag_m, only: JObject, PaymentTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PaymentTag_jnew_0()
end function

