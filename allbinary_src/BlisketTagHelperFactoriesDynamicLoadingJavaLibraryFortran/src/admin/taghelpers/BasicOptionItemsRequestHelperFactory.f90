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
module BasicOptionItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasicOptionItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasicOptionItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasicOptionItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: BasicOptionItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasicOptionItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: BasicOptionItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasicOptionItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function BasicOptionItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemsRequestHelperFactory_jset_CLASSNAME) then
      BasicOptionItemsRequestHelperFactory_jset_CLASSNAME = .true.
      BasicOptionItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasicOptionItemsRequestHelper'
    end if
    jresult = BasicOptionItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasicOptionItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemsRequestHelperFactory_jset_CLASSNAME = .true.
    BasicOptionItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasicOptionItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemsRequestHelperFactory_jset_FACTORYNAME) then
      BasicOptionItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      BasicOptionItemsRequestHelperFactory_jcell_FACTORYNAME = 'BasicOptionItemsRequestHelperFactory'
    end if
    jresult = BasicOptionItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasicOptionItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    BasicOptionItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasicOptionItemsRequestHelperFactory_jnew_0() result(this)
    class(BasicOptionItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicOptionItemsRequestHelperFactory'
        continue
  end function

  recursive function BasicOptionItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasicOptionItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasicOptionItemsRequestHelperFactory_jstatic_FACTORYNAME(), BasicOptionItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasicOptionItemsRequestHelperFactory_m

