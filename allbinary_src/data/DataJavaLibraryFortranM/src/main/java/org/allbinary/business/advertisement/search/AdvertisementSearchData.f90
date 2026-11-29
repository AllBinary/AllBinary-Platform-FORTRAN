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
! package org.allbinary.business.advertisement.search
module AdvertisementSearchData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdvertisementSearchData
    character(len=:), allocatable :: f_TITLE
    character(len=:), allocatable :: f_PRICE
    character(len=:), allocatable :: f_RELEVANCY
    character(len=:), allocatable :: f_POPULARITY
  end type

  class(AdvertisementSearchData), pointer, save :: AdvertisementSearchData_jcell_instance => null()
  logical, save :: AdvertisementSearchData_jset_instance = .false.

contains

  function AdvertisementSearchData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementSearchData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementSearchData)
      jresult => object
    end select
  end function

  function AdvertisementSearchData_jstatic_instance() result(jresult)
    class(AdvertisementSearchData), pointer :: jresult
    if (.not. AdvertisementSearchData_jset_instance) then
      AdvertisementSearchData_jset_instance = .true.
      AdvertisementSearchData_jcell_instance => AdvertisementSearchData_jnew_0()
    end if
    jresult => AdvertisementSearchData_jcell_instance
  end function

  subroutine AdvertisementSearchData_jsetstatic_instance(jvalue)
    class(AdvertisementSearchData), target, optional :: jvalue
    AdvertisementSearchData_jset_instance = .true.
    if (present(jvalue)) then
      AdvertisementSearchData_jcell_instance => jvalue
    else
      AdvertisementSearchData_jcell_instance => null()
    end if
  end subroutine

  recursive function AdvertisementSearchData_jnew_0() result(this)
    class(AdvertisementSearchData), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementSearchData'
    this%f_TITLE = ''
    this%f_PRICE = ''
    this%f_RELEVANCY = ''
    this%f_POPULARITY = ''
    this%f_TITLE = 'AFFILIATE_TITLE'
    this%f_PRICE = 'AFFILIATE_PRICE'
    this%f_RELEVANCY = 'AFFILIATE_RELEVANCY'
    this%f_POPULARITY = 'AFFILIATE_POPULARITY'
        continue
  end function

  recursive function AdvertisementSearchData_jm_getInstance_0() result(jresult)
    class(AdvertisementSearchData), pointer :: jresult
        jresult => AdvertisementSearchData_jstatic_instance()
        return
  end function
end module AdvertisementSearchData_m

