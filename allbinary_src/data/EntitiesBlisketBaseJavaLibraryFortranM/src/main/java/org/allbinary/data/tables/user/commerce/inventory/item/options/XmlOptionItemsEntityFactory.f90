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
! package org.allbinary.data.tables.user.commerce.inventory.item.options
module XmlOptionItemsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use XmlOptionItemsEntity_m
  implicit none

  type, extends(JObject) :: XmlOptionItemsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getXmlOptionItemsEntityInstance_0 => XmlOptionItemsEntityFactory_jm_getXmlOptionItemsEntity_546b7ca3
  end type

  class(XmlOptionItemsEntityFactory), pointer, save :: XmlOptionItemsEntityFactory_jcell_instance => null()
  logical, save :: XmlOptionItemsEntityFactory_jset_instance = .false.

contains

  function XmlOptionItemsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsEntityFactory)
      jresult => object
    end select
  end function

  function XmlOptionItemsEntityFactory_jstatic_instance() result(jresult)
    class(XmlOptionItemsEntityFactory), pointer :: jresult
    if (.not. XmlOptionItemsEntityFactory_jset_instance) then
      XmlOptionItemsEntityFactory_jset_instance = .true.
      XmlOptionItemsEntityFactory_jcell_instance => XmlOptionItemsEntityFactory_jnew_0()
    end if
    jresult => XmlOptionItemsEntityFactory_jcell_instance
  end function

  subroutine XmlOptionItemsEntityFactory_jsetstatic_instance(jvalue)
    class(XmlOptionItemsEntityFactory), target, optional :: jvalue
    XmlOptionItemsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      XmlOptionItemsEntityFactory_jcell_instance => jvalue
    else
      XmlOptionItemsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function XmlOptionItemsEntityFactory_jnew_0() result(this)
    class(XmlOptionItemsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'XmlOptionItemsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function XmlOptionItemsEntityFactory_jm_getInstance_0() result(jresult)
    class(XmlOptionItemsEntityFactory), pointer :: jresult
        jresult => XmlOptionItemsEntityFactory_jstatic_instance()
        return
  end function

  recursive function XmlOptionItemsEntityFactory_jm_getXmlOptionItemsEntity_546b7ca3(this) result(jresult)
    class(XmlOptionItemsEntityFactory), target :: this
    class(XmlOptionItemsEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => XmlOptionItemsEntity_jnew_0()
            return
  end function
end module XmlOptionItemsEntityFactory_m

