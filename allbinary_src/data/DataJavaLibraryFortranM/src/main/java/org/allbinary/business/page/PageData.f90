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
! package org.allbinary.business.page
module PageData_m
  use JR_m
  implicit none

  type, extends(JObject) :: PageData
    character(len=:), allocatable :: f_NAME
  end type

  class(PageData), pointer, save :: PageData_jcell_instance => null()
  logical, save :: PageData_jset_instance = .false.

contains

  function PageData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PageData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PageData)
      jresult => object
    end select
  end function

  function PageData_jstatic_instance() result(jresult)
    class(PageData), pointer :: jresult
    if (.not. PageData_jset_instance) then
      PageData_jset_instance = .true.
      PageData_jcell_instance => PageData_jnew_0()
    end if
    jresult => PageData_jcell_instance
  end function

  subroutine PageData_jsetstatic_instance(jvalue)
    class(PageData), target, optional :: jvalue
    PageData_jset_instance = .true.
    if (present(jvalue)) then
      PageData_jcell_instance => jvalue
    else
      PageData_jcell_instance => null()
    end if
  end subroutine

  recursive function PageData_jnew_0() result(this)
    class(PageData), pointer :: this
    allocate(this)
    this%jclass = 'PageData'
    this%f_NAME = ''
    this%f_NAME = 'PAGE_NAME'
        continue
  end function

  recursive function PageData_jm_getInstance_0() result(jresult)
    class(PageData), pointer :: jresult
        jresult => PageData_jstatic_instance()
        return
  end function
end module PageData_m

