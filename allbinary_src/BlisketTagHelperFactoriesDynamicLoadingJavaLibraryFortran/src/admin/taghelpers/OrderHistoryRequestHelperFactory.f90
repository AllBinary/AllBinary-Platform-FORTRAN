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
module OrderHistoryRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: OrderHistoryRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => OrderHistoryRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: OrderHistoryRequestHelperFactory_jcell_CLASSNAME
  logical, save :: OrderHistoryRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: OrderHistoryRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function OrderHistoryRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryRequestHelperFactory)
      jresult => object
    end select
  end function

  function OrderHistoryRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryRequestHelperFactory_jset_CLASSNAME) then
      OrderHistoryRequestHelperFactory_jset_CLASSNAME = .true.
      OrderHistoryRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.OrderHistoryRequestHelper'
    end if
    jresult = OrderHistoryRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine OrderHistoryRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryRequestHelperFactory_jset_CLASSNAME = .true.
    OrderHistoryRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function OrderHistoryRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryRequestHelperFactory_jset_FACTORYNAME) then
      OrderHistoryRequestHelperFactory_jset_FACTORYNAME = .true.
      OrderHistoryRequestHelperFactory_jcell_FACTORYNAME = 'OrderHistoryRequestHelperFactory'
    end if
    jresult = OrderHistoryRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine OrderHistoryRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryRequestHelperFactory_jset_FACTORYNAME = .true.
    OrderHistoryRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function OrderHistoryRequestHelperFactory_jnew_0() result(this)
    class(OrderHistoryRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistoryRequestHelperFactory'
        continue
  end function

  recursive function OrderHistoryRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(OrderHistoryRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(OrderHistoryRequestHelperFactory_jstatic_FACTORYNAME(), OrderHistoryRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module OrderHistoryRequestHelperFactory_m

