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
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelperFactory_m
  use InventoryRequestHelper_m
  implicit none

  type, extends(TagHelperFactory) :: InventoryRequestHelperFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_2 => InventoryRequestHelperFactory_jm_getInstance_2
  end type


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

  recursive function InventoryRequestHelperFactory_jnew_0() result(this)
    class(InventoryRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'InventoryRequestHelperFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function InventoryRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(InventoryRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => InventoryRequestHelper_jnew_2(j_hashMap, j_pageContext)
            return
  end function
end module InventoryRequestHelperFactory_m

function InventoryRequestHelperFactory_jnew_0_jext() result(this)
  use InventoryRequestHelperFactory_m, only: JObject, InventoryRequestHelperFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InventoryRequestHelperFactory_jnew_0()
end function

