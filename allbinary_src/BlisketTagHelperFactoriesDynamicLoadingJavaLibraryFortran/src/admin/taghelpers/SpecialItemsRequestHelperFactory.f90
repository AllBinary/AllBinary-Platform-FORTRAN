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
module SpecialItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: SpecialItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => SpecialItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: SpecialItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: SpecialItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: SpecialItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: SpecialItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function SpecialItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function SpecialItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SpecialItemsRequestHelperFactory_jset_CLASSNAME) then
      SpecialItemsRequestHelperFactory_jset_CLASSNAME = .true.
      SpecialItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.SpecialItemsRequestHelper'
    end if
    jresult = SpecialItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine SpecialItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SpecialItemsRequestHelperFactory_jset_CLASSNAME = .true.
    SpecialItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function SpecialItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. SpecialItemsRequestHelperFactory_jset_FACTORYNAME) then
      SpecialItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      SpecialItemsRequestHelperFactory_jcell_FACTORYNAME = 'SpecialItemsRequestHelperFactory'
    end if
    jresult = SpecialItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine SpecialItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    SpecialItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    SpecialItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function SpecialItemsRequestHelperFactory_jnew_0() result(this)
    class(SpecialItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'SpecialItemsRequestHelperFactory'
        continue
  end function

  recursive function SpecialItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(SpecialItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(SpecialItemsRequestHelperFactory_jstatic_FACTORYNAME(), SpecialItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module SpecialItemsRequestHelperFactory_m

