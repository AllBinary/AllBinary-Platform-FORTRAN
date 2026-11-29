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
module AdvertisementCampaignInternalEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: AdvertisementCampaignInternalEntityInterface
  contains
    procedure :: jm_delete_1 => AdvertisementCampaignInternalEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => AdvertisementCampaignInternalEntityInterface_jm_insert_1
    procedure :: jm_update_1 => AdvertisementCampaignInternalEntityInterface_jm_update_1
  end type


contains

  function AdvertisementCampaignInternalEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaignInternalEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaignInternalEntityInterface)
      jresult => object
    end select
  end function

  function AdvertisementCampaignInternalEntityInterface_jnew_0() result(this)
    class(AdvertisementCampaignInternalEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaignInternalEntityInterface'
  end function

  recursive subroutine AdvertisementCampaignInternalEntityInterface_jm_delete_1(this, j_value)
    class(AdvertisementCampaignInternalEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: AdvertisementCampaignInternalEntityInterface.delete'
  end subroutine

  recursive subroutine AdvertisementCampaignInternalEntityInterface_jm_insert_1(this, j_values)
    class(AdvertisementCampaignInternalEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: AdvertisementCampaignInternalEntityInterface.insert'
  end subroutine

  recursive subroutine AdvertisementCampaignInternalEntityInterface_jm_update_1(this, j_updatedValues)
    class(AdvertisementCampaignInternalEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: AdvertisementCampaignInternalEntityInterface.update'
  end subroutine
end module AdvertisementCampaignInternalEntityInterface_m

