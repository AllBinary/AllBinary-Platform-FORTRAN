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
! package admin.taghelpers
module ShippingHelper_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use OrderInterface_m
  use ShippingMethodData_m
  use WeblisketSession_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelper_m
  implicit none

  type, extends(TagHelper) :: ShippingHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_shippingType
  contains
    procedure :: jm_getFormData_0 => ShippingHelper_jm_getFormData_0
    procedure :: jm_setShippingType_0 => ShippingHelper_jm_setShippingType_0
  end type


contains

  function ShippingHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingHelper)
      jresult => object
    end select
  end function

  recursive function ShippingHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(ShippingHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(StoreFrontData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ShippingHelper'
    this%f_shippingType = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        this%f_pageContext => j_pageContext
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_hashMap%jm_get_1(jtemp1%f_NAME))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        end if
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        call this%jm_getFormData_0()
  end function

  recursive subroutine ShippingHelper_jm_getFormData_0(this)
    class(ShippingHelper), target :: this
        this%f_shippingType = this%f_request%jm_getParameter_1(ShippingMethodData_jstatic_NAME())
  end subroutine

  recursive function ShippingHelper_jm_setShippingType_0(this) result(jresult)
    class(ShippingHelper), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    class(OrderInterface), pointer :: j_order
    character(len=:), allocatable :: j_error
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
            j_success = 'Successfully Set Shipping Type'
            j_order => this%f_weblisketSession%jm_getOrder_0()
            call j_order%jm_setShippingMethod_1(this%f_shippingType)
            associate (jstatic_N71401 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71401%jm_contains_1(jtemp2%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(j_success, this, 'setShippingType()')
            end if
            end associate
            jresult = j_success
            return
  end function
end module ShippingHelper_m

