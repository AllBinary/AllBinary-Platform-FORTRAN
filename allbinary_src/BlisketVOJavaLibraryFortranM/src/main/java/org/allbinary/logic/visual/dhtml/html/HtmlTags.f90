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
! package org.allbinary.logic.visual.dhtml.html
module HtmlTags_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use HtmlTag_m
  implicit none

  type, extends(JObject) :: HtmlTags
    class(BasicArrayList), pointer :: f_htmlTagVector => null()
  contains
    procedure :: jm_get_1 => HtmlTags_jm_get_1
    procedure :: jm_add_1 => HtmlTags_jm_add_1
    procedure :: jm_size_0 => HtmlTags_jm_size_0
  end type


contains

  function HtmlTags_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlTags), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlTags)
      jresult => object
    end select
  end function

  recursive function HtmlTags_jnew_0() result(this)
    class(HtmlTags), pointer :: this
    allocate(this)
    this%jclass = 'HtmlTags'
    
        this%f_htmlTagVector => BasicArrayListD_jnew_0()
  end function

  recursive function HtmlTags_jm_get_1(this, j_index) result(jresult)
    class(HtmlTags), target :: this
    integer(4), value :: j_index
    class(HtmlTag), pointer :: jresult
        jresult => HtmlTag_jcast(this%f_htmlTagVector%jm_get_1(j_index))
        return
  end function

  recursive subroutine HtmlTags_jm_add_1(this, j_htmlTag)
    class(HtmlTags), target :: this
    class(HtmlTag), target, optional :: j_htmlTag
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_htmlTagVector%jm_add_1(j_htmlTag)
  end subroutine

  recursive function HtmlTags_jm_size_0(this) result(jresult)
    class(HtmlTags), target :: this
    integer(4) :: jresult
        jresult = this%f_htmlTagVector%jm_size_0()
        return
  end function
end module HtmlTags_m

