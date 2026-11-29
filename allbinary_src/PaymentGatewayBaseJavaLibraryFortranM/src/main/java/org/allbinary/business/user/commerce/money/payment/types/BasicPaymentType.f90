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
module BasicPaymentType_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use PaymentGatewayData_m
  use PaymentGatewayInterfaceFactoryInterface_m
  use PaymentGatewayDomNodeFactoryInterface_m
  use StdUtil_m
  use AbPathData_m
  use Replace_m
  use CommonSeps_m
  use BasicPaymentTypeUtil_m
  implicit none

  type, extends(JObject) :: BasicPaymentType
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_value
    class(PaymentGatewayInterfaceFactoryInterface), pointer :: f_paymentGatewayInterfaceFactoryInterface => null()
    class(PaymentGatewayDomNodeFactoryInterface), pointer :: f_paymentGatewayDomNodeFactoryInterface => null()
  contains
    procedure :: jm_init_1 => BasicPaymentType_jm_init_1
    procedure :: jm_getName_0 => BasicPaymentType_jm_getName_0
    procedure :: jm_getValue_0 => BasicPaymentType_jm_getValue_0
    procedure :: jm_getPaymentGatewayInterfaceFactoryInterface_0 => BasicPaymentType_jm_getPaymentGatewayInterfaceFactoryI_6fac5e14
    procedure :: jm_getPaymentGatewayDomNodeFactoryInterface_0 => BasicPaymentType_jm_getPaymentGatewayDomNodeFactoryInterface_0
    procedure :: jm_getKey_0 => BasicPaymentType_jm_getKey_0
    procedure :: jm_toVector_0 => BasicPaymentType_jm_toVector_0
    procedure :: jm_toHashMap_0 => BasicPaymentType_jm_toHashMap_0
    procedure :: jm_toString_0 => BasicPaymentType_jm_toString_0
  end type


contains

  function BasicPaymentType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicPaymentType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicPaymentType)
      jresult => object
    end select
  end function

  recursive function BasicPaymentType_jnew_1(j_paymentMethod) result(this)
    character(len=*), intent(in) :: j_paymentMethod
    class(BasicPaymentType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicPaymentType'
    this%f_name = ''
    this%f_value = ''
    
    
    
    
        call this%jm_init_1(j_paymentMethod)
  end function

  recursive function BasicPaymentType_jnew_3(j_paymentMethod, j_paymentGatewayInterfaceFactoryInterface, j_paymentGatewayDomNodeFactoryInterface) result(this)
    character(len=*), intent(in) :: j_paymentMethod
    class(PaymentGatewayInterfaceFactoryInterface), target, optional :: j_paymentGatewayInterfaceFactoryInterface
    class(PaymentGatewayDomNodeFactoryInterface), target, optional :: j_paymentGatewayDomNodeFactoryInterface
    class(BasicPaymentType), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicPaymentType'
    this%f_name = ''
    this%f_value = ''
    
    
    
    
        call this%jm_init_1(j_paymentMethod)
        this%f_paymentGatewayInterfaceFactoryInterface => j_paymentGatewayInterfaceFactoryInterface
        this%f_paymentGatewayDomNodeFactoryInterface => j_paymentGatewayDomNodeFactoryInterface
  end function

  recursive subroutine BasicPaymentType_jm_init_1(this, j_paymentMethod)
    class(BasicPaymentType), target :: this
    character(len=*), intent(in) :: j_paymentMethod
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_UNDERSCORE
    class(Replace), pointer :: j_replace
    class(StdUtil), pointer :: jtemp1
    class(CommonSeps), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(BasicPaymentTypeUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        j_UNDERSCORE = '_'
        jtemp2 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp2%f_SPACE, j_UNDERSCORE)
        jtemp3 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp3%f_EXTENSION_SEP, j_UNDERSCORE)
        jdiscardRef => j_hashMap%jm_put_2('-', j_UNDERSCORE)
        j_replace => Replace_jnew_1(j_hashMap)
        this%f_name = j_replace%jm_all_1(j_paymentMethod)
        this%f_value = j_paymentMethod
        jtemp4 => BasicPaymentTypeUtil_jm_getInstance_0()
        call jtemp4%jm_add_1(this)
  end subroutine

  recursive function BasicPaymentType_jm_getName_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function BasicPaymentType_jm_getValue_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_value
        return
  end function

  recursive function BasicPaymentType_jm_getPaymentGatewayInterfaceFactoryI_6fac5e14(this) result(jresult)
    class(BasicPaymentType), target :: this
    class(PaymentGatewayInterfaceFactoryInterface), pointer :: jresult
        if ((.not. associated(this%f_paymentGatewayInterfaceFactoryInterface))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => this%f_paymentGatewayInterfaceFactoryInterface
        return
  end function

  recursive function BasicPaymentType_jm_getPaymentGatewayDomNodeFactoryInterface_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    class(PaymentGatewayDomNodeFactoryInterface), pointer :: jresult
        if ((.not. associated(this%f_paymentGatewayDomNodeFactoryInterface))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jresult => this%f_paymentGatewayDomNodeFactoryInterface
        return
  end function

  recursive function BasicPaymentType_jm_getKey_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(this%jm_getName_0())
        return
  end function

  recursive function BasicPaymentType_jm_toVector_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_name))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_value))
        jresult => j_vector
        return
  end function

  recursive function BasicPaymentType_jm_toHashMap_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp5%jm_createHashMap_0()
        associate (jstatic_N70301 => PaymentGatewayData_jstatic_NAME())
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(jstatic_N70301), this%f_name)
        end associate
        associate (jstatic_N70359 => PaymentGatewayData_jstatic_VALUE())
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(jstatic_N70359), this%f_value)
        end associate
        jresult => j_hashMap
        return
  end function

  recursive function BasicPaymentType_jm_toString_0(this) result(jresult)
    class(BasicPaymentType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module BasicPaymentType_m

