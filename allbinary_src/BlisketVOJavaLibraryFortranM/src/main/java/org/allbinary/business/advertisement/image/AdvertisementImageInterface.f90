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
module AdvertisementImageInterface_m
  use JR_m
  use TwoDimensionalConstraintInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementImageInterface
  contains
    procedure :: jm_getFileName_0 => AdvertisementImageInterface_jm_getFileName_0
    procedure :: jm_getUrl_0 => AdvertisementImageInterface_jm_getUrl_0
    procedure :: jm_getTwoDimensionalConstraint_0 => AdvertisementImageInterface_jm_getTwoDimensionalConstraint_0
  end type


contains

  function AdvertisementImageInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementImageInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementImageInterface)
      jresult => object
    end select
  end function

  function AdvertisementImageInterface_jnew_0() result(this)
    class(AdvertisementImageInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementImageInterface'
  end function

  recursive function AdvertisementImageInterface_jm_getFileName_0(this) result(jresult)
    class(AdvertisementImageInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementImageInterface.getFileName'
  end function

  recursive function AdvertisementImageInterface_jm_getUrl_0(this) result(jresult)
    class(AdvertisementImageInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementImageInterface.getUrl'
  end function

  recursive function AdvertisementImageInterface_jm_getTwoDimensionalConstraint_0(this) result(jresult)
    class(AdvertisementImageInterface), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementImageInterface.getTwoDimensionalConstraint'
  end function
end module AdvertisementImageInterface_m

