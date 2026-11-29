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
module XmlOptionItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: XmlOptionItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => XmlOptionItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: XmlOptionItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: XmlOptionItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: XmlOptionItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: XmlOptionItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function XmlOptionItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function XmlOptionItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. XmlOptionItemsRequestHelperFactory_jset_CLASSNAME) then
      XmlOptionItemsRequestHelperFactory_jset_CLASSNAME = .true.
      XmlOptionItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.XmlOptionItemsRequestHelper'
    end if
    jresult = XmlOptionItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine XmlOptionItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    XmlOptionItemsRequestHelperFactory_jset_CLASSNAME = .true.
    XmlOptionItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function XmlOptionItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. XmlOptionItemsRequestHelperFactory_jset_FACTORYNAME) then
      XmlOptionItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      XmlOptionItemsRequestHelperFactory_jcell_FACTORYNAME = 'XmlOptionHelperFactory'
    end if
    jresult = XmlOptionItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine XmlOptionItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    XmlOptionItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    XmlOptionItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function XmlOptionItemsRequestHelperFactory_jnew_0() result(this)
    class(XmlOptionItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'XmlOptionItemsRequestHelperFactory'
        continue
  end function

  recursive function XmlOptionItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(XmlOptionItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(XmlOptionItemsRequestHelperFactory_jstatic_FACTORYNAME(), XmlOptionItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module XmlOptionItemsRequestHelperFactory_m

