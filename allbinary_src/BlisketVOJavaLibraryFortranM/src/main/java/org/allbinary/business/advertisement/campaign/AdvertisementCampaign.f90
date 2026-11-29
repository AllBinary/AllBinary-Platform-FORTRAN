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
module AdvertisementCampaign_m
  use JR_m
  use HashMap_m
  use DynamicObjectData_m
  use AdvertisementsInterface_m
  use AdvertisementSearchInterface_m
  use AdvertisementCampaignInterface_m
  use AdvertisementCampaignData_m
  implicit none

  type, extends(AdvertisementCampaignInterface) :: AdvertisementCampaign
    class(HashMap), pointer :: f_hashMap => null()
  contains
    procedure :: jm_getComponent_0 => AdvertisementCampaign_jm_getComponent_0
    procedure :: jm_getName_0 => AdvertisementCampaign_jm_getName_0
    procedure :: jm_setComponentName_1 => AdvertisementCampaign_jm_setComponentName_1
    procedure :: jm_setName_1 => AdvertisementCampaign_jm_setName_1
    procedure :: jm_search_1 => AdvertisementCampaign_jm_search_1
  end type


contains

  function AdvertisementCampaign_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCampaign), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCampaign)
      jresult => object
    end select
  end function

  recursive function AdvertisementCampaign_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(AdvertisementCampaign), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCampaign'
    
        this%f_hashMap => j_hashMap
  end function

  recursive function AdvertisementCampaign_jm_getComponent_0(this) result(jresult)
    class(AdvertisementCampaign), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AdvertisementCampaign_jm_getName_0(this) result(jresult)
    class(AdvertisementCampaign), target :: this
    character(len=:), allocatable :: jresult
    class(AdvertisementCampaignData), pointer :: jtemp1
        jtemp1 => AdvertisementCampaignData_jm_getInstance_0()
        jresult = JR_toString(this%f_hashMap%jm_get_1(jtemp1%f_NAME))
        return
  end function

  recursive subroutine AdvertisementCampaign_jm_setComponentName_1(this, j_name)
    class(AdvertisementCampaign), target :: this
    character(len=*), intent(in) :: j_name
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_hashMap%jm_put_2(DynamicObjectData_jstatic_NAME(), j_name)
  end subroutine

  recursive subroutine AdvertisementCampaign_jm_setName_1(this, j_name)
    class(AdvertisementCampaign), target :: this
    character(len=*), intent(in) :: j_name
    class(AdvertisementCampaignData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => AdvertisementCampaignData_jm_getInstance_0()
        jdiscardRef => this%f_hashMap%jm_put_2(jtemp2%f_NAME, j_name)
  end subroutine

  recursive function AdvertisementCampaign_jm_search_1(this, j_advertisementSearchInterface) result(jresult)
    class(AdvertisementCampaign), target :: this
    class(AdvertisementSearchInterface), target, optional :: j_advertisementSearchInterface
    class(AdvertisementsInterface), pointer :: jresult
        jresult => null()
        return
  end function
end module AdvertisementCampaign_m

