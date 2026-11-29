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
! package org.allbinary.business.advertisement.search.category
module AdvertisementCategoryInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdvertisementCategoryInterface
  contains
    procedure :: jm_toString_0 => AdvertisementCategoryInterface_jm_toString_0
  end type


contains

  function AdvertisementCategoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementCategoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementCategoryInterface)
      jresult => object
    end select
  end function

  function AdvertisementCategoryInterface_jnew_0() result(this)
    class(AdvertisementCategoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementCategoryInterface'
  end function

  recursive function AdvertisementCategoryInterface_jm_toString_0(this) result(jresult)
    class(AdvertisementCategoryInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: AdvertisementCategoryInterface.toString'
  end function
end module AdvertisementCategoryInterface_m

