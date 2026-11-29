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
module BasketHelper_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasketInterface_m
  use WeblisketSession_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TagHelper_m
  use OrderInterface_m
  use Integer_m
  implicit none

  type, extends(TagHelper) :: BasketHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
    integer(4) :: f_MAX = 0
  contains
    procedure :: jm_isBasketEmpty_0 => BasketHelper_jm_isBasketEmpty_0
  end type


contains

  function BasketHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketHelper)
      jresult => object
    end select
  end function

  recursive function BasketHelper_jnew_2(j_hashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasketHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(StoreFrontData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'BasketHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    this%f_MAX = 200
        this%f_propertiesHashMap => j_hashMap
        this%f_pageContext => j_pageContext
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(this%f_propertiesHashMap%jm_get_1(jtemp1%f_NAME))
        if (.true.) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        end if
        this%f_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
  end function

  recursive function BasketHelper_jm_isBasketEmpty_0(this) result(jresult)
    class(BasketHelper), target :: this
    logical :: jresult
    class(BasketInterface), pointer :: j_basket
    class(OrderInterface), pointer :: jtemp2
    integer(4) :: jtemp3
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
            jtemp2 => this%f_weblisketSession%jm_getOrder_0()
            j_basket => jtemp2%jm_getBasket_0()
            jtemp3 = j_basket%jm_getNumberOfItems_0()
            if ((int(jtemp3, 4) <= 0)) then
                jresult = .true.
                return
            else
                jresult = .false.
                return
            end if
  end function
end module BasketHelper_m

