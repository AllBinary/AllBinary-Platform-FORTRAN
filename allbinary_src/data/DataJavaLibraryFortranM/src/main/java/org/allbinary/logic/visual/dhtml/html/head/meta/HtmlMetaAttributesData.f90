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
module HtmlMetaAttributesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlMetaAttributesData
    character(len=:), allocatable :: f_NAME_VALUE
    character(len=:), allocatable :: f_HTTP_EQUIV_VALUE
  end type

  class(HtmlMetaAttributesData), pointer, save :: HtmlMetaAttributesData_jcell_instance => null()
  logical, save :: HtmlMetaAttributesData_jset_instance = .false.

contains

  function HtmlMetaAttributesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlMetaAttributesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlMetaAttributesData)
      jresult => object
    end select
  end function

  function HtmlMetaAttributesData_jstatic_instance() result(jresult)
    class(HtmlMetaAttributesData), pointer :: jresult
    if (.not. HtmlMetaAttributesData_jset_instance) then
      HtmlMetaAttributesData_jset_instance = .true.
      HtmlMetaAttributesData_jcell_instance => HtmlMetaAttributesData_jnew_0()
    end if
    jresult => HtmlMetaAttributesData_jcell_instance
  end function

  subroutine HtmlMetaAttributesData_jsetstatic_instance(jvalue)
    class(HtmlMetaAttributesData), target, optional :: jvalue
    HtmlMetaAttributesData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlMetaAttributesData_jcell_instance => jvalue
    else
      HtmlMetaAttributesData_jcell_instance => null()
    end if
  end subroutine

  recursive function HtmlMetaAttributesData_jnew_0() result(this)
    class(HtmlMetaAttributesData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlMetaAttributesData'
    this%f_NAME_VALUE = ''
    this%f_HTTP_EQUIV_VALUE = ''
    this%f_NAME_VALUE = 'name'
    this%f_HTTP_EQUIV_VALUE = 'http-equiv'
        continue
  end function

  recursive function HtmlMetaAttributesData_jm_getInstance_0() result(jresult)
    class(HtmlMetaAttributesData), pointer :: jresult
        jresult => HtmlMetaAttributesData_jstatic_instance()
        return
  end function
end module HtmlMetaAttributesData_m

