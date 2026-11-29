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
! package org.allbinary.business.context.modules.storefront
module StoreFrontsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StoreFrontsData
    character(len=:), allocatable :: f_TYPE
    character(len=:), allocatable :: f_RETAIL
    character(len=:), allocatable :: f_SUBSCRIPTION
    character(len=:), allocatable :: f_AUCTION
    character(len=:), allocatable :: f_NEWS
    character(len=:), allocatable :: f_BLOG
    character(len=:), allocatable :: f_FORUM
  end type

  class(StoreFrontsData), pointer, save :: StoreFrontsData_jcell_instance => null()
  logical, save :: StoreFrontsData_jset_instance = .false.

contains

  function StoreFrontsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsData)
      jresult => object
    end select
  end function

  function StoreFrontsData_jstatic_instance() result(jresult)
    class(StoreFrontsData), pointer :: jresult
    if (.not. StoreFrontsData_jset_instance) then
      StoreFrontsData_jset_instance = .true.
      StoreFrontsData_jcell_instance => StoreFrontsData_jnew_0()
    end if
    jresult => StoreFrontsData_jcell_instance
  end function

  subroutine StoreFrontsData_jsetstatic_instance(jvalue)
    class(StoreFrontsData), target, optional :: jvalue
    StoreFrontsData_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontsData_jcell_instance => jvalue
    else
      StoreFrontsData_jcell_instance => null()
    end if
  end subroutine

  function StoreFrontsData_jnew_0() result(this)
    class(StoreFrontsData), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontsData'
    this%f_TYPE = ''
    this%f_RETAIL = ''
    this%f_SUBSCRIPTION = ''
    this%f_AUCTION = ''
    this%f_NEWS = ''
    this%f_BLOG = ''
    this%f_FORUM = ''
    this%f_TYPE = 'STOREFRONTS_TYPE'
    this%f_RETAIL = 'STOREFRONTS_RETAIL'
    this%f_SUBSCRIPTION = 'STOREFRONTS_SUBSCRIPTION'
    this%f_AUCTION = 'STOREFRONTS_AUCTION'
    this%f_NEWS = 'STOREFRONTS_NEWS'
    this%f_BLOG = 'STOREFRONTS_BLOG'
    this%f_FORUM = 'STOREFRONTS_FORUM'
  end function

  recursive function StoreFrontsData_jm_getInstance_0() result(jresult)
    class(StoreFrontsData), pointer :: jresult
        jresult => StoreFrontsData_jstatic_instance()
        return
  end function
end module StoreFrontsData_m

