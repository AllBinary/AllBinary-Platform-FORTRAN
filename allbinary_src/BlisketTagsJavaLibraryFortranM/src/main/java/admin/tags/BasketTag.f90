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
module BasketTag_m
  use JR_m
  use HashMap_m
  use BasketHelperFactory_m
  use BasketRequestHelperFactory_m
  use StoreFrontData_m
  use BasketData_m
  use StdUtil_m
  use AbResponseHandler_m
  use LogUtil_m
  use LicensingException_m
  use CustomTagSupport_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use Class_m
  implicit none

  type, extends(CustomTagSupport) :: BasketTag
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_command
    character(len=:), allocatable :: f_storeName
    class(HashMap), pointer :: f_propertiesHashMap => null()
  contains
    procedure :: jm_setCommand_1 => BasketTag_jm_setCommand_1
    procedure :: jm_setStoreName_1 => BasketTag_jm_setStoreName_1
    procedure :: jm_isBasketEmpty_0 => BasketTag_jm_isBasketEmpty_0
    procedure :: jm_addItemToBasket_0 => BasketTag_jm_addItemToBasket_0
    procedure :: jm_removeItemFromBasket_0 => BasketTag_jm_removeItemFromBasket_0
    procedure :: jm_adjustBasket_0 => BasketTag_jm_adjustBasket_0
    procedure :: jm_doStartTag_0 => BasketTag_jm_doStartTag_0
  end type


contains

  function BasketTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketTag)
      jresult => object
    end select
  end function

  recursive function BasketTag_jnew_0() result(this)
    class(BasketTag), pointer :: this
    allocate(this)
    this%jclass = 'BasketTag'
    this%f_command = ''
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue
  end function

  recursive subroutine BasketTag_jm_setCommand_1(this, j_command)
    class(BasketTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive subroutine BasketTag_jm_setStoreName_1(this, j_value)
    class(BasketTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function BasketTag_jm_isBasketEmpty_0(this) result(jresult)
    class(BasketTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    logical :: j_emptyBoolean
    class(BasketHelperFactory), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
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
            jtemp1 => BasketHelperFactory_jnew_0()
            j_anyType => jtemp1%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            jtemp2 = JR_className(j_anyType)
            j_method => jtemp2%jm_getMethod_2('isBasketEmpty', null())
            j_emptyBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_emptyBoolean
            return
  end function

  recursive function BasketTag_jm_addItemToBasket_0(this) result(jresult)
    class(BasketTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    logical :: j_emptyBoolean
    character(len=:), allocatable :: j_error
    class(BasketRequestHelperFactory), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp4 => BasketRequestHelperFactory_jnew_0()
            j_anyType => jtemp4%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            jtemp5 = JR_className(j_anyType)
            j_method => jtemp5%jm_getMethod_2('addItemToBasket', null())
            j_emptyBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_emptyBoolean
            return
  end function

  recursive function BasketTag_jm_removeItemFromBasket_0(this) result(jresult)
    class(BasketTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    logical :: j_emptyBoolean
    character(len=:), allocatable :: j_error
    class(BasketRequestHelperFactory), pointer :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp7 => BasketRequestHelperFactory_jnew_0()
            j_anyType => jtemp7%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            jtemp8 = JR_className(j_anyType)
            j_method => jtemp8%jm_getMethod_2('removeItemFromBasket', null())
            j_emptyBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_emptyBoolean
            return
  end function

  recursive function BasketTag_jm_adjustBasket_0(this) result(jresult)
    class(BasketTag), target :: this
    logical :: jresult
    class(JObject), pointer :: j_anyType
    class(Method), pointer :: j_method
    logical :: j_emptyBoolean
    character(len=:), allocatable :: j_error
    class(BasketRequestHelperFactory), pointer :: jtemp10
    character(len=:), allocatable :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp10 => BasketRequestHelperFactory_jnew_0()
            j_anyType => jtemp10%jm_getInstance_2(this%f_propertiesHashMap, this%f_pageContext)
            jtemp11 = JR_className(j_anyType)
            j_method => jtemp11%jm_getMethod_2('adjustBasket', null())
            j_emptyBoolean = JR_unboxBoolean(j_method%jm_invoke_2(j_anyType, null()))
            jresult = j_emptyBoolean
            return
  end function

  recursive function BasketTag_jm_doStartTag_0(this) result(jresult)
    class(BasketTag), target :: this
    integer(4) :: jresult
    class(StdUtil), pointer :: jtemp13
    class(StoreFrontData), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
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
                jtemp13 => StdUtil_jm_getInstance_0()
                this%f_propertiesHashMap => jtemp13%jm_createHashMap_0()
                jtemp14 => StoreFrontData_jm_getInstance_0()
                jdiscardRef => this%f_propertiesHashMap%jm_put_2(jtemp14%f_NAME, this%f_storeName)
                if ((JR_compareTo(this%f_command, BasketData_jstatic_INSERT()) == 0)) then
                    if ((.not. this%jm_addItemToBasket_0())) then
                        jtemp15 => this%f_pageContext%jm_getOut_0()
                        call jtemp15%jm_println_1('Item is not currently being sold.<p/>')
                    end if
                else if ((JR_compareTo(this%f_command, BasketData_jstatic_DELETE()) == 0)) then
                    jdiscardBoolean = this%jm_removeItemFromBasket_0()
                else if ((JR_compareTo(this%f_command, BasketData_jstatic_ADJUST()) == 0)) then
                    jdiscardBoolean = this%jm_adjustBasket_0()
                else if ((JR_compareTo(this%f_command, BasketData_jstatic_ISEMPTY()) == 0)) then
                    if (this%jm_isBasketEmpty_0()) then
                        jresult = this%f_EVAL_BODY_INCLUDE
                    return
                    else
                        jresult = CustomTagSupport_jstatic_SKIP_BODY()
                    return
                    end if
                end if
            end if
            jresult = CustomTagSupport_jstatic_SKIP_BODY()
            return
  end function
end module BasketTag_m

function BasketTag_jnew_0_jext() result(this)
  use BasketTag_m, only: JObject, BasketTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasketTag_jnew_0()
end function

