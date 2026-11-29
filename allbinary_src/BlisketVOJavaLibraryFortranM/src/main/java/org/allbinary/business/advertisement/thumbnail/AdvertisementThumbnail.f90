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
module AdvertisementThumbnail_m
  use JR_m
  use TwoDimensionalConstraintInterface_m
  use AdvertisementThumbnailInterface_m
  implicit none

  type, extends(AdvertisementThumbnailInterface) :: AdvertisementThumbnail
    character(len=:), allocatable :: f_imageFileName
    character(len=:), allocatable :: f_imageUrl
    class(TwoDimensionalConstraintInterface), pointer :: f_constraint => null()
  contains
    procedure :: jm_getFileName_0 => AdvertisementThumbnail_jm_getFileName_0
    procedure :: jm_getUrl_0 => AdvertisementThumbnail_jm_getUrl_0
    procedure :: jm_getTwoDimensionalConstraint_0 => AdvertisementThumbnail_jm_getTwoDimensionalConstraint_0
  end type


contains

  function AdvertisementThumbnail_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementThumbnail), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementThumbnail)
      jresult => object
    end select
  end function

  recursive function AdvertisementThumbnail_jnew_0() result(this)
    class(AdvertisementThumbnail), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementThumbnail'
    this%f_imageFileName = ''
    this%f_imageUrl = ''
    
    
    
        continue
  end function

  recursive function AdvertisementThumbnail_jm_getFileName_0(this) result(jresult)
    class(AdvertisementThumbnail), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_imageFileName
        return
  end function

  recursive function AdvertisementThumbnail_jm_getUrl_0(this) result(jresult)
    class(AdvertisementThumbnail), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_imageUrl
        return
  end function

  recursive function AdvertisementThumbnail_jm_getTwoDimensionalConstraint_0(this) result(jresult)
    class(AdvertisementThumbnail), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
        jresult => this%f_constraint
        return
  end function
end module AdvertisementThumbnail_m

