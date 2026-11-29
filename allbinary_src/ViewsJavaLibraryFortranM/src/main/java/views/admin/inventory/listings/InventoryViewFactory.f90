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
module InventoryViewFactory_m
  use JR_m
  use LogUtil_m
  use SearchRequest_m
  use LicensingException_m
  use CommonStrings_m
  use InventorySearch_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InventoryViewSearchInterface_m
  implicit none

  type, extends(JObject) :: InventoryViewFactory
  end type


contains

  function InventoryViewFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryViewFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryViewFactory)
      jresult => object
    end select
  end function

  recursive function InventoryViewFactory_jnew_0() result(this)
    class(InventoryViewFactory), pointer :: this
    allocate(this)
    this%jclass = 'InventoryViewFactory'
        continue
  end function

  recursive function InventoryViewFactory_jm_getInstance_1(j_searchRequest) result(jresult)
    class(SearchRequest), target, optional :: j_searchRequest
    class(InventoryViewSearchInterface), pointer :: jresult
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
            jresult => InventorySearch_jnew_1(j_searchRequest)
            return
  end function
end module InventoryViewFactory_m

