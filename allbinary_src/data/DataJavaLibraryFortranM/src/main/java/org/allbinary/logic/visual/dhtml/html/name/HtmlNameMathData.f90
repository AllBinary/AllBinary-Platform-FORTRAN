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
! package org.allbinary.logic.visual.dhtml.html.name
module HtmlNameMathData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlNameMathData
    character(len=:), allocatable :: f_EQUALS
    character(len=:), allocatable :: f_PLUS
    character(len=:), allocatable :: f_MINUS
    character(len=:), allocatable :: f_DIVIDE
    character(len=:), allocatable :: f_MULTIPLY
  end type

  class(HtmlNameMathData), pointer, save :: HtmlNameMathData_jcell_instance => null()
  logical, save :: HtmlNameMathData_jset_instance = .false.

contains

  function HtmlNameMathData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlNameMathData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlNameMathData)
      jresult => object
    end select
  end function

  function HtmlNameMathData_jstatic_instance() result(jresult)
    class(HtmlNameMathData), pointer :: jresult
    if (.not. HtmlNameMathData_jset_instance) then
      HtmlNameMathData_jset_instance = .true.
      HtmlNameMathData_jcell_instance => HtmlNameMathData_jnew_0()
    end if
    jresult => HtmlNameMathData_jcell_instance
  end function

  subroutine HtmlNameMathData_jsetstatic_instance(jvalue)
    class(HtmlNameMathData), target, optional :: jvalue
    HtmlNameMathData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlNameMathData_jcell_instance => jvalue
    else
      HtmlNameMathData_jcell_instance => null()
    end if
  end subroutine

  recursive function HtmlNameMathData_jnew_0() result(this)
    class(HtmlNameMathData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlNameMathData'
    this%f_EQUALS = ''
    this%f_PLUS = ''
    this%f_MINUS = ''
    this%f_DIVIDE = ''
    this%f_MULTIPLY = ''
    this%f_EQUALS = '_EQUALS_'
    this%f_PLUS = '_PLUS_'
    this%f_MINUS = '_MINUS_'
    this%f_DIVIDE = '_DIVIDE_'
    this%f_MULTIPLY = '_MULTIPLY_'
        continue
  end function

  recursive function HtmlNameMathData_jm_getInstance_0() result(jresult)
    class(HtmlNameMathData), pointer :: jresult
        jresult => HtmlNameMathData_jstatic_instance()
        return
  end function
end module HtmlNameMathData_m

