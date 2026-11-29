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
! package org.allbinary.logic.visual.dhtml.html.head.meta
module HtmlMetasData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlMetasData
    character(len=:), allocatable :: f_NAME
  end type

  class(HtmlMetasData), pointer, save :: HtmlMetasData_jcell_instance => null()
  logical, save :: HtmlMetasData_jset_instance = .false.

contains

  function HtmlMetasData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlMetasData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlMetasData)
      jresult => object
    end select
  end function

  function HtmlMetasData_jstatic_instance() result(jresult)
    class(HtmlMetasData), pointer :: jresult
    if (.not. HtmlMetasData_jset_instance) then
      HtmlMetasData_jset_instance = .true.
      HtmlMetasData_jcell_instance => HtmlMetasData_jnew_0()
    end if
    jresult => HtmlMetasData_jcell_instance
  end function

  subroutine HtmlMetasData_jsetstatic_instance(jvalue)
    class(HtmlMetasData), target, optional :: jvalue
    HtmlMetasData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlMetasData_jcell_instance => jvalue
    else
      HtmlMetasData_jcell_instance => null()
    end if
  end subroutine

  recursive function HtmlMetasData_jnew_0() result(this)
    class(HtmlMetasData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlMetasData'
    this%f_NAME = ''
    this%f_NAME = 'HTMLMETAS_NAME'
        continue
  end function

  recursive function HtmlMetasData_jm_getInstance_0() result(jresult)
    class(HtmlMetasData), pointer :: jresult
        jresult => HtmlMetasData_jstatic_instance()
        return
  end function
end module HtmlMetasData_m

