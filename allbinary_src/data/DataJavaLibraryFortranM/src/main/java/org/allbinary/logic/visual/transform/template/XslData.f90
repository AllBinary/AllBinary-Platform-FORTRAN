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
! package org.allbinary.logic.visual.transform.template
module XslData_m
  use JR_m
  implicit none

  type, extends(JObject) :: XslData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_ROOT_IMPORT_URI
  end type

  class(XslData), pointer, save :: XslData_jcell_instance => null()
  logical, save :: XslData_jset_instance = .false.

contains

  function XslData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XslData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XslData)
      jresult => object
    end select
  end function

  function XslData_jstatic_instance() result(jresult)
    class(XslData), pointer :: jresult
    if (.not. XslData_jset_instance) then
      XslData_jset_instance = .true.
      XslData_jcell_instance => XslData_jnew_0()
    end if
    jresult => XslData_jcell_instance
  end function

  subroutine XslData_jsetstatic_instance(jvalue)
    class(XslData), target, optional :: jvalue
    XslData_jset_instance = .true.
    if (present(jvalue)) then
      XslData_jcell_instance => jvalue
    else
      XslData_jcell_instance => null()
    end if
  end subroutine

  recursive function XslData_jnew_0() result(this)
    class(XslData), pointer :: this
    allocate(this)
    this%jclass = 'XslData'
    this%f_NAME = ''
    this%f_ROOT_IMPORT_URI = ''
    this%f_NAME = 'XSL_NAME'
    this%f_ROOT_IMPORT_URI = 'ROOT_IMPORT_URI'
        continue
  end function

  recursive function XslData_jm_getInstance_0() result(jresult)
    class(XslData), pointer :: jresult
        jresult => XslData_jstatic_instance()
        return
  end function
end module XslData_m

