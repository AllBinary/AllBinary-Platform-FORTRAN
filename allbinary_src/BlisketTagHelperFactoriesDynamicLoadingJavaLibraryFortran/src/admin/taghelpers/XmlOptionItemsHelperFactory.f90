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
! package admin.taghelpers
module XmlOptionItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: XmlOptionItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => XmlOptionItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: XmlOptionItemsHelperFactory_jcell_CLASSNAME
  logical, save :: XmlOptionItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: XmlOptionItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: XmlOptionItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function XmlOptionItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsHelperFactory)
      jresult => object
    end select
  end function

  function XmlOptionItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. XmlOptionItemsHelperFactory_jset_CLASSNAME) then
      XmlOptionItemsHelperFactory_jset_CLASSNAME = .true.
      XmlOptionItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.XmlOptionItemsHelper'
    end if
    jresult = XmlOptionItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine XmlOptionItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    XmlOptionItemsHelperFactory_jset_CLASSNAME = .true.
    XmlOptionItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function XmlOptionItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. XmlOptionItemsHelperFactory_jset_FACTORYNAME) then
      XmlOptionItemsHelperFactory_jset_FACTORYNAME = .true.
      XmlOptionItemsHelperFactory_jcell_FACTORYNAME = 'XmlOptionHelperFactory'
    end if
    jresult = XmlOptionItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine XmlOptionItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    XmlOptionItemsHelperFactory_jset_FACTORYNAME = .true.
    XmlOptionItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function XmlOptionItemsHelperFactory_jnew_0() result(this)
    class(XmlOptionItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'XmlOptionItemsHelperFactory'
        continue
  end function

  recursive function XmlOptionItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(XmlOptionItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(XmlOptionItemsHelperFactory_jstatic_FACTORYNAME(), XmlOptionItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module XmlOptionItemsHelperFactory_m

