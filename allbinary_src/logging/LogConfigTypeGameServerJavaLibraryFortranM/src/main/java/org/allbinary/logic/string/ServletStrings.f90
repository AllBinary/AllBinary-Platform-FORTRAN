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
! package org.allbinary.logic.string
module ServletStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: ServletStrings
    character(len=:), allocatable :: f_DOPOST
    character(len=:), allocatable :: f_DOGET
    character(len=:), allocatable :: f_REQUEST_EXCEPTION
  end type

  class(ServletStrings), pointer, save :: ServletStrings_jcell_instance => null()
  logical, save :: ServletStrings_jset_instance = .false.

contains

  function ServletStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ServletStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ServletStrings)
      jresult => object
    end select
  end function

  function ServletStrings_jstatic_instance() result(jresult)
    class(ServletStrings), pointer :: jresult
    if (.not. ServletStrings_jset_instance) then
      ServletStrings_jset_instance = .true.
      ServletStrings_jcell_instance => ServletStrings_jnew_0()
    end if
    jresult => ServletStrings_jcell_instance
  end function

  subroutine ServletStrings_jsetstatic_instance(jvalue)
    class(ServletStrings), target, optional :: jvalue
    ServletStrings_jset_instance = .true.
    if (present(jvalue)) then
      ServletStrings_jcell_instance => jvalue
    else
      ServletStrings_jcell_instance => null()
    end if
  end subroutine

  function ServletStrings_jnew_0() result(this)
    class(ServletStrings), pointer :: this
    allocate(this)
    this%jclass = 'ServletStrings'
    this%f_DOPOST = ''
    this%f_DOGET = ''
    this%f_REQUEST_EXCEPTION = ''
    this%f_DOPOST = 'doPost'
    this%f_DOGET = 'doGet'
    this%f_REQUEST_EXCEPTION = 'Request Failed'
  end function

  recursive function ServletStrings_jm_getInstance_0() result(jresult)
    class(ServletStrings), pointer :: jresult
        jresult => ServletStrings_jstatic_instance()
        return
  end function
end module ServletStrings_m

