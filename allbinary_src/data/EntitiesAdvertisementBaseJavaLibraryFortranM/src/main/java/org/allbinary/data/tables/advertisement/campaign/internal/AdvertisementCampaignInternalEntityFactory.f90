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
! package org.allbinary.data.tables.advertisement.campaign.internal
module AdvertisementCampaignInternalEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AdvertisementCampaignInternalEntity_m
  use AdvertisementCampaignInternalEntityInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementCampaignInternalEntityFactory
  end type

  character(len=:), allocatable, save :: AdvertisementCampaignInternalEntityFactory_jcell_CLASSNAME
  logical, save :: AdvertisementCampaignInternalEntityFactory_jset_CLASSNAME = .false.

contains

  function AdvertisementCampaignInternalEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaignInternalEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaignInternalEntityFactory)
      jresult => object
    end select
  end function

  function AdvertisementCampaignInternalEntityFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AdvertisementCampaignInternalEntityFactory_jset_CLASSNAME) then
      AdvertisementCampaignInternalEntityFactory_jset_CLASSNAME = .true.
      AdvertisementCampaignInternalEntityFactory_jcell_CLASSNAME = 'org.allbinary.data.tables.AdvertisementCampaignEntity'
    end if
    jresult = AdvertisementCampaignInternalEntityFactory_jcell_CLASSNAME
  end function

  subroutine AdvertisementCampaignInternalEntityFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AdvertisementCampaignInternalEntityFactory_jset_CLASSNAME = .true.
    AdvertisementCampaignInternalEntityFactory_jcell_CLASSNAME = jvalue
  end subroutine

  recursive function AdvertisementCampaignInternalEntityFactory_jnew_0() result(this)
    class(AdvertisementCampaignInternalEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaignInternalEntityFactory'
        continue
  end function

  recursive function AdvertisementCampaignInternalEntityFactory_jm_getInstance_0() result(jresult)
    class(AdvertisementCampaignInternalEntityInterface), pointer :: jresult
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
            jresult => AdvertisementCampaignInternalEntityInterface_jcast(AdvertisementCampaignInternalEntity_jnew_0())
            return
  end function
end module AdvertisementCampaignInternalEntityFactory_m

