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
module BasketRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasketRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasketRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasketRequestHelperFactory_jcell_CLASSNAME
  logical, save :: BasketRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasketRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: BasketRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasketRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketRequestHelperFactory)
      jresult => object
    end select
  end function

  function BasketRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketRequestHelperFactory_jset_CLASSNAME) then
      BasketRequestHelperFactory_jset_CLASSNAME = .true.
      BasketRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasketRequestHelper'
    end if
    jresult = BasketRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasketRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketRequestHelperFactory_jset_CLASSNAME = .true.
    BasketRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasketRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketRequestHelperFactory_jset_FACTORYNAME) then
      BasketRequestHelperFactory_jset_FACTORYNAME = .true.
      BasketRequestHelperFactory_jcell_FACTORYNAME = 'BasketRequestHelperFactory'
    end if
    jresult = BasketRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasketRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketRequestHelperFactory_jset_FACTORYNAME = .true.
    BasketRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasketRequestHelperFactory_jnew_0() result(this)
    class(BasketRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasketRequestHelperFactory'
        continue
  end function

  recursive function BasketRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasketRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasketRequestHelperFactory_jstatic_FACTORYNAME(), BasketRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasketRequestHelperFactory_m

