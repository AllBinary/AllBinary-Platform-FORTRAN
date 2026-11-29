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
! package views.admin.inventory.listings
module InventoryViewSearchInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: InventoryViewSearchInterface
  contains
    procedure :: jm_searchSingleStaticPage_0 => InventoryViewSearchInterface_jm_searchSingleStaticPage_0
    procedure :: jm_searchSingleDynamicPage_0 => InventoryViewSearchInterface_jm_searchSingleDynamicPage_0
    procedure :: jm_search_0 => InventoryViewSearchInterface_jm_search_0
    procedure :: jm_getProduct_1 => InventoryViewSearchInterface_jm_getProduct_1
  end type


contains

  function InventoryViewSearchInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryViewSearchInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryViewSearchInterface)
      jresult => object
    end select
  end function

  function InventoryViewSearchInterface_jnew_0() result(this)
    class(InventoryViewSearchInterface), pointer :: this
    allocate(this)
    this%jclass = 'InventoryViewSearchInterface'
  end function

  recursive function InventoryViewSearchInterface_jm_searchSingleStaticPage_0(this) result(jresult)
    class(InventoryViewSearchInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InventoryViewSearchInterface.searchSingleStaticPage'
  end function

  recursive function InventoryViewSearchInterface_jm_searchSingleDynamicPage_0(this) result(jresult)
    class(InventoryViewSearchInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InventoryViewSearchInterface.searchSingleDynamicPage'
  end function

  recursive function InventoryViewSearchInterface_jm_search_0(this) result(jresult)
    class(InventoryViewSearchInterface), target :: this
    type(JString), allocatable :: jresult(:)
    error stop 'AbstractMethodError: InventoryViewSearchInterface.search'
  end function

  recursive function InventoryViewSearchInterface_jm_getProduct_1(this, j_product) result(jresult)
    class(InventoryViewSearchInterface), target :: this
    character(len=*), intent(in) :: j_product
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InventoryViewSearchInterface.getProduct'
  end function
end module InventoryViewSearchInterface_m

