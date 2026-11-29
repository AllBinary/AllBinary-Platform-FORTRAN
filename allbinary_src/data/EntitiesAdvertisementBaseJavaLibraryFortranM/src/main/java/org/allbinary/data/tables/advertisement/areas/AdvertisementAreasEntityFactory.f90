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
! package org.allbinary.data.tables.advertisement.areas
module AdvertisementAreasEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AdvertisementAreasEntity_m
  use AdvertisementAreasEntityInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementAreasEntityFactory
  end type

  character(len=:), allocatable, save :: AdvertisementAreasEntityFactory_jcell_CLASSNAME
  logical, save :: AdvertisementAreasEntityFactory_jset_CLASSNAME = .false.

contains

  function AdvertisementAreasEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreasEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreasEntityFactory)
      jresult => object
    end select
  end function

  function AdvertisementAreasEntityFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdvertisementAreasEntityFactory_jset_CLASSNAME) then
      AdvertisementAreasEntityFactory_jset_CLASSNAME = .true.
      AdvertisementAreasEntityFactory_jcell_CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity'
    end if
    jresult = AdvertisementAreasEntityFactory_jcell_CLASSNAME
  end function

  subroutine AdvertisementAreasEntityFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdvertisementAreasEntityFactory_jset_CLASSNAME = .true.
    AdvertisementAreasEntityFactory_jcell_CLASSNAME = jvalue
  end subroutine

  recursive function AdvertisementAreasEntityFactory_jnew_0() result(this)
    class(AdvertisementAreasEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementAreasEntityFactory'
        continue
  end function

  recursive function AdvertisementAreasEntityFactory_jm_getInstance_0() result(jresult)
    class(AdvertisementAreasEntityInterface), pointer :: jresult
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
            jresult => AdvertisementAreasEntityInterface_jcast(AdvertisementAreasEntity_jnew_0())
            return
  end function
end module AdvertisementAreasEntityFactory_m

