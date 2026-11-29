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
module ProductListingInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: ProductListingInterface
  contains
    procedure :: jm_generateAll_0 => ProductListingInterface_jm_generateAll_0
    procedure :: jm_generateAll_1 => ProductListingInterface_jm_generateAll_1
  end type


contains

  function ProductListingInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProductListingInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProductListingInterface)
      jresult => object
    end select
  end function

  function ProductListingInterface_jnew_0() result(this)
    class(ProductListingInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProductListingInterface'
  end function

  recursive function ProductListingInterface_jm_generateAll_0(this) result(jresult)
    class(ProductListingInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ProductListingInterface.generateAll'
  end function

  recursive function ProductListingInterface_jm_generateAll_1(this, j_storeName) result(jresult)
    class(ProductListingInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ProductListingInterface.generateAll'
  end function
end module ProductListingInterface_m

