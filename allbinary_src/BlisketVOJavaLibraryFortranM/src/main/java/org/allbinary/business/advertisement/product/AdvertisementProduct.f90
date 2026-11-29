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
module AdvertisementProduct_m
  use JR_m
  use TwoDimensionalConstraintInterface_m
  use AdvertisementProductInterface_m
  implicit none

  type, extends(AdvertisementProductInterface) :: AdvertisementProduct
    character(len=:), allocatable :: f_type
    character(len=:), allocatable :: f_link
    integer(4) :: f_number = 0
    class(TwoDimensionalConstraintInterface), pointer :: f_constraint => null()
  contains
    procedure :: jm_getType_0 => AdvertisementProduct_jm_getType_0
    procedure :: jm_getLink_0 => AdvertisementProduct_jm_getLink_0
    procedure :: jm_getNumber_0 => AdvertisementProduct_jm_getNumber_0
    procedure :: jm_getTwoDimensionalConstraint_0 => AdvertisementProduct_jm_getTwoDimensionalConstraint_0
  end type


contains

  function AdvertisementProduct_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementProduct), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementProduct)
      jresult => object
    end select
  end function

  recursive function AdvertisementProduct_jnew_0() result(this)
    class(AdvertisementProduct), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementProduct'
    this%f_type = ''
    this%f_link = ''
    
    
    
    
        continue
  end function

  recursive function AdvertisementProduct_jm_getType_0(this) result(jresult)
    class(AdvertisementProduct), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_type
        return
  end function

  recursive function AdvertisementProduct_jm_getLink_0(this) result(jresult)
    class(AdvertisementProduct), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_link
        return
  end function

  recursive function AdvertisementProduct_jm_getNumber_0(this) result(jresult)
    class(AdvertisementProduct), target :: this
    integer(4) :: jresult
        jresult = this%f_number
        return
  end function

  recursive function AdvertisementProduct_jm_getTwoDimensionalConstraint_0(this) result(jresult)
    class(AdvertisementProduct), target :: this
    class(TwoDimensionalConstraintInterface), pointer :: jresult
        jresult => this%f_constraint
        return
  end function
end module AdvertisementProduct_m

