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
module BasketHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasketHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasketHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasketHelperFactory_jcell_CLASSNAME
  logical, save :: BasketHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasketHelperFactory_jcell_FACTORYNAME
  logical, save :: BasketHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasketHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketHelperFactory)
      jresult => object
    end select
  end function

  function BasketHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketHelperFactory_jset_CLASSNAME) then
      BasketHelperFactory_jset_CLASSNAME = .true.
      BasketHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasketHelper'
    end if
    jresult = BasketHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasketHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketHelperFactory_jset_CLASSNAME = .true.
    BasketHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasketHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketHelperFactory_jset_FACTORYNAME) then
      BasketHelperFactory_jset_FACTORYNAME = .true.
      BasketHelperFactory_jcell_FACTORYNAME = 'BasketHelperFactory'
    end if
    jresult = BasketHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasketHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketHelperFactory_jset_FACTORYNAME = .true.
    BasketHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasketHelperFactory_jnew_0() result(this)
    class(BasketHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasketHelperFactory'
        continue
  end function

  recursive function BasketHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasketHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasketHelperFactory_jstatic_FACTORYNAME(), BasketHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasketHelperFactory_m

