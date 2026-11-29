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
module BasicAdvertisementWebsite_m
  use JR_m
  use AdvertisementWebsiteInterface_m
  implicit none

  type, extends(AdvertisementWebsiteInterface) :: BasicAdvertisementWebsite
    character(len=:), allocatable :: f_websiteId
  contains
    procedure :: jm_toString_0 => BasicAdvertisementWebsite_jm_toString_0
  end type


contains

  function BasicAdvertisementWebsite_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicAdvertisementWebsite), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicAdvertisementWebsite)
      jresult => object
    end select
  end function

  recursive function BasicAdvertisementWebsite_jnew_1(j_websiteId) result(this)
    character(len=*), intent(in) :: j_websiteId
    class(BasicAdvertisementWebsite), pointer :: this
    allocate(this)
    this%jclass = 'BasicAdvertisementWebsite'
    this%f_websiteId = ''
    
        this%f_websiteId = j_websiteId
  end function

  recursive function BasicAdvertisementWebsite_jm_toString_0(this) result(jresult)
    class(BasicAdvertisementWebsite), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_websiteId
        return
  end function
end module BasicAdvertisementWebsite_m

