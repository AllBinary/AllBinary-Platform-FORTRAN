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
module HtmlMetaAttributeValuesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlMetaAttributeValuesData
    character(len=:), allocatable :: f_ABSTRACT
    character(len=:), allocatable :: f_DESCRIPTION
    character(len=:), allocatable :: f_KEYWORDS
  end type

  class(HtmlMetaAttributeValuesData), pointer, save :: HtmlMetaAttributeValuesData_jcell_instance => null()
  logical, save :: HtmlMetaAttributeValuesData_jset_instance = .false.

contains

  function HtmlMetaAttributeValuesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlMetaAttributeValuesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlMetaAttributeValuesData)
      jresult => object
    end select
  end function

  function HtmlMetaAttributeValuesData_jstatic_instance() result(jresult)
    class(HtmlMetaAttributeValuesData), pointer :: jresult
    if (.not. HtmlMetaAttributeValuesData_jset_instance) then
      HtmlMetaAttributeValuesData_jset_instance = .true.
      HtmlMetaAttributeValuesData_jcell_instance => HtmlMetaAttributeValuesData_jnew_0()
    end if
    jresult => HtmlMetaAttributeValuesData_jcell_instance
  end function

  subroutine HtmlMetaAttributeValuesData_jsetstatic_instance(jvalue)
    class(HtmlMetaAttributeValuesData), target, optional :: jvalue
    HtmlMetaAttributeValuesData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlMetaAttributeValuesData_jcell_instance => jvalue
    else
      HtmlMetaAttributeValuesData_jcell_instance => null()
    end if
  end subroutine

  recursive function HtmlMetaAttributeValuesData_jnew_0() result(this)
    class(HtmlMetaAttributeValuesData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlMetaAttributeValuesData'
    this%f_ABSTRACT = ''
    this%f_DESCRIPTION = ''
    this%f_KEYWORDS = ''
    this%f_ABSTRACT = 'abstract'
    this%f_DESCRIPTION = 'description'
    this%f_KEYWORDS = 'keywords'
        continue
  end function

  recursive function HtmlMetaAttributeValuesData_jm_getInstance_0() result(jresult)
    class(HtmlMetaAttributeValuesData), pointer :: jresult
        jresult => HtmlMetaAttributeValuesData_jstatic_instance()
        return
  end function
end module HtmlMetaAttributeValuesData_m

