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
! package org.allbinary.business.quoterequest
module QuoteRequestData_m
  use JR_m
  implicit none

  type, extends(JObject) :: QuoteRequestData
    character(len=:), allocatable :: f_ID
    character(len=:), allocatable :: f_PROJECT_INFO
    character(len=:), allocatable :: f_CUSTOMER_COMMENTS
    character(len=:), allocatable :: f_BUDGET
    character(len=:), allocatable :: f_TIMEFRAME
    character(len=:), allocatable :: f_COMMENTS
  end type

  class(QuoteRequestData), pointer, save :: QuoteRequestData_jcell_instance => null()
  logical, save :: QuoteRequestData_jset_instance = .false.

contains

  function QuoteRequestData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestData)
      jresult => object
    end select
  end function

  function QuoteRequestData_jstatic_instance() result(jresult)
    class(QuoteRequestData), pointer :: jresult
    if (.not. QuoteRequestData_jset_instance) then
      QuoteRequestData_jset_instance = .true.
      QuoteRequestData_jcell_instance => QuoteRequestData_jnew_0()
    end if
    jresult => QuoteRequestData_jcell_instance
  end function

  subroutine QuoteRequestData_jsetstatic_instance(jvalue)
    class(QuoteRequestData), target, optional :: jvalue
    QuoteRequestData_jset_instance = .true.
    if (present(jvalue)) then
      QuoteRequestData_jcell_instance => jvalue
    else
      QuoteRequestData_jcell_instance => null()
    end if
  end subroutine

  recursive function QuoteRequestData_jnew_0() result(this)
    class(QuoteRequestData), pointer :: this
    allocate(this)
    this%jclass = 'QuoteRequestData'
    this%f_ID = ''
    this%f_PROJECT_INFO = ''
    this%f_CUSTOMER_COMMENTS = ''
    this%f_BUDGET = ''
    this%f_TIMEFRAME = ''
    this%f_COMMENTS = ''
    this%f_ID = 'QUOTEREQUEST_ID'
    this%f_PROJECT_INFO = 'QUOTEREQUEST_PROJECT_INFO'
    this%f_CUSTOMER_COMMENTS = 'QUOTEREQUEST_CUSTOMER_COMMENTS'
    this%f_BUDGET = 'QUOTEREQUEST_BUDGET'
    this%f_TIMEFRAME = 'QUOTEREQUEST_TIMEFRAME'
    this%f_COMMENTS = 'QUOTEREQUEST_COMMENTS'
        continue
  end function

  recursive function QuoteRequestData_jm_getInstance_0() result(jresult)
    class(QuoteRequestData), pointer :: jresult
        jresult => QuoteRequestData_jstatic_instance()
        return
  end function
end module QuoteRequestData_m

