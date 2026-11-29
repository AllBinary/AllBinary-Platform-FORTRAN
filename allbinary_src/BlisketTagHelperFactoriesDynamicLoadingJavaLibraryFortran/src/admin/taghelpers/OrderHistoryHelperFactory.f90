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
module OrderHistoryHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: OrderHistoryHelperFactory
  contains
    procedure :: jm_getInstance_2 => OrderHistoryHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: OrderHistoryHelperFactory_jcell_CLASSNAME
  logical, save :: OrderHistoryHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: OrderHistoryHelperFactory_jcell_FACTORYNAME
  logical, save :: OrderHistoryHelperFactory_jset_FACTORYNAME = .false.

contains

  function OrderHistoryHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHistoryHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHistoryHelperFactory)
      jresult => object
    end select
  end function

  function OrderHistoryHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryHelperFactory_jset_CLASSNAME) then
      OrderHistoryHelperFactory_jset_CLASSNAME = .true.
      OrderHistoryHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.OrderHistoryHelper'
    end if
    jresult = OrderHistoryHelperFactory_jcell_CLASSNAME
  end function

  subroutine OrderHistoryHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryHelperFactory_jset_CLASSNAME = .true.
    OrderHistoryHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function OrderHistoryHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHistoryHelperFactory_jset_FACTORYNAME) then
      OrderHistoryHelperFactory_jset_FACTORYNAME = .true.
      OrderHistoryHelperFactory_jcell_FACTORYNAME = 'OrderHistoryHelperFactory'
    end if
    jresult = OrderHistoryHelperFactory_jcell_FACTORYNAME
  end function

  subroutine OrderHistoryHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHistoryHelperFactory_jset_FACTORYNAME = .true.
    OrderHistoryHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function OrderHistoryHelperFactory_jnew_0() result(this)
    class(OrderHistoryHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrderHistoryHelperFactory'
        continue
  end function

  recursive function OrderHistoryHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(OrderHistoryHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(OrderHistoryHelperFactory_jstatic_FACTORYNAME(), OrderHistoryHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module OrderHistoryHelperFactory_m

