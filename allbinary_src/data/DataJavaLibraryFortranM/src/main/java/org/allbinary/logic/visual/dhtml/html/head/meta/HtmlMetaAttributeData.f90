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
module HtmlMetaAttributeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: HtmlMetaAttributeData
    integer(4) :: f_id = 0
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_equals_1 => HtmlMetaAttributeData_jm_equals_1
    procedure :: jm_toString_0 => HtmlMetaAttributeData_jm_toString_0
  end type


contains

  function HtmlMetaAttributeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlMetaAttributeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlMetaAttributeData)
      jresult => object
    end select
  end function

  recursive function HtmlMetaAttributeData_jnew_2(j_id, j_value) result(this)
    integer(4), value :: j_id
    character(len=*), intent(in) :: j_value
    class(HtmlMetaAttributeData), pointer :: this
    allocate(this)
    this%jclass = 'HtmlMetaAttributeData'
    this%f_name = ''
    
    
        this%f_name = j_value
        this%f_id = j_id
  end function

  recursive function HtmlMetaAttributeData_jm_equals_1(this, j_htmlMetaAttributeData) result(jresult)
    class(HtmlMetaAttributeData), target :: this
    class(HtmlMetaAttributeData), target, optional :: j_htmlMetaAttributeData
    logical :: jresult
        if ((j_htmlMetaAttributeData%f_id == this%f_id)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function HtmlMetaAttributeData_jm_toString_0(this) result(jresult)
    class(HtmlMetaAttributeData), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module HtmlMetaAttributeData_m

