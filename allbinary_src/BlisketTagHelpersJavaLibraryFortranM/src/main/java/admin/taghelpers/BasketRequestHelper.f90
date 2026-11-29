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
module BasketRequestHelper_m
  use JR_m
  use HashMap_m
  use StoreFront_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasketData_m
  use BasketInterface_m
  use BasicItemData_m
  use InventoryEntityFactory_m
  use WeblisketSession_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TagHelper_m
  use OrderInterface_m
  use InventoryEntity_m
  implicit none

  type, extends(TagHelper) :: BasketRequestHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_num
    integer(4) :: f_MAX = 0
  contains
    procedure :: jm_getFormData_0 => BasketRequestHelper_jm_getFormData_0
    procedure :: jm_addItemToBasket_0 => BasketRequestHelper_jm_addItemToBasket_0
    procedure :: jm_removeItemFromBasket_0 => BasketRequestHelper_jm_removeItemFromBasket_0
    procedure :: jm_adjustBasket_0 => BasketRequestHelper_jm_adjustBasket_0
  end type


contains

  function BasketRequestHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketRequestHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketRequestHelper)
      jresult => object
    end select
  end function

  recursive function BasketRequestHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasketRequestHelper), pointer :: this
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
    this%jclass = 'BasketRequestHelper'
    this%f_id = ''
    this%f_num = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
    
    this%f_MAX = 200
        this%f_propertiesHashMap => j_propertiesHashMap
        this%f_pageContext => j_pageContext
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_propertiesHashMap%jm_get_1(jtemp1%f_NAME))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        else
            this%f_storeFrontInterface => StoreFront_jnew_0()
        end if
        this%f_weblisketSession => WeblisketSession_jnew_2(j_propertiesHashMap, j_pageContext)
        call this%jm_getFormData_0()
  end function

  recursive subroutine BasketRequestHelper_jm_getFormData_0(this)
    class(BasketRequestHelper), target :: this
        this%f_id = this%f_request%jm_getParameter_1(this%f_basicItemData%f_ID)
        this%f_num = this%f_request%jm_getParameter_1(BasketData_jstatic_ITEMTOTALINBASKET())
  end subroutine

  recursive function BasketRequestHelper_jm_addItemToBasket_0(this) result(jresult)
    class(BasketRequestHelper), target :: this
    logical :: jresult
    class(BasketInterface), pointer :: j_basket
    class(OrderInterface), pointer :: jtemp2
    class(InventoryEntity), pointer :: jtemp3
    class(InventoryEntityFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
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
            if ((.true. .and. .true.)) then
                jtemp2 => this%f_weblisketSession%jm_getOrder_0()
                j_basket => jtemp2%jm_getBasket_0()
                jtemp4 => InventoryEntityFactory_jm_getInstance_0()
                jtemp3 => jtemp4%jm_getInventoryEntityInstance_0()
                if ((.not. associated(jtemp3%jm_getItem_1(this%f_id)))) then
                    jresult = .false.
                    return
                end if
                call j_basket%jm_addItem_2(this%f_id, this%f_num)
            end if
            associate (jstatic_N73282 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73282%jm_contains_1(jtemp5%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Successfully added item to Basket', this, 'addItemToBasket()')
            end if
            end associate
            jresult = .true.
            return
  end function

  recursive function BasketRequestHelper_jm_removeItemFromBasket_0(this) result(jresult)
    class(BasketRequestHelper), target :: this
    logical :: jresult
    class(BasketInterface), pointer :: j_basket
    class(OrderInterface), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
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
            if (.true.) then
                jtemp7 => this%f_weblisketSession%jm_getOrder_0()
                j_basket => jtemp7%jm_getBasket_0()
                call j_basket%jm_removeItem_1(this%f_id)
            end if
            associate (jstatic_N73733 => LogConfigTypes_jstatic_LOGGING())
            jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73733%jm_contains_1(jtemp8%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Successfully removed item from Basket', this, 'removeItemFromBasket()')
            end if
            end associate
            jresult = .true.
            return
  end function

  recursive function BasketRequestHelper_jm_adjustBasket_0(this) result(jresult)
    class(BasketRequestHelper), target :: this
    logical :: jresult
    class(BasketInterface), pointer :: j_basket
    class(OrderInterface), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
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
            jtemp10 => this%f_weblisketSession%jm_getOrder_0()
            j_basket => jtemp10%jm_getBasket_0()
            if ((.true. .and. .true.)) then
                call j_basket%jm_adjustItem_2(this%f_id, this%f_num)
            end if
            associate (jstatic_N74216 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N74216%jm_contains_1(jtemp11%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3('Successfull Adjusted Basket', this, 'adjustBasket()')
            end if
            end associate
            jresult = .true.
            return
  end function
end module BasketRequestHelper_m

