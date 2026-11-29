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
module PaymentType_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use PaymentGatewayData_m
  use PaymentProcessorInterfaceFactoryInterface_m
  use PaymentTransactionInterfaceFactoryInterface_m
  use StdUtil_m
  use BasicPaymentType_m
  use PaymentTypeUtil_m
  implicit none

  type, extends(JObject) :: PaymentType
    class(BasicPaymentType), pointer :: f_basicPaymentType => null()
    class(PaymentTransactionInterfaceFactoryInterface), pointer :: f_paymentTransactionInterfaceFactoryInterface => null()
    class(PaymentProcessorInterfaceFactoryInterface), pointer :: f_paymentProcessorInterfaceFactoryInterface => null()
  contains
    procedure :: jm_getPaymentTransactionInterfaceFactoryInterface_0 => PaymentType_jm_getPaymentTransactionInterfaceFactoryInterface_0
    procedure :: jm_getPaymentProcessorInterfaceFactoryInterface_0 => PaymentType_jm_getPaymentProcessorInterfaceFactoryInterface_0
    procedure :: jm_toVector_0 => PaymentType_jm_toVector_0
    procedure :: jm_toHashMap_0 => PaymentType_jm_toHashMap_0
    procedure :: jm_getBasicPaymentType_0 => PaymentType_jm_getBasicPaymentType_0
  end type


contains

  function PaymentType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentType)
      jresult => object
    end select
  end function

  recursive function PaymentType_jnew_1(j_basicPaymentType) result(this)
    class(BasicPaymentType), target, optional :: j_basicPaymentType
    class(PaymentType), pointer :: this
    class(PaymentTypeUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentType'
    
    
    
        this%f_basicPaymentType => j_basicPaymentType
        this%f_paymentTransactionInterfaceFactoryInterface => null()
        this%f_paymentProcessorInterfaceFactoryInterface => null()
        jtemp1 => PaymentTypeUtil_jm_getInstance_0()
        call jtemp1%jm_add_1(this)
  end function

  recursive function PaymentType_jnew_3(j_basicPaymentType, j_paymentTransactionInterfaceFactoryInterface, j_paymentProcessorInterfaceFactoryInterface) result(this)
    class(BasicPaymentType), target, optional :: j_basicPaymentType
    class(PaymentTransactionInterfaceFactoryInterface), target, optional :: j_paymentTransactionInterfaceFactoryInterface
    class(PaymentProcessorInterfaceFactoryInterface), target, optional :: j_paymentProcessorInterfaceFactoryInterface
    class(PaymentType), pointer :: this
    class(PaymentTypeUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentType'
    
    
    
        this%f_basicPaymentType => j_basicPaymentType
        this%f_paymentTransactionInterfaceFactoryInterface => j_paymentTransactionInterfaceFactoryInterface
        this%f_paymentProcessorInterfaceFactoryInterface => j_paymentProcessorInterfaceFactoryInterface
        jtemp2 => PaymentTypeUtil_jm_getInstance_0()
        call jtemp2%jm_add_1(this)
  end function

  recursive function PaymentType_jm_getPaymentTransactionInterfaceFactoryInterface_0(this) result(jresult)
    class(PaymentType), target :: this
    class(PaymentTransactionInterfaceFactoryInterface), pointer :: jresult
        if ((.not. associated(this%f_paymentTransactionInterfaceFactoryInterface))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => this%f_paymentTransactionInterfaceFactoryInterface
        return
  end function

  recursive function PaymentType_jm_getPaymentProcessorInterfaceFactoryInterface_0(this) result(jresult)
    class(PaymentType), target :: this
    class(PaymentProcessorInterfaceFactoryInterface), pointer :: jresult
        if ((.not. associated(this%f_paymentProcessorInterfaceFactoryInterface))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => this%f_paymentProcessorInterfaceFactoryInterface
        return
  end function

  recursive function PaymentType_jm_toVector_0(this) result(jresult)
    class(PaymentType), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(BasicPaymentType), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jtemp3 => this%jm_getBasicPaymentType_0()
        jdiscardBoolean = j_vector%jm_addAllList_1(jtemp3%jm_toVector_0())
        if (associated(this%f_paymentTransactionInterfaceFactoryInterface)) then
            jtemp4 = JR_className(this%f_paymentTransactionInterfaceFactoryInterface)
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp4))
        end if
        if (associated(this%f_paymentProcessorInterfaceFactoryInterface)) then
            jtemp5 = JR_className(this%f_paymentProcessorInterfaceFactoryInterface)
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(jtemp5))
        end if
        jresult => j_vector
        return
  end function

  recursive function PaymentType_jm_toHashMap_0(this) result(jresult)
    class(PaymentType), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(BasicPaymentType), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
    character(len=:), allocatable :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        jtemp7 => this%jm_getBasicPaymentType_0()
        call j_hashMap%jm_putAll_1(jtemp7%jm_toHashMap_0())
        if (associated(this%f_paymentTransactionInterfaceFactoryInterface)) then
            associate (jstatic_N69562 => PaymentGatewayData_jstatic_PAYMENTTRANSACTIONINTERFACE_3a42dd92())
            jtemp8 = JR_className(this%f_paymentTransactionInterfaceFactoryInterface)
            jdiscardRef => j_hashMap%jm_put_2(JR_toString(jstatic_N69562), jtemp8)
            end associate
        end if
        if (associated(this%f_paymentProcessorInterfaceFactoryInterface)) then
            associate (jstatic_N69666 => PaymentGatewayData_jstatic_PAYMENTPROCESSORINTERFACEFA_f54c5c5e())
            jtemp9 = JR_className(this%f_paymentProcessorInterfaceFactoryInterface)
            jdiscardRef => j_hashMap%jm_put_2(JR_toString(jstatic_N69666), jtemp9)
            end associate
        end if
        jresult => j_hashMap
        return
  end function

  recursive function PaymentType_jm_getBasicPaymentType_0(this) result(jresult)
    class(PaymentType), target :: this
    class(BasicPaymentType), pointer :: jresult
        jresult => this%f_basicPaymentType
        return
  end function
end module PaymentType_m

