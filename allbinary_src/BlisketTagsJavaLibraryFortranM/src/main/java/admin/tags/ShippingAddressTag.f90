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
module ShippingAddressTag_m
  use JR_m
  use ShippingAddressHelperFactory_m
  use ShippingAddressData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TableTag_m
  use String_m
  implicit none

  type, extends(TableTag) :: ShippingAddressTag
    character(len=:), allocatable :: f_value
  contains
    procedure :: jm_setValue_1 => ShippingAddressTag_jm_setValue_1
    procedure :: jm_set_0 => ShippingAddressTag_jm_set_0
    procedure :: jm_setToBillingAddress_0 => ShippingAddressTag_jm_setToBillingAddress_0
    procedure :: jm_doStartTag_0 => ShippingAddressTag_jm_doStartTag_0
  end type


contains

  function ShippingAddressTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressTag)
      jresult => object
    end select
  end function

  recursive function ShippingAddressTag_jnew_0() result(this)
    class(ShippingAddressTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ShippingAddressTag'
    this%f_value = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setTagHelperFactory_1(ShippingAddressHelperFactory_jas_TagHelperFactoryInterface_jnew(ShippingAddressHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(ShippingAddressHelperFactory_jas_TagHelperFactoryInterface_jnew(ShippingAddressHelperFactory_jnew_0()))
  end function

  recursive subroutine ShippingAddressTag_jm_setValue_1(this, j_value)
    class(ShippingAddressTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_value = j_value
  end subroutine

  recursive function ShippingAddressTag_jm_set_0(this) result(jresult)
    class(ShippingAddressTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(ShippingAddressHelperFactory), pointer :: jtemp1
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
            jtemp1 => ShippingAddressHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('set', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function ShippingAddressTag_jm_setToBillingAddress_0(this) result(jresult)
    class(ShippingAddressTag), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_addressHelperClass
    class(Method), pointer :: j_method
    character(len=:), allocatable :: j_result
    character(len=:), allocatable :: j_error
    class(ShippingAddressHelperFactory), pointer :: jtemp3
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
            jtemp3 => ShippingAddressHelperFactory_jnew_0()
            j_anyType => jtemp3%jm_getInstance_2(this%jm_getPropertiesHashMap_0(), this%f_pageContext)
            j_addressHelperClass = JR_className(j_anyType)
            j_method => j_addressHelperClass%jm_getMethod_2('setToBillingAddress', null())
            j_result = JR_toString(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_result
            return
  end function

  recursive function ShippingAddressTag_jm_doStartTag_0(this) result(jresult)
    class(ShippingAddressTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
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
                    jtemp5 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp5, ShippingAddressData_jstatic_SELECT()) == 0)) then
                        jdiscardString = this%jm_set_0()
                        jresult = this%f_EVAL_BODY_INCLUDE
                        return
                    else
                        jtemp6 = this%jm_getCommand_0()
                    if ((JR_compareTo(jtemp6, ShippingAddressData_jstatic_SETTOBILLINGADDRESS()) == 0)) then
                        jdiscardString = this%jm_setToBillingAddress_0()
                    else
                        jresult = this%TableTag%jm_doStartTag_0()
                        return
                    end if
                    end if
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module ShippingAddressTag_m

function ShippingAddressTag_jnew_0_jext() result(this)
  use ShippingAddressTag_m, only: JObject, ShippingAddressTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ShippingAddressTag_jnew_0()
end function

