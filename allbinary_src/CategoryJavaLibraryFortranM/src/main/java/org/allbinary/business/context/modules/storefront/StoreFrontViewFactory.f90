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
! package org.allbinary.business.context.modules.storefront
module StoreFrontViewFactory_m
  use JR_m
  use StoreFrontsEntity_m
  use StoreFrontsEntityFactory_m
  use DomNodeInterface_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StoreFrontView_m
  implicit none

  type, extends(JObject) :: StoreFrontViewFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function StoreFrontViewFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontViewFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontViewFactory)
      jresult => object
    end select
  end function

  recursive function StoreFrontViewFactory_jnew_0() result(this)
    class(StoreFrontViewFactory), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontViewFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function StoreFrontViewFactory_jm_getInstance_1(j_storeName) result(jresult)
    character(len=*), intent(in) :: j_storeName
    class(DomNodeInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(StoreFrontsEntity), pointer :: j_storeFronts
    class(CommonStrings), pointer :: j_commonStrings
    class(StoreFrontsEntityFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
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
            jtemp1 => StoreFrontsEntityFactory_jm_getInstance_0()
            j_storeFronts => jtemp1%jm_getStoreFrontsEntityInstance_0()
            jresult => DomNodeInterface_jcast(StoreFrontView_jnew_1(j_storeFronts%jm_getStoreFrontInterface_1(j_storeName)))
            return
  end function
end module StoreFrontViewFactory_m

