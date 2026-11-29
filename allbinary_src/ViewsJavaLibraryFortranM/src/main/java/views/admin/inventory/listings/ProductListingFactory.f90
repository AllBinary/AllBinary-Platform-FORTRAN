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
module ProductListingFactory_m
  use JR_m
  use LogUtil_m
  use SearchRequest_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ProductListing_m
  use ProductListingInterface_m
  implicit none

  type, extends(JObject) :: ProductListingFactory
  end type


contains

  function ProductListingFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProductListingFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProductListingFactory)
      jresult => object
    end select
  end function

  recursive function ProductListingFactory_jnew_0() result(this)
    class(ProductListingFactory), pointer :: this
    allocate(this)
    this%jclass = 'ProductListingFactory'
        continue
  end function

  recursive function ProductListingFactory_jm_getInstance_1(j_searchRequest) result(jresult)
    class(SearchRequest), target, optional :: j_searchRequest
    class(ProductListingInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => ProductListingInterface_jcast(ProductListing_jnew_1(j_searchRequest))
            return
  end function
end module ProductListingFactory_m

