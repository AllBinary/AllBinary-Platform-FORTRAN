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
module OrderItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: OrderItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => OrderItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: OrderItemsHelperFactory_jcell_CLASSNAME
  logical, save :: OrderItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: OrderItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: OrderItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function OrderItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderItemsHelperFactory)
      jresult => object
    end select
  end function

  function OrderItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderItemsHelperFactory_jset_CLASSNAME) then
      OrderItemsHelperFactory_jset_CLASSNAME = .true.
      OrderItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.OrderItemsHelper'
    end if
    jresult = OrderItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine OrderItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderItemsHelperFactory_jset_CLASSNAME = .true.
    OrderItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function OrderItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderItemsHelperFactory_jset_FACTORYNAME) then
      OrderItemsHelperFactory_jset_FACTORYNAME = .true.
      OrderItemsHelperFactory_jcell_FACTORYNAME = 'OrderItemsHelperFactory'
    end if
    jresult = OrderItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine OrderItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderItemsHelperFactory_jset_FACTORYNAME = .true.
    OrderItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function OrderItemsHelperFactory_jnew_0() result(this)
    class(OrderItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrderItemsHelperFactory'
        continue
  end function

  recursive function OrderItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(OrderItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(OrderItemsHelperFactory_jstatic_FACTORYNAME(), OrderItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module OrderItemsHelperFactory_m

