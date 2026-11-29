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
module InventoryRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: InventoryRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => InventoryRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: InventoryRequestHelperFactory_jcell_CLASSNAME
  logical, save :: InventoryRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: InventoryRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: InventoryRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function InventoryRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryRequestHelperFactory)
      jresult => object
    end select
  end function

  function InventoryRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InventoryRequestHelperFactory_jset_CLASSNAME) then
      InventoryRequestHelperFactory_jset_CLASSNAME = .true.
      InventoryRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.InventoryRequestHelper'
    end if
    jresult = InventoryRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine InventoryRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InventoryRequestHelperFactory_jset_CLASSNAME = .true.
    InventoryRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function InventoryRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InventoryRequestHelperFactory_jset_FACTORYNAME) then
      InventoryRequestHelperFactory_jset_FACTORYNAME = .true.
      InventoryRequestHelperFactory_jcell_FACTORYNAME = 'InventoryRequestHelperFactory'
    end if
    jresult = InventoryRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine InventoryRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InventoryRequestHelperFactory_jset_FACTORYNAME = .true.
    InventoryRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function InventoryRequestHelperFactory_jnew_0() result(this)
    class(InventoryRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'InventoryRequestHelperFactory'
        continue
  end function

  recursive function InventoryRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(InventoryRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(InventoryRequestHelperFactory_jstatic_FACTORYNAME(), InventoryRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module InventoryRequestHelperFactory_m

