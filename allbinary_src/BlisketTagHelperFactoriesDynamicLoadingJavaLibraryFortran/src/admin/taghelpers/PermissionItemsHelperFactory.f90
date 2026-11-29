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
module PermissionItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: PermissionItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => PermissionItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: PermissionItemsHelperFactory_jcell_CLASSNAME
  logical, save :: PermissionItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: PermissionItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: PermissionItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function PermissionItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsHelperFactory)
      jresult => object
    end select
  end function

  function PermissionItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemsHelperFactory_jset_CLASSNAME) then
      PermissionItemsHelperFactory_jset_CLASSNAME = .true.
      PermissionItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.PermissionItemsHelper'
    end if
    jresult = PermissionItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine PermissionItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemsHelperFactory_jset_CLASSNAME = .true.
    PermissionItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function PermissionItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PermissionItemsHelperFactory_jset_FACTORYNAME) then
      PermissionItemsHelperFactory_jset_FACTORYNAME = .true.
      PermissionItemsHelperFactory_jcell_FACTORYNAME = 'PermissionItemsHelperFactory'
    end if
    jresult = PermissionItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine PermissionItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    PermissionItemsHelperFactory_jset_FACTORYNAME = .true.
    PermissionItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function PermissionItemsHelperFactory_jnew_0() result(this)
    class(PermissionItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'PermissionItemsHelperFactory'
        continue
  end function

  recursive function PermissionItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(PermissionItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(PermissionItemsHelperFactory_jstatic_FACTORYNAME(), PermissionItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module PermissionItemsHelperFactory_m

