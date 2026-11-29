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
module AdvertisementAreaConstraintsInterface_m
  use JR_m
  use DisplayInBrowserContraintsInterface_m
  use TwoDimensionalConstraintInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementAreaConstraintsInterface
  contains
    procedure :: jm_getDisplayInBrowserContraints_0 => AdvertisementAreaConstraintsInterface_jm_getDisplayInB_8615d89b
    procedure :: jm_getTwoDimensionContraints_0 => AdvertisementAreaConstraintsInterface_jm_getTwoDimensi_09d5d9f4
  end type


contains

  function AdvertisementAreaConstraintsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreaConstraintsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreaConstraintsInterface)
      jresult => object
    end select
  end function

  function AdvertisementAreaConstraintsInterface_jnew_0() result(this)
    class(AdvertisementAreaConstraintsInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementAreaConstraintsInterface'
  end function

  recursive function AdvertisementAreaConstraintsInterface_jm_getDisplayInB_8615d89b(this) result(jresult)
    class(AdvertisementAreaConstraintsInterface), target :: this
    class(DisplayInBrowserContraintsInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaConstraintsInterface.getDisplayInBrowserContraints'
  end function

  recursive function AdvertisementAreaConstraintsInterface_jm_getTwoDimensi_09d5d9f4(this) result(jresult)
    class(AdvertisementAreaConstraintsInterface), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementAreaConstraintsInterface.getTwoDimensionContraints'
  end function
end module AdvertisementAreaConstraintsInterface_m

