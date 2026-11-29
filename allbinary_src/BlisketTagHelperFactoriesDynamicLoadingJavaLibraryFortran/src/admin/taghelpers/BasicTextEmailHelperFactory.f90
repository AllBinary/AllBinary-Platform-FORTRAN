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
module BasicTextEmailHelperFactory_m
  use JR_m
  use HashMap_m
  use LicensingException_m
  use TagHelperFactoryInterface_m
  use HelperFactory_m
  implicit none

  type, extends(TagHelperFactoryInterface) :: BasicTextEmailHelperFactory
  contains
    procedure :: jm_getInstance_2 => BasicTextEmailHelperFactory_jm_getInstance_2
  end type

  character(len=:), allocatable, save :: BasicTextEmailHelperFactory_jcell_CLASSNAME
  logical, save :: BasicTextEmailHelperFactory_jset_CLASSNAME = .false.
  character(len=:), allocatable, save :: BasicTextEmailHelperFactory_jcell_FACTORYNAME
  logical, save :: BasicTextEmailHelperFactory_jset_FACTORYNAME = .false.

contains

  function BasicTextEmailHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTextEmailHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTextEmailHelperFactory)
      jresult => object
    end select
  end function

  function BasicTextEmailHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicTextEmailHelperFactory_jset_CLASSNAME) then
      BasicTextEmailHelperFactory_jset_CLASSNAME = .true.
      BasicTextEmailHelperFactory_jcell_CLASSNAME = 'admin.taghelpers.BasicTextEmailHelper'
    end if
    jresult = BasicTextEmailHelperFactory_jcell_CLASSNAME
  end function

  subroutine BasicTextEmailHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicTextEmailHelperFactory_jset_CLASSNAME = .true.
    BasicTextEmailHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  function BasicTextEmailHelperFactory_jstatic_FACTORYNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicTextEmailHelperFactory_jset_FACTORYNAME) then
      BasicTextEmailHelperFactory_jset_FACTORYNAME = .true.
      BasicTextEmailHelperFactory_jcell_FACTORYNAME = 'BasicTextEmailHelperFactory'
    end if
    jresult = BasicTextEmailHelperFactory_jcell_FACTORYNAME
  end function

  subroutine BasicTextEmailHelperFactory_jsetstatic_FACTORYNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicTextEmailHelperFactory_jset_FACTORYNAME = .true.
    BasicTextEmailHelperFactory_jcell_FACTORYNAME = jvalue
  end subroutine

  recursive function BasicTextEmailHelperFactory_jnew_0() result(this)
    class(BasicTextEmailHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicTextEmailHelperFactory'
        continue
  end function

  recursive function BasicTextEmailHelperFactory_jm_getInstance_2(this, j_hashMap, j_pageContext) result(jresult)
    class(BasicTextEmailHelperFactory), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
        jresult => HelperFactory_jm_getInstance_4(BasicTextEmailHelperFactory_jstatic_FACTORYNAME(), BasicTextEmailHelperFactory_jstatic_CLASSNAME(), j_hashMap, j_pageContext)
        return
  end function
end module BasicTextEmailHelperFactory_m

