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
module AdvertisementCampaignData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdvertisementCampaignData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
    character(len=:), allocatable :: f_CONFIG
  end type

  class(AdvertisementCampaignData), pointer, save :: AdvertisementCampaignData_jcell_instance => null()
  logical, save :: AdvertisementCampaignData_jset_instance = .false.

contains

  function AdvertisementCampaignData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaignData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaignData)
      jresult => object
    end select
  end function

  function AdvertisementCampaignData_jstatic_instance() result(jresult)
    class(AdvertisementCampaignData), pointer :: jresult
    if (.not. AdvertisementCampaignData_jset_instance) then
      AdvertisementCampaignData_jset_instance = .true.
      AdvertisementCampaignData_jcell_instance => AdvertisementCampaignData_jnew_0()
    end if
    jresult => AdvertisementCampaignData_jcell_instance
  end function

  subroutine AdvertisementCampaignData_jsetstatic_instance(jvalue)
    class(AdvertisementCampaignData), target, optional :: jvalue
    AdvertisementCampaignData_jset_instance = .true.
    if (present(jvalue)) then
      AdvertisementCampaignData_jcell_instance => jvalue
    else
      AdvertisementCampaignData_jcell_instance => null()
    end if
  end subroutine

  recursive function AdvertisementCampaignData_jnew_0() result(this)
    class(AdvertisementCampaignData), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaignData'
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_CONFIG = ''
    this%f_NAME = 'ADVERTISEMENTCAMPAIGN_NAME'
    this%f_DESCRIPTION = 'ADVERTISEMENTCAMPAIGN_DESCRIPTION'
    this%f_CONFIG = 'ADVERTISEMENTCAMPAIGN_CONFIG'
        continue
  end function

  recursive function AdvertisementCampaignData_jm_getInstance_0() result(jresult)
    class(AdvertisementCampaignData), pointer :: jresult
        jresult => AdvertisementCampaignData_jstatic_instance()
        return
  end function
end module AdvertisementCampaignData_m

