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
module HtmlTag_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  implicit none

  type, extends(JObject) :: HtmlTag
    class(HashMap), pointer :: f_otherAttributes => null()
  contains
    procedure :: jm_addAttribute_2 => HtmlTag_jm_addAttribute_2
  end type


contains

  function HtmlTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlTag)
      jresult => object
    end select
  end function

  recursive function HtmlTag_jnew_0() result(this)
    class(HtmlTag), pointer :: this
    class(StdUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'HtmlTag'
    
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_otherAttributes => jtemp1%jm_createHashMap_0()
  end function

  recursive subroutine HtmlTag_jm_addAttribute_2(this, j_key, j_value)
    class(HtmlTag), target :: this
    character(len=*), intent(in) :: j_key
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_otherAttributes%jm_put_2(j_key, j_value)
  end subroutine
end module HtmlTag_m

