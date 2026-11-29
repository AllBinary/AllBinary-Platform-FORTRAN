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
! package org.allbinary.logic.visual.dhtml.style.css.property.font
module FontFamilyData_m
  use JR_m
  implicit none

  type, extends(JObject) :: FontFamilyData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_VALUE
  end type

  class(FontFamilyData), pointer, save :: FontFamilyData_jcell_instance => null()
  logical, save :: FontFamilyData_jset_instance = .false.

contains

  function FontFamilyData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FontFamilyData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FontFamilyData)
      jresult => object
    end select
  end function

  function FontFamilyData_jstatic_instance() result(jresult)
    class(FontFamilyData), pointer :: jresult
    if (.not. FontFamilyData_jset_instance) then
      FontFamilyData_jset_instance = .true.
      FontFamilyData_jcell_instance => FontFamilyData_jnew_0()
    end if
    jresult => FontFamilyData_jcell_instance
  end function

  subroutine FontFamilyData_jsetstatic_instance(jvalue)
    class(FontFamilyData), target, optional :: jvalue
    FontFamilyData_jset_instance = .true.
    if (present(jvalue)) then
      FontFamilyData_jcell_instance => jvalue
    else
      FontFamilyData_jcell_instance => null()
    end if
  end subroutine

  recursive function FontFamilyData_jnew_0() result(this)
    class(FontFamilyData), pointer :: this
    allocate(this)
    this%jclass = 'FontFamilyData'
    this%f_NAME = ''
    this%f_VALUE = ''
    this%f_NAME = 'FONT_FAMILY_NAME'
    this%f_VALUE = 'font-family'
        continue
  end function

  recursive function FontFamilyData_jm_getInstance_0() result(jresult)
    class(FontFamilyData), pointer :: jresult
        jresult => FontFamilyData_jstatic_instance()
        return
  end function
end module FontFamilyData_m

