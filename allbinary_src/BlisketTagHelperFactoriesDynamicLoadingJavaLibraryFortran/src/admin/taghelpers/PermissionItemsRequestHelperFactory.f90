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
module PermissionItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PermissionItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => PermissionItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PermissionItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: PermissionItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PermissionItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: PermissionItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function PermissionItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function PermissionItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemsRequestHelperFactory_jset_CLASSNAME) then
      PermissionItemsRequestHelperFactory_jset_CLASSNAME = .true.
      PermissionItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PermissionItemsRequestHelper'
    end if
    jresult = PermissionItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine PermissionItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemsRequestHelperFactory_jset_CLASSNAME = .true.
    PermissionItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PermissionItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemsRequestHelperFactory_jset_FACTORYNAME) then
      PermissionItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      PermissionItemsRequestHelperFactory_jcell_FACTORYNAME = 'PermissionItemsRequestHelperFactory'
    end if
    jresult = PermissionItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PermissionItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    PermissionItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PermissionItemsRequestHelperFactory_jnew_0() result(this)
    class(PermissionItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PermissionItemsRequestHelperFactory'
        continue
  end function

  recursive function PermissionItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PermissionItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PermissionItemsRequestHelperFactory_jstatic_FACTORYNAME(), PermissionItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PermissionItemsRequestHelperFactory_m

