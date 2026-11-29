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
! package org.allbinary.business.user.commerce.money.payment.types
module BasicPaymentTypeUtil_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicPaymentType_m
  use String_m
  implicit none

  type, extends(JObject) :: BasicPaymentTypeUtil
    class(BasicArrayList), pointer :: f_paymentTypeVector => null()
  contains
    procedure :: jm_add_1 => BasicPaymentTypeUtil_jm_add_1
    procedure :: jm_get_1 => BasicPaymentTypeUtil_jm_get_1
    procedure :: jm_isContain_1 => BasicPaymentTypeUtil_jm_isContain_1
    procedure :: jm_difference_1 => BasicPaymentTypeUtil_jm_difference_1
  end type

  class(BasicPaymentTypeUtil), pointer, save :: BasicPaymentTypeUtil_jcell_instance => null()
  logical, save :: BasicPaymentTypeUtil_jset_instance = .false.

contains

  function BasicPaymentTypeUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicPaymentTypeUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicPaymentTypeUtil)
      jresult => object
    end select
  end function

  function BasicPaymentTypeUtil_jstatic_instance() result(jresult)
    class(BasicPaymentTypeUtil), pointer :: jresult
    if (.not. BasicPaymentTypeUtil_jset_instance) then
      BasicPaymentTypeUtil_jset_instance = .true.
      BasicPaymentTypeUtil_jcell_instance => BasicPaymentTypeUtil_jnew_0()
    end if
    jresult => BasicPaymentTypeUtil_jcell_instance
  end function

  subroutine BasicPaymentTypeUtil_jsetstatic_instance(jvalue)
    class(BasicPaymentTypeUtil), target, optional :: jvalue
    BasicPaymentTypeUtil_jset_instance = .true.
    if (present(jvalue)) then
      BasicPaymentTypeUtil_jcell_instance => jvalue
    else
      BasicPaymentTypeUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicPaymentTypeUtil_jnew_0() result(this)
    class(BasicPaymentTypeUtil), pointer :: this
    allocate(this)
    this%jclass = 'BasicPaymentTypeUtil'
    this%f_paymentTypeVector => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function BasicPaymentTypeUtil_jm_getInstance_0() result(jresult)
    class(BasicPaymentTypeUtil), pointer :: jresult
        jresult => BasicPaymentTypeUtil_jstatic_instance()
        return
  end function

  recursive subroutine BasicPaymentTypeUtil_jm_add_1(this, j_paymentType)
    class(BasicPaymentTypeUtil), target :: this
    class(BasicPaymentType), target, optional :: j_paymentType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_paymentTypeVector%jm_add_1(j_paymentType)
  end subroutine

  recursive function BasicPaymentTypeUtil_jm_get_1(this, j_paymentTypeString) result(jresult)
    class(BasicPaymentTypeUtil), target :: this
    character(len=*), intent(in) :: j_paymentTypeString
    class(BasicPaymentType), pointer :: jresult
    integer(4) :: j_size
    class(BasicPaymentType), pointer :: j_paymentType
    integer(4) :: j_i
    character(len=:), allocatable :: jtemp1
        j_size = this%f_paymentTypeVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_paymentType => BasicPaymentType_jcast(this%f_paymentTypeVector%jm_get_1(j_i))
            jtemp1 = j_paymentType%jm_getName_0()
            if ((JR_compareTo(jtemp1, j_paymentTypeString) == 0)) then
                jresult => j_paymentType
                return
            end if
            j_i = j_i + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function BasicPaymentTypeUtil_jm_isContain_1(this, j_paymentType) result(jresult)
    class(BasicPaymentTypeUtil), target :: this
    class(BasicPaymentType), target, optional :: j_paymentType
    logical :: jresult
        jresult = this%f_paymentTypeVector%jm_contains_1(j_paymentType)
        return
  end function

  recursive function BasicPaymentTypeUtil_jm_difference_1(this, j_a_PaymentTypeVector) result(jresult)
    class(BasicPaymentTypeUtil), target :: this
    class(BasicArrayList), target, optional :: j_a_PaymentTypeVector
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_diff
    integer(4) :: j_size
    class(BasicPaymentType), pointer :: j_paymentType
    integer(4) :: j_i
        j_diff => BasicArrayListD_jnew_0()
        j_size = this%f_paymentTypeVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_paymentType => BasicPaymentType_jcast(this%f_paymentTypeVector%jm_get_1(j_i))
            if ((.not. j_a_PaymentTypeVector%jm_contains_1(j_paymentType))) then
                jdiscardBoolean = j_diff%jm_add_1(j_paymentType)
            end if
            j_i = j_i + 1
        end do
        jresult => j_diff
        return
  end function
end module BasicPaymentTypeUtil_m

