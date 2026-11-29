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
! package org.allbinary.business.user.commerce.inventory.item.option
module XmlOptionItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: XmlOptionItemData
  end type

  character(len=:), allocatable, save :: XmlOptionItemData_jcell_XML_FILE_STATUS
  logical, save :: XmlOptionItemData_jset_XML_FILE_STATUS = .false.
  character(len=:), allocatable, save :: XmlOptionItemData_jcell_OPTION_XML_FILE
  logical, save :: XmlOptionItemData_jset_OPTION_XML_FILE = .false.

contains

  function XmlOptionItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemData)
      jresult => object
    end select
  end function

  function XmlOptionItemData_jstatic_XML_FILE_STATUS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. XmlOptionItemData_jset_XML_FILE_STATUS) then
      XmlOptionItemData_jset_XML_FILE_STATUS = .true.
      XmlOptionItemData_jcell_XML_FILE_STATUS = 'XMLOPTIONITEM_XML_FILE_STATUS'
    end if
    jresult = XmlOptionItemData_jcell_XML_FILE_STATUS
  end function

  subroutine XmlOptionItemData_jsetstatic_XML_FILE_STATUS(jvalue)
    character(len=*), intent(in) :: jvalue
    XmlOptionItemData_jset_XML_FILE_STATUS = .true.
    XmlOptionItemData_jcell_XML_FILE_STATUS = jvalue
  end subroutine

  function XmlOptionItemData_jstatic_OPTION_XML_FILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. XmlOptionItemData_jset_OPTION_XML_FILE) then
      XmlOptionItemData_jset_OPTION_XML_FILE = .true.
      XmlOptionItemData_jcell_OPTION_XML_FILE = 'XMLOPTIONITEM_OPTION_XML_FILE'
    end if
    jresult = XmlOptionItemData_jcell_OPTION_XML_FILE
  end function

  subroutine XmlOptionItemData_jsetstatic_OPTION_XML_FILE(jvalue)
    character(len=*), intent(in) :: jvalue
    XmlOptionItemData_jset_OPTION_XML_FILE = .true.
    XmlOptionItemData_jcell_OPTION_XML_FILE = jvalue
  end subroutine

  function XmlOptionItemData_jnew_0() result(this)
    class(XmlOptionItemData), pointer :: this
    allocate(this)
    this%jclass = 'XmlOptionItemData'
  end function
end module XmlOptionItemData_m

