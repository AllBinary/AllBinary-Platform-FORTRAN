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
! package org.allbinary.business.advertisement
module AdvertisementData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdvertisementData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
  end type

  class(AdvertisementData), pointer, save :: AdvertisementData_jcell_instance => null()
  logical, save :: AdvertisementData_jset_instance = .false.

contains

  function AdvertisementData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementData)
      jresult => object
    end select
  end function

  function AdvertisementData_jstatic_instance() result(jresult)
    class(AdvertisementData), pointer :: jresult
    if (.not. AdvertisementData_jset_instance) then
      AdvertisementData_jset_instance = .true.
      AdvertisementData_jcell_instance => AdvertisementData_jnew_0()
    end if
    jresult => AdvertisementData_jcell_instance
  end function

  subroutine AdvertisementData_jsetstatic_instance(jvalue)
    class(AdvertisementData), target, optional :: jvalue
    AdvertisementData_jset_instance = .true.
    if (present(jvalue)) then
      AdvertisementData_jcell_instance => jvalue
    else
      AdvertisementData_jcell_instance => null()
    end if
  end subroutine

  recursive function AdvertisementData_jnew_0() result(this)
    class(AdvertisementData), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementData'
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_NAME = 'ADVERTISEMENT_NAME'
    this%f_DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION'
        continue
  end function

  recursive function AdvertisementData_jm_getInstance_0() result(jresult)
    class(AdvertisementData), pointer :: jresult
        jresult => AdvertisementData_jstatic_instance()
        return
  end function
end module AdvertisementData_m

