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
module CustomItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: CustomItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => CustomItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: CustomItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: CustomItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: CustomItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: CustomItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function CustomItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function CustomItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomItemsRequestHelperFactory_jset_CLASSNAME) then
      CustomItemsRequestHelperFactory_jset_CLASSNAME = .true.
      CustomItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.CustomItemsRequestHelper'
    end if
    jresult = CustomItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine CustomItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomItemsRequestHelperFactory_jset_CLASSNAME = .true.
    CustomItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function CustomItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomItemsRequestHelperFactory_jset_FACTORYNAME) then
      CustomItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      CustomItemsRequestHelperFactory_jcell_FACTORYNAME = 'CustomItemsRequestHelperFactory'
    end if
    jresult = CustomItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine CustomItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    CustomItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function CustomItemsRequestHelperFactory_jnew_0() result(this)
    class(CustomItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'CustomItemsRequestHelperFactory'
        continue
  end function

  recursive function CustomItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(CustomItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(CustomItemsRequestHelperFactory_jstatic_FACTORYNAME(), CustomItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module CustomItemsRequestHelperFactory_m

