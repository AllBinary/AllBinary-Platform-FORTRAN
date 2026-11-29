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
module AdvertisementCampaignInterface_m
  use JR_m
  use AdvertisementsInterface_m
  use AdvertisementSearchInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementCampaignInterface
  contains
    procedure :: jm_getName_0 => AdvertisementCampaignInterface_jm_getName_0
    procedure :: jm_getComponent_0 => AdvertisementCampaignInterface_jm_getComponent_0
    procedure :: jm_setName_1 => AdvertisementCampaignInterface_jm_setName_1
    procedure :: jm_setComponentName_1 => AdvertisementCampaignInterface_jm_setComponentName_1
    procedure :: jm_search_1 => AdvertisementCampaignInterface_jm_search_1
  end type


contains

  function AdvertisementCampaignInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaignInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaignInterface)
      jresult => object
    end select
  end function

  function AdvertisementCampaignInterface_jnew_0() result(this)
    class(AdvertisementCampaignInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaignInterface'
  end function

  recursive function AdvertisementCampaignInterface_jm_getName_0(this) result(jresult)
    class(AdvertisementCampaignInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementCampaignInterface.getName'
  end function

  recursive function AdvertisementCampaignInterface_jm_getComponent_0(this) result(jresult)
    class(AdvertisementCampaignInterface), target :: this
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementCampaignInterface.getComponent'
  end function

  recursive subroutine AdvertisementCampaignInterface_jm_setName_1(this, j_name)
    class(AdvertisementCampaignInterface), target :: this
    character(len=*), intent(in) :: j_name
    error stop 'AbstractMethodError: AdvertisementCampaignInterface.setName'
  end subroutine

  recursive subroutine AdvertisementCampaignInterface_jm_setComponentName_1(this, j_name)
    class(AdvertisementCampaignInterface), target :: this
    character(len=*), intent(in) :: j_name
    error stop 'AbstractMethodError: AdvertisementCampaignInterface.setComponentName'
  end subroutine

  recursive function AdvertisementCampaignInterface_jm_search_1(this, j_advertisementSearchInterface) result(jresult)
    class(AdvertisementCampaignInterface), target :: this
    class(AdvertisementSearchInterface), target, optional :: j_advertisementSearchInterface
    class(AdvertisementsInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementCampaignInterface.search'
  end function
end module AdvertisementCampaignInterface_m

