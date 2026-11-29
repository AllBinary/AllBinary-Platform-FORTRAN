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
! package org.allbinary.business.advertisement.search
module AdvertisementSearchInterface_m
  use JR_m
  use HashMap_m
  use AdvertisementCategoryInterface_m
  use AdvertisementWebsiteInterface_m
  use PriceConstraintInterface_m
  use TwoDimensionalConstraintInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementSearchInterface
  contains
    procedure :: jm_getWebSite_0 => AdvertisementSearchInterface_jm_getWebSite_0
    procedure :: jm_getCategory_0 => AdvertisementSearchInterface_jm_getCategory_0
    procedure :: jm_getSizeConstraints_0 => AdvertisementSearchInterface_jm_getSizeConstraints_0
    procedure :: jm_getPricingConstraints_0 => AdvertisementSearchInterface_jm_getPricingConstraints_0
    procedure :: jm_getPageNumber_0 => AdvertisementSearchInterface_jm_getPageNumber_0
    procedure :: jm_getProductsPerPage_0 => AdvertisementSearchInterface_jm_getProductsPerPage_0
    procedure :: jm_getSearchParams_0 => AdvertisementSearchInterface_jm_getSearchParams_0
    procedure :: jm_setCategory_1 => AdvertisementSearchInterface_jm_setCategory_1
    procedure :: jm_setSizeConstraints_1 => AdvertisementSearchInterface_jm_setSizeConstraints_1
    procedure :: jm_setPricingConstraints_1 => AdvertisementSearchInterface_jm_setPricingConstraints_1
    procedure :: jm_setPageNumber_1 => AdvertisementSearchInterface_jm_setPageNumber_1
    procedure :: jm_setProductsPerPage_1 => AdvertisementSearchInterface_jm_setProductsPerPage_1
    procedure :: jm_setSearchParams_1 => AdvertisementSearchInterface_jm_setSearchParams_1
  end type


contains

  function AdvertisementSearchInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementSearchInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementSearchInterface)
      jresult => object
    end select
  end function

  function AdvertisementSearchInterface_jnew_0() result(this)
    class(AdvertisementSearchInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementSearchInterface'
  end function

  recursive function AdvertisementSearchInterface_jm_getWebSite_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    class(AdvertisementWebsiteInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getWebSite'
  end function

  recursive function AdvertisementSearchInterface_jm_getCategory_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    class(AdvertisementCategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getCategory'
  end function

  recursive function AdvertisementSearchInterface_jm_getSizeConstraints_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getSizeConstraints'
  end function

  recursive function AdvertisementSearchInterface_jm_getPricingConstraints_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    class(PriceConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getPricingConstraints'
  end function

  recursive function AdvertisementSearchInterface_jm_getPageNumber_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getPageNumber'
  end function

  recursive function AdvertisementSearchInterface_jm_getProductsPerPage_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getProductsPerPage'
  end function

  recursive function AdvertisementSearchInterface_jm_getSearchParams_0(this) result(jresult)
    class(AdvertisementSearchInterface), target :: this
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementSearchInterface.getSearchParams'
  end function

  recursive subroutine AdvertisementSearchInterface_jm_setCategory_1(this, j_advertisementCategoryInterface)
    class(AdvertisementSearchInterface), target :: this
    class(AdvertisementCategoryInterface), target, optional :: j_advertisementCategoryInterface
    error stop 'AbstractMethodError: AdvertisementSearchInterface.setCategory'
  end subroutine

  recursive subroutine AdvertisementSearchInterface_jm_setSizeConstraints_1(this, j_twoDimensionConstraintsInterface)
    class(AdvertisementSearchInterface), target :: this
    class(TwoDimensionalConstraintInterface), target, optional :: j_twoDimensionConstraintsInterface
    error stop 'AbstractMethodError: AdvertisementSearchInterface.setSizeConstraints'
  end subroutine

  recursive subroutine AdvertisementSearchInterface_jm_setPricingConstraints_1(this, j_priceConstraintInterface)
    class(AdvertisementSearchInterface), target :: this
    class(PriceConstraintInterface), target, optional :: j_priceConstraintInterface
    error stop 'AbstractMethodError: AdvertisementSearchInterface.setPricingConstraints'
  end subroutine

  recursive subroutine AdvertisementSearchInterface_jm_setPageNumber_1(this, j_pageNumber)
    class(AdvertisementSearchInterface), target :: this
    integer(4), value :: j_pageNumber
    error stop 'AbstractMethodError: AdvertisementSearchInterface.setPageNumber'
  end subroutine

  recursive subroutine AdvertisementSearchInterface_jm_setProductsPerPage_1(this, j_productsPerPage)
    class(AdvertisementSearchInterface), target :: this
    integer(4), value :: j_productsPerPage
    error stop 'AbstractMethodError: AdvertisementSearchInterface.setProductsPerPage'
  end subroutine

  recursive subroutine AdvertisementSearchInterface_jm_setSearchParams_1(this, j_columnAndKeywordHashMap)
    class(AdvertisementSearchInterface), target :: this
    class(HashMap), target, optional :: j_columnAndKeywordHashMap
    error stop 'AbstractMethodError: AdvertisementSearchInterface.setSearchParams'
  end subroutine
end module AdvertisementSearchInterface_m

