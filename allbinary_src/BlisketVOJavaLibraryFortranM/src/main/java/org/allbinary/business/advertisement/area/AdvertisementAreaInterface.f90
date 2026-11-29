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
module AdvertisementAreaInterface_m
  use JR_m
  use AdvertisementAreaConstraintsInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementAreaInterface
  contains
    procedure :: jm_getName_0 => AdvertisementAreaInterface_jm_getName_0
    procedure :: jm_getStoreName_0 => AdvertisementAreaInterface_jm_getStoreName_0
    procedure :: jm_getDescription_0 => AdvertisementAreaInterface_jm_getDescription_0
    procedure :: jm_getConstraints_0 => AdvertisementAreaInterface_jm_getConstraints_0
    procedure :: jm_getCampaign_0 => AdvertisementAreaInterface_jm_getCampaign_0
    procedure :: jm_setName_1 => AdvertisementAreaInterface_jm_setName_1
    procedure :: jm_setStoreName_1 => AdvertisementAreaInterface_jm_setStoreName_1
    procedure :: jm_setDescription_1 => AdvertisementAreaInterface_jm_setDescription_1
    procedure :: jm_setConstraints_1 => AdvertisementAreaInterface_jm_setConstraints_1
    procedure :: jm_setCampaign_1 => AdvertisementAreaInterface_jm_setCampaign_1
  end type


contains

  function AdvertisementAreaInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreaInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreaInterface)
      jresult => object
    end select
  end function

  function AdvertisementAreaInterface_jnew_0() result(this)
    class(AdvertisementAreaInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementAreaInterface'
  end function

  recursive function AdvertisementAreaInterface_jm_getName_0(this) result(jresult)
    class(AdvertisementAreaInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaInterface.getName'
  end function

  recursive function AdvertisementAreaInterface_jm_getStoreName_0(this) result(jresult)
    class(AdvertisementAreaInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaInterface.getStoreName'
  end function

  recursive function AdvertisementAreaInterface_jm_getDescription_0(this) result(jresult)
    class(AdvertisementAreaInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaInterface.getDescription'
  end function

  recursive function AdvertisementAreaInterface_jm_getConstraints_0(this) result(jresult)
    class(AdvertisementAreaInterface), target :: this
    class(AdvertisementAreaConstraintsInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaInterface.getConstraints'
  end function

  recursive function AdvertisementAreaInterface_jm_getCampaign_0(this) result(jresult)
    class(AdvertisementAreaInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaInterface.getCampaign'
  end function

  recursive subroutine AdvertisementAreaInterface_jm_setName_1(this, j_name)
    class(AdvertisementAreaInterface), target :: this
    character(len=*), intent(in) :: j_name
    error stop 'AbstractMethodError: AdvertisementAreaInterface.setName'
  end subroutine

  recursive subroutine AdvertisementAreaInterface_jm_setStoreName_1(this, j_storeName)
    class(AdvertisementAreaInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    error stop 'AbstractMethodError: AdvertisementAreaInterface.setStoreName'
  end subroutine

  recursive subroutine AdvertisementAreaInterface_jm_setDescription_1(this, j_description)
    class(AdvertisementAreaInterface), target :: this
    character(len=*), intent(in) :: j_description
    error stop 'AbstractMethodError: AdvertisementAreaInterface.setDescription'
  end subroutine

  recursive subroutine AdvertisementAreaInterface_jm_setConstraints_1(this, j_advertisementConstraintsInterface)
    class(AdvertisementAreaInterface), target :: this
    class(AdvertisementAreaConstraintsInterface), target, optional :: j_advertisementConstraintsInterface
    error stop 'AbstractMethodError: AdvertisementAreaInterface.setConstraints'
  end subroutine

  recursive subroutine AdvertisementAreaInterface_jm_setCampaign_1(this, j_campaign)
    class(AdvertisementAreaInterface), target :: this
    character(len=*), intent(in) :: j_campaign
    error stop 'AbstractMethodError: AdvertisementAreaInterface.setCampaign'
  end subroutine
end module AdvertisementAreaInterface_m

