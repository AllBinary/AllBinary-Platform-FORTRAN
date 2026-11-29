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
! package org.allbinary.business.advertisement.thumbnail
module AdvertisementThumbnailInterface_m
  use JR_m
  use AdvertisementImageInterface_m
  implicit none

  type, extends(AdvertisementImageInterface) :: AdvertisementThumbnailInterface
  end type


contains

  function AdvertisementThumbnailInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementThumbnailInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementThumbnailInterface)
      jresult => object
    end select
  end function

  function AdvertisementThumbnailInterface_jnew_0() result(this)
    class(AdvertisementThumbnailInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementThumbnailInterface'
  end function
end module AdvertisementThumbnailInterface_m

