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
module BasicGroupItemsRequestHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasicGroupItemsRequestHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasicGroupItemsRequestHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasicGroupItemsRequestHelperFactory_jcell_CLASSNAME
  logical, save :: BasicGroupItemsRequestHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasicGroupItemsRequestHelperFactory_jcell_FACTORYNAME
  logical, save :: BasicGroupItemsRequestHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasicGroupItemsRequestHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsRequestHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsRequestHelperFactory)
      jresult => object
    end select
  end function

  function BasicGroupItemsRequestHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemsRequestHelperFactory_jset_CLASSNAME) then
      BasicGroupItemsRequestHelperFactory_jset_CLASSNAME = .true.
      BasicGroupItemsRequestHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasicGroupItemsRequestHelper'
    end if
    jresult = BasicGroupItemsRequestHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasicGroupItemsRequestHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemsRequestHelperFactory_jset_CLASSNAME = .true.
    BasicGroupItemsRequestHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasicGroupItemsRequestHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemsRequestHelperFactory_jset_FACTORYNAME) then
      BasicGroupItemsRequestHelperFactory_jset_FACTORYNAME = .true.
      BasicGroupItemsRequestHelperFactory_jcell_FACTORYNAME = 'BasicGroupItemsRequestHelperFactory'
    end if
    jresult = BasicGroupItemsRequestHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasicGroupItemsRequestHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemsRequestHelperFactory_jset_FACTORYNAME = .true.
    BasicGroupItemsRequestHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasicGroupItemsRequestHelperFactory_jnew_0() result(this)
    class(BasicGroupItemsRequestHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicGroupItemsRequestHelperFactory'
        continue
  end function

  recursive function BasicGroupItemsRequestHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasicGroupItemsRequestHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasicGroupItemsRequestHelperFactory_jstatic_FACTORYNAME(), BasicGroupItemsRequestHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasicGroupItemsRequestHelperFactory_m

