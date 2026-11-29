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
module HtmlMetaAttributeDataFactory_m
  use JR_m
  use HtmlMetaAttributeData_m
  implicit none

  type, extends(JObject) :: HtmlMetaAttributeDataFactory
    class(HtmlMetaAttributeData), pointer :: f_NAME => null()
    class(HtmlMetaAttributeData), pointer :: f_HTTP_EQUIV => null()
    class(HtmlMetaAttributeData), pointer :: f_CONTENT => null()
  end type

  class(HtmlMetaAttributeDataFactory), pointer, save :: HtmlMetaAttributeDataFactory_jcell_instance => null()
  logical, save :: HtmlMetaAttributeDataFactory_jset_instance = .false.

contains

  function HtmlMetaAttributeDataFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlMetaAttributeDataFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlMetaAttributeDataFactory)
      jresult => object
    end select
  end function

  function HtmlMetaAttributeDataFactory_jstatic_instance() result(jresult)
    class(HtmlMetaAttributeDataFactory), pointer :: jresult
    if (.not. HtmlMetaAttributeDataFactory_jset_instance) then
      HtmlMetaAttributeDataFactory_jset_instance = .true.
      HtmlMetaAttributeDataFactory_jcell_instance => HtmlMetaAttributeDataFactory_jnew_0()
    end if
    jresult => HtmlMetaAttributeDataFactory_jcell_instance
  end function

  subroutine HtmlMetaAttributeDataFactory_jsetstatic_instance(jvalue)
    class(HtmlMetaAttributeDataFactory), target, optional :: jvalue
    HtmlMetaAttributeDataFactory_jset_instance = .true.
    if (present(jvalue)) then
      HtmlMetaAttributeDataFactory_jcell_instance => jvalue
    else
      HtmlMetaAttributeDataFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function HtmlMetaAttributeDataFactory_jnew_0() result(this)
    class(HtmlMetaAttributeDataFactory), pointer :: this
    allocate(this)
    this%jclass = 'HtmlMetaAttributeDataFactory'
    this%f_NAME => HtmlMetaAttributeData_jnew_2(0, 'HTMLMETA_ATTRIBUTE_NAME')
    this%f_HTTP_EQUIV => HtmlMetaAttributeData_jnew_2(1, 'HTMLMETA_ATTRIBUTE_HTTPEQUIV')
    this%f_CONTENT => HtmlMetaAttributeData_jnew_2(2, 'HTMLMETA_ATTRIBUTE_CONTENT')
        continue
  end function

  recursive function HtmlMetaAttributeDataFactory_jm_getInstance_0() result(jresult)
    class(HtmlMetaAttributeDataFactory), pointer :: jresult
        jresult => HtmlMetaAttributeDataFactory_jstatic_instance()
        return
  end function
end module HtmlMetaAttributeDataFactory_m

