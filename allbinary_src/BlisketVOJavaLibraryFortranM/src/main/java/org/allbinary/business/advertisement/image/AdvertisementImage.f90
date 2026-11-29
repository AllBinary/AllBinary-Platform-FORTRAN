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
! package org.allbinary.business.advertisement.image
module AdvertisementImage_m
  use JR_m
  use TwoDimensionalConstraintInterface_m
  use AdvertisementImageInterface_m
  implicit none

  type, extends(AdvertisementImageInterface) :: AdvertisementImage
    character(len=:), allocatable :: f_imageFileName
    character(len=:), allocatable :: f_imageUrl
    class(TwoDimensionalConstraintInterface), pointer :: f_constraint => null()
  contains
    procedure :: jm_getFileName_0 => AdvertisementImage_jm_getFileName_0
    procedure :: jm_getUrl_0 => AdvertisementImage_jm_getUrl_0
    procedure :: jm_getTwoDimensionalConstraint_0 => AdvertisementImage_jm_getTwoDimensionalConstraint_0
  end type


contains

  function AdvertisementImage_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementImage), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementImage)
      jresult => object
    end select
  end function

  recursive function AdvertisementImage_jnew_0() result(this)
    class(AdvertisementImage), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementImage'
    this%f_imageFileName = ''
    this%f_imageUrl = ''
    
    
    
        continue
  end function

  recursive function AdvertisementImage_jm_getFileName_0(this) result(jresult)
    class(AdvertisementImage), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_imageFileName
        return
  end function

  recursive function AdvertisementImage_jm_getUrl_0(this) result(jresult)
    class(AdvertisementImage), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_imageUrl
        return
  end function

  recursive function AdvertisementImage_jm_getTwoDimensionalConstraint_0(this) result(jresult)
    class(AdvertisementImage), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
        jresult => this%f_constraint
        return
  end function
end module AdvertisementImage_m

