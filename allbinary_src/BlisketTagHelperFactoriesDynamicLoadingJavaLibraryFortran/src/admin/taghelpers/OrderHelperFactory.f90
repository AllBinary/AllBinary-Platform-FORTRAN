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
module OrderHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: OrderHelperFactory
  contains
    procedure :: jm_getInstance_2 => OrderHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: OrderHelperFactory_jcell_CLASSNAME
  logical, save :: OrderHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: OrderHelperFactory_jcell_FACTORYNAME
  logical, save :: OrderHelperFactory_jset_FACTORYNAME = .false.

contains

  function OrderHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHelperFactory)
      jresult => object
    end select
  end function

  function OrderHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHelperFactory_jset_CLASSNAME) then
      OrderHelperFactory_jset_CLASSNAME = .true.
      OrderHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.OrderHelper'
    end if
    jresult = OrderHelperFactory_jcell_CLASSNAME
  end function

  subroutine OrderHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHelperFactory_jset_CLASSNAME = .true.
    OrderHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function OrderHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. OrderHelperFactory_jset_FACTORYNAME) then
      OrderHelperFactory_jset_FACTORYNAME = .true.
      OrderHelperFactory_jcell_FACTORYNAME = 'OrderHelperFactory'
    end if
    jresult = OrderHelperFactory_jcell_FACTORYNAME
  end function

  subroutine OrderHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    OrderHelperFactory_jset_FACTORYNAME = .true.
    OrderHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function OrderHelperFactory_jnew_0() result(this)
    class(OrderHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'OrderHelperFactory'
        continue
  end function

  recursive function OrderHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(OrderHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(OrderHelperFactory_jstatic_FACTORYNAME(), OrderHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module OrderHelperFactory_m

