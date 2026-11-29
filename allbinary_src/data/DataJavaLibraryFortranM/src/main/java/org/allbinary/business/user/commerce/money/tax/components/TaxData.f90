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
! package org.allbinary.business.user.commerce.money.tax.components
module TaxData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TaxData
  end type

  character(len=:), allocatable, save :: TaxData_jcell_NAME
  logical, save :: TaxData_jset_NAME = .false.
  character(len=:), allocatable, save :: TaxData_jcell_RATE
  logical, save :: TaxData_jset_RATE = .false.

contains

  function TaxData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TaxData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TaxData)
      jresult => object
    end select
  end function

  function TaxData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TaxData_jset_NAME) then
      TaxData_jset_NAME = .true.
      TaxData_jcell_NAME = 'TAX_NAME'
    end if
    jresult = TaxData_jcell_NAME
  end function

  subroutine TaxData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TaxData_jset_NAME = .true.
    TaxData_jcell_NAME = jvalue
  end subroutine

  function TaxData_jstatic_RATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TaxData_jset_RATE) then
      TaxData_jset_RATE = .true.
      TaxData_jcell_RATE = 'TAX_RATE'
    end if
    jresult = TaxData_jcell_RATE
  end function

  subroutine TaxData_jsetstatic_RATE(jvalue)
    character(len=*), intent(in) :: jvalue
    TaxData_jset_RATE = .true.
    TaxData_jcell_RATE = jvalue
  end subroutine

  recursive function TaxData_jnew_0() result(this)
    class(TaxData), pointer :: this
    allocate(this)
    this%jclass = 'TaxData'
        continue
  end function
end module TaxData_m

