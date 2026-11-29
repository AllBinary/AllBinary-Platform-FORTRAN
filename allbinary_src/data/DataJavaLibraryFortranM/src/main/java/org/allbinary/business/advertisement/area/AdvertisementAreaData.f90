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
module AdvertisementAreaData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AdvertisementAreaData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
    character(len=:), allocatable :: f_CONSTRAINTS
  end type

  class(AdvertisementAreaData), pointer, save :: AdvertisementAreaData_jcell_instance => null()
  logical, save :: AdvertisementAreaData_jset_instance = .false.

contains

  function AdvertisementAreaData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvertisementAreaData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvertisementAreaData)
      jresult => object
    end select
  end function

  function AdvertisementAreaData_jstatic_instance() result(jresult)
    class(AdvertisementAreaData), pointer :: jresult
    if (.not. AdvertisementAreaData_jset_instance) then
      AdvertisementAreaData_jset_instance = .true.
      AdvertisementAreaData_jcell_instance => AdvertisementAreaData_jnew_0()
    end if
    jresult => AdvertisementAreaData_jcell_instance
  end function

  subroutine AdvertisementAreaData_jsetstatic_instance(jvalue)
    class(AdvertisementAreaData), target, optional :: jvalue
    AdvertisementAreaData_jset_instance = .true.
    if (present(jvalue)) then
      AdvertisementAreaData_jcell_instance => jvalue
    else
      AdvertisementAreaData_jcell_instance => null()
    end if
  end subroutine

  recursive function AdvertisementAreaData_jnew_0() result(this)
    class(AdvertisementAreaData), pointer :: this
    allocate(this)
    this%jclass = 'AdvertisementAreaData'
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_CONSTRAINTS = ''
    this%f_NAME = 'ADVERTISEMENT_NAME'
    this%f_DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION'
    this%f_CONSTRAINTS = 'ADVERTISEMENT_CONSTRAINTS'
        continue
  end function

  recursive function AdvertisementAreaData_jm_getInstance_0() result(jresult)
    class(AdvertisementAreaData), pointer :: jresult
        jresult => AdvertisementAreaData_jstatic_instance()
        return
  end function
end module AdvertisementAreaData_m

