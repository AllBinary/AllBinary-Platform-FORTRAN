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
module InventoryHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: InventoryHelperFactory
  contains
    procedure :: jm_getInstance_2 => InventoryHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: InventoryHelperFactory_jcell_CLASSNAME
  logical, save :: InventoryHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: InventoryHelperFactory_jcell_FACTORYNAME
  logical, save :: InventoryHelperFactory_jset_FACTORYNAME = .false.

contains

  function InventoryHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryHelperFactory)
      jresult => object
    end select
  end function

  function InventoryHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InventoryHelperFactory_jset_CLASSNAME) then
      InventoryHelperFactory_jset_CLASSNAME = .true.
      InventoryHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.InventoryHelper'
    end if
    jresult = InventoryHelperFactory_jcell_CLASSNAME
  end function

  subroutine InventoryHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InventoryHelperFactory_jset_CLASSNAME = .true.
    InventoryHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function InventoryHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InventoryHelperFactory_jset_FACTORYNAME) then
      InventoryHelperFactory_jset_FACTORYNAME = .true.
      InventoryHelperFactory_jcell_FACTORYNAME = 'InventoryHelperFactory'
    end if
    jresult = InventoryHelperFactory_jcell_FACTORYNAME
  end function

  subroutine InventoryHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InventoryHelperFactory_jset_FACTORYNAME = .true.
    InventoryHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function InventoryHelperFactory_jnew_0() result(this)
    class(InventoryHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'InventoryHelperFactory'
        continue
  end function

  recursive function InventoryHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(InventoryHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(InventoryHelperFactory_jstatic_FACTORYNAME(), InventoryHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module InventoryHelperFactory_m

