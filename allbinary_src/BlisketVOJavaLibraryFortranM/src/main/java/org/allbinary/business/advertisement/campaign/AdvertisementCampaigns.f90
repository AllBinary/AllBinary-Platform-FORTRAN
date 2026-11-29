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
module AdvertisementCampaigns_m
  use JR_m
  use BasicArrayList_m
  use AdvertisementInterface_m
  use AdvertisementsInterface_m
  use AdvertisementSearchInterface_m
  use AdvertisementCampaignsInterface_m
  implicit none

  type, extends(AdvertisementCampaignsInterface) :: AdvertisementCampaigns
    class(BasicArrayList), pointer :: f_advertisementsVector => null()
  contains
    procedure :: jm_add_1 => AdvertisementCampaigns_jm_add_1
    procedure :: jm_get_1 => AdvertisementCampaigns_jm_get_1
    procedure :: jm_size_0 => AdvertisementCampaigns_jm_size_0
    procedure :: jm_isEnabled_0 => AdvertisementCampaigns_jm_isEnabled_0
    procedure :: jm_search_1 => AdvertisementCampaigns_jm_search_1
  end type


contains

  function AdvertisementCampaigns_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaigns), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaigns)
      jresult => object
    end select
  end function

  recursive function AdvertisementCampaigns_jnew_1(j_vector) result(this)
    class(BasicArrayList), target, optional :: j_vector
    class(AdvertisementCampaigns), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaigns'
    
        this%f_advertisementsVector => this%f_advertisementsVector
  end function

  recursive subroutine AdvertisementCampaigns_jm_add_1(this, j_advertisementInterface)
    class(AdvertisementCampaigns), target :: this
    class(AdvertisementInterface), target, optional :: j_advertisementInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_advertisementsVector%jm_add_1(j_advertisementInterface)
  end subroutine

  recursive function AdvertisementCampaigns_jm_get_1(this, j_index) result(jresult)
    class(AdvertisementCampaigns), target :: this
    integer(4), value :: j_index
    class(AdvertisementInterface), pointer :: jresult
        jresult => AdvertisementInterface_jcast(this%f_advertisementsVector%jm_get_1(j_index))
        return
  end function

  recursive function AdvertisementCampaigns_jm_size_0(this) result(jresult)
    class(AdvertisementCampaigns), target :: this
    integer(4) :: jresult
        jresult = this%f_advertisementsVector%jm_size_0()
        return
  end function

  recursive function AdvertisementCampaigns_jm_isEnabled_0(this) result(jresult)
    class(AdvertisementCampaigns), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function AdvertisementCampaigns_jm_search_1(this, j_advertisementSearchInterface) result(jresult)
    class(AdvertisementCampaigns), target :: this
    class(AdvertisementSearchInterface), target, optional :: j_advertisementSearchInterface
    class(AdvertisementsInterface), pointer :: jresult
        jresult => null()
        return
  end function
end module AdvertisementCampaigns_m

