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
module BasicGroupItemsHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasicGroupItemsHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasicGroupItemsHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasicGroupItemsHelperFactory_jcell_CLASSNAME
  logical, save :: BasicGroupItemsHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasicGroupItemsHelperFactory_jcell_FACTORYNAME
  logical, save :: BasicGroupItemsHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasicGroupItemsHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsHelperFactory)
      jresult => object
    end select
  end function

  function BasicGroupItemsHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemsHelperFactory_jset_CLASSNAME) then
      BasicGroupItemsHelperFactory_jset_CLASSNAME = .true.
      BasicGroupItemsHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasicGroupItemsHelper'
    end if
    jresult = BasicGroupItemsHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasicGroupItemsHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemsHelperFactory_jset_CLASSNAME = .true.
    BasicGroupItemsHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasicGroupItemsHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemsHelperFactory_jset_FACTORYNAME) then
      BasicGroupItemsHelperFactory_jset_FACTORYNAME = .true.
      BasicGroupItemsHelperFactory_jcell_FACTORYNAME = 'BasicGroupItemsHelperFactory'
    end if
    jresult = BasicGroupItemsHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasicGroupItemsHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemsHelperFactory_jset_FACTORYNAME = .true.
    BasicGroupItemsHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasicGroupItemsHelperFactory_jnew_0() result(this)
    class(BasicGroupItemsHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicGroupItemsHelperFactory'
        continue
  end function

  recursive function BasicGroupItemsHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasicGroupItemsHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasicGroupItemsHelperFactory_jstatic_FACTORYNAME(), BasicGroupItemsHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasicGroupItemsHelperFactory_m

