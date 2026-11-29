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
module HtmlMetaData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlMetaData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_LABEL
    character(len=:), allocatable :: f_VALUE
  end type

  class(HtmlMetaData), pointer, save :: HtmlMetaData_jcell_instance => null()
  logical, save :: HtmlMetaData_jset_instance = .false.

contains

  function HtmlMetaData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlMetaData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlMetaData)
      jresult => object
    end select
  end function

  function HtmlMetaData_jstatic_instance() result(jresult)
    class(HtmlMetaData), pointer :: jresult
    if (.not. HtmlMetaData_jset_instance) then
      HtmlMetaData_jset_instance = .true.
      HtmlMetaData_jcell_instance => HtmlMetaData_jnew_0()
    end if
    jresult => HtmlMetaData_jcell_instance
  end function

  subroutine HtmlMetaData_jsetstatic_instance(jvalue)
    class(HtmlMetaData), target, optional :: jvalue
    HtmlMetaData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlMetaData_jcell_instance => jvalue
    else
      HtmlMetaData_jcell_instance => null()
    end if
  end subroutine

  recursive function HtmlMetaData_jnew_0() result(this)
    class(HtmlMetaData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlMetaData'
    this%f_NAME = ''
    this%f_LABEL = ''
    this%f_VALUE = ''
    this%f_NAME = 'HTMLMETA_NAME'
    this%f_LABEL = 'HTMLMETA_LABEL'
    this%f_VALUE = 'meta'
        continue
  end function

  recursive function HtmlMetaData_jm_getInstance_0() result(jresult)
    class(HtmlMetaData), pointer :: jresult
        jresult => HtmlMetaData_jstatic_instance()
        return
  end function
end module HtmlMetaData_m

