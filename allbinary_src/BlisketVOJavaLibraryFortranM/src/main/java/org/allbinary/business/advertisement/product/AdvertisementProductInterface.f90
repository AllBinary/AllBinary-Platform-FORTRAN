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
! package org.allbinary.business.advertisement.product
module AdvertisementProductInterface_m
  use JR_m
  use TwoDimensionalConstraintInterface_m
  implicit none

  type, extends(JObject) :: AdvertisementProductInterface
  contains
    procedure :: jm_getType_0 => AdvertisementProductInterface_jm_getType_0
    procedure :: jm_getLink_0 => AdvertisementProductInterface_jm_getLink_0
    procedure :: jm_getNumber_0 => AdvertisementProductInterface_jm_getNumber_0
    procedure :: jm_getTwoDimensionalConstraint_0 => AdvertisementProductInterface_jm_getTwoDimensionalConstraint_0
  end type


contains

  function AdvertisementProductInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementProductInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementProductInterface)
      jresult => object
    end select
  end function

  function AdvertisementProductInterface_jnew_0() result(this)
    class(AdvertisementProductInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementProductInterface'
  end function

  recursive function AdvertisementProductInterface_jm_getType_0(this) result(jresult)
    class(AdvertisementProductInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementProductInterface.getType'
  end function

  recursive function AdvertisementProductInterface_jm_getLink_0(this) result(jresult)
    class(AdvertisementProductInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementProductInterface.getLink'
  end function

  recursive function AdvertisementProductInterface_jm_getNumber_0(this) result(jresult)
    class(AdvertisementProductInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: AdvertisementProductInterface.getNumber'
  end function

  recursive function AdvertisementProductInterface_jm_getTwoDimensionalConstraint_0(this) result(jresult)
    class(AdvertisementProductInterface), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
    error stop 'AbstractMethodError: AdvertisementProductInterface.getTwoDimensionalConstraint'
  end function
end module AdvertisementProductInterface_m

