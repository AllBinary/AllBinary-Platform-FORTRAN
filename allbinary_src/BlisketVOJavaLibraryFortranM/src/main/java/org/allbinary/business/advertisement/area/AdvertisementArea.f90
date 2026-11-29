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
! package org.allbinary.business.advertisement.area
module AdvertisementArea_m
  use JR_m
  use HashMap_m
  use AdvertisementCampaignData_m
  use StoreFrontData_m
  use DomDocumentHelper_m
  use Document_m
  use AdvertisementAreaInterface_m
  use AdvertisementAreaConstraintsInterface_m
  use AdvertisementAreaData_m
  use AdvertisementAreaConstraints_m
  implicit none

  type, extends(AdvertisementAreaInterface) :: AdvertisementArea
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_description
    class(AdvertisementAreaConstraintsInterface), pointer :: f_advertisementAreaConstraintsInterface => null()
    character(len=:), allocatable :: f_campaign
  contains
    procedure :: jm_getName_0 => AdvertisementArea_jm_getName_0
    procedure :: jm_getStoreName_0 => AdvertisementArea_jm_getStoreName_0
    procedure :: jm_getDescription_0 => AdvertisementArea_jm_getDescription_0
    procedure :: jm_getConstraints_0 => AdvertisementArea_jm_getConstraints_0
    procedure :: jm_getCampaign_0 => AdvertisementArea_jm_getCampaign_0
    procedure :: jm_setName_1 => AdvertisementArea_jm_setName_1
    procedure :: jm_setStoreName_1 => AdvertisementArea_jm_setStoreName_1
    procedure :: jm_setDescription_1 => AdvertisementArea_jm_setDescription_1
    procedure :: jm_setConstraints_1 => AdvertisementArea_jm_setConstraints_1
    procedure :: jm_setCampaign_1 => AdvertisementArea_jm_setCampaign_1
  end type


contains

  function AdvertisementArea_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementArea), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementArea)
      jresult => object
    end select
  end function

  recursive function AdvertisementArea_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(AdvertisementArea), pointer :: this
    character(len=:), allocatable :: j_constraintsDomString
    class(Document), pointer :: j_document
    class(AdvertisementAreaData), pointer :: jtemp1
    class(StoreFrontData), pointer :: jtemp2
    class(AdvertisementAreaData), pointer :: jtemp3
    class(AdvertisementAreaData), pointer :: jtemp4
    class(AdvertisementCampaignData), pointer :: jtemp5
    allocate(this)
    this%jclass = 'AdvertisementArea'
    this%f_name = ''
    this%f_storeName = ''
    this%f_description = ''
    this%f_campaign = ''
    
    
    
    
    
        jtemp1 => AdvertisementAreaData_jm_getInstance_0()
        this%f_name = JR_toString(j_hashMap%jm_get_1(jtemp1%f_NAME))
        jtemp2 => StoreFrontData_jm_getInstance_0()
        this%f_storeName = JR_toString(j_hashMap%jm_get_1(jtemp2%f_NAME))
        jtemp3 => AdvertisementAreaData_jm_getInstance_0()
        this%f_description = JR_toString(j_hashMap%jm_get_1(jtemp3%f_DESCRIPTION))
        jtemp4 => AdvertisementAreaData_jm_getInstance_0()
        j_constraintsDomString = JR_toString(j_hashMap%jm_get_1(jtemp4%f_CONSTRAINTS))
        j_document => DomDocumentHelper_jm_create_1(j_constraintsDomString)
        this%f_advertisementAreaConstraintsInterface => AdvertisementAreaConstraints_jnew_1(j_document)
        jtemp5 => AdvertisementCampaignData_jm_getInstance_0()
        this%f_campaign = JR_toString(j_hashMap%jm_get_1(jtemp5%f_NAME))
  end function

  recursive function AdvertisementArea_jm_getName_0(this) result(jresult)
    class(AdvertisementArea), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function AdvertisementArea_jm_getStoreName_0(this) result(jresult)
    class(AdvertisementArea), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeName
        return
  end function

  recursive function AdvertisementArea_jm_getDescription_0(this) result(jresult)
    class(AdvertisementArea), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function AdvertisementArea_jm_getConstraints_0(this) result(jresult)
    class(AdvertisementArea), target :: this
    class(AdvertisementAreaConstraintsInterface), pointer :: jresult
        jresult => this%f_advertisementAreaConstraintsInterface
        return
  end function

  recursive function AdvertisementArea_jm_getCampaign_0(this) result(jresult)
    class(AdvertisementArea), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_campaign
        return
  end function

  recursive subroutine AdvertisementArea_jm_setName_1(this, j_name)
    class(AdvertisementArea), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive subroutine AdvertisementArea_jm_setStoreName_1(this, j_storeName)
    class(AdvertisementArea), target :: this
    character(len=*), intent(in) :: j_storeName
        this%f_storeName = j_storeName
  end subroutine

  recursive subroutine AdvertisementArea_jm_setDescription_1(this, j_description)
    class(AdvertisementArea), target :: this
    character(len=*), intent(in) :: j_description
        this%f_description = j_description
  end subroutine

  recursive subroutine AdvertisementArea_jm_setConstraints_1(this, j_advertisementConstraintsInterface)
    class(AdvertisementArea), target :: this
    class(AdvertisementAreaConstraintsInterface), target, optional :: j_advertisementConstraintsInterface
        this%f_advertisementAreaConstraintsInterface => this%f_advertisementAreaConstraintsInterface
  end subroutine

  recursive subroutine AdvertisementArea_jm_setCampaign_1(this, j_campaign)
    class(AdvertisementArea), target :: this
    character(len=*), intent(in) :: j_campaign
        this%f_campaign = j_campaign
  end subroutine
end module AdvertisementArea_m

