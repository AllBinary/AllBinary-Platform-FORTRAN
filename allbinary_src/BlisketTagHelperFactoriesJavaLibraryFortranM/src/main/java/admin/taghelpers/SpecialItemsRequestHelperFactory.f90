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
module SpecialItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use LicensingException_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TagHelperFactory_m
  use SpecialItemsRequestHelper_m
  implicit none

  type, extends(TagHelperFactory) :: SpecialItemsRequestHelperFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_2 => SpecialItemsRequestHelperFactory_jm_getInstance_2
  end type


contains

  function SpecialItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  recursive function SpecialItemsRequestHelperFactory_jnew_0() result(this)
    class(SpecialItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'SpecialItemsRequestHelperFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function SpecialItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(SpecialItemsRequestHelperFactory), target :: this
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
            jresult => SpecialItemsRequestHelper_jnew_2(j_hashMap, j_pageContext)
            return
  end function
end module SpecialItemsRequestHelperFactory_m

function SpecialItemsRequestHelperFactory_jnew_0_jext() result(this)
  use SpecialItemsRequestHelperFactory_m, only: JObject, SpecialItemsRequestHelperFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SpecialItemsRequestHelperFactory_jnew_0()
end function

