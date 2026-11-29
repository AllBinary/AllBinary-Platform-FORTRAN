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
! package org.allbinary.business.advertisement.search.website
module AdvertisementWebsiteInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdvertisementWebsiteInterface
  contains
    procedure :: jm_toString_0 => AdvertisementWebsiteInterface_jm_toString_0
  end type


contains

  function AdvertisementWebsiteInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementWebsiteInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementWebsiteInterface)
      jresult => object
    end select
  end function

  function AdvertisementWebsiteInterface_jnew_0() result(this)
    class(AdvertisementWebsiteInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementWebsiteInterface'
  end function

  recursive function AdvertisementWebsiteInterface_jm_toString_0(this) result(jresult)
    class(AdvertisementWebsiteInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementWebsiteInterface.toString'
  end function
end module AdvertisementWebsiteInterface_m

