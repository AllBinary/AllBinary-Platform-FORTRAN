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
module OrderItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: OrderItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => OrderItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: OrderItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: OrderItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: OrderItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: OrderItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function OrderItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function OrderItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderItemsRequestHelperFactory_jset_CLASSNAME) then
      OrderItemsRequestHelperFactory_jset_CLASSNAME = .true.
      OrderItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.OrderItemsRequestHelper'
    end if
    jresult = OrderItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine OrderItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderItemsRequestHelperFactory_jset_CLASSNAME = .true.
    OrderItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function OrderItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderItemsRequestHelperFactory_jset_FACTORYNAME) then
      OrderItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      OrderItemsRequestHelperFactory_jcell_FACTORYNAME = 'OrderItemsRequestHelperFactory'
    end if
    jresult = OrderItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine OrderItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    OrderItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function OrderItemsRequestHelperFactory_jnew_0() result(this)
    class(OrderItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrderItemsRequestHelperFactory'
        continue
  end function

  recursive function OrderItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(OrderItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(OrderItemsRequestHelperFactory_jstatic_FACTORYNAME(), OrderItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module OrderItemsRequestHelperFactory_m

