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
! package org.allbinary.business.advertisement.campaign
module AdvertisementCampaignsInterface_m
  use JR_m
  use AdvertisementInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementCampaignsInterface
  contains
    procedure :: jm_add_1 => AdvertisementCampaignsInterface_jm_add_1
    procedure :: jm_get_1 => AdvertisementCampaignsInterface_jm_get_1
    procedure :: jm_size_0 => AdvertisementCampaignsInterface_jm_size_0
    procedure :: jm_isEnabled_0 => AdvertisementCampaignsInterface_jm_isEnabled_0
  end type


contains

  function AdvertisementCampaignsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaignsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaignsInterface)
      jresult => object
    end select
  end function

  function AdvertisementCampaignsInterface_jnew_0() result(this)
    class(AdvertisementCampaignsInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaignsInterface'
  end function

  recursive subroutine AdvertisementCampaignsInterface_jm_add_1(this, j_advertisementInterface)
    class(AdvertisementCampaignsInterface), target :: this
    class(AdvertisementInterface), target, optional :: j_advertisementInterface
    error stop 'AbstractMethodError: AdvertisementCampaignsInterface.add'
  end subroutine

  recursive function AdvertisementCampaignsInterface_jm_get_1(this, j_index) result(jresult)
    class(AdvertisementCampaignsInterface), target :: this
    integer(4), value :: j_index
    class(AdvertisementInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementCampaignsInterface.get'
  end function

  recursive function AdvertisementCampaignsInterface_jm_size_0(this) result(jresult)
    class(AdvertisementCampaignsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementCampaignsInterface.size'
  end function

  recursive function AdvertisementCampaignsInterface_jm_isEnabled_0(this) result(jresult)
    class(AdvertisementCampaignsInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: AdvertisementCampaignsInterface.isEnabled'
  end function
end module AdvertisementCampaignsInterface_m

