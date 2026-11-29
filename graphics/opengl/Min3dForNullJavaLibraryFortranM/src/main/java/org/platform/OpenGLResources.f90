! Generated Code Do Not Modify
! package org.platform
module OpenGLResources_m
  use JR_m
  use InputStream_m
  implicit none

  type, extends(JObject) :: OpenGLResources
  contains
    procedure :: jm_init_0 => OpenGLResources_jm_init_0
    procedure :: jm_isExcluded_1 => OpenGLResources_jm_isExcluded_1
    procedure :: jm_getIdentifier_3 => OpenGLResources_jm_getIdentifier_3
    procedure :: jm_openRawResource_1 => OpenGLResources_jm_openRawResource_1
    procedure :: jm_openRawResourceFromName_1 => OpenGLResources_jm_openRawResourceFromName_1
    procedure :: jm_getResourceAsStream_1 => OpenGLResources_jm_getResourceAsStream_1
    procedure :: jm_getPackageName_0 => OpenGLResources_jm_getPackageName_0
  end type

  class(OpenGLResources), pointer, save :: OpenGLResources_jcell_instance => null()
  logical, save :: OpenGLResources_jset_instance = .false.

contains

  function OpenGLResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLResources)
      jresult => object
    end select
  end function

  function OpenGLResources_jstatic_instance() result(jresult)
    class(OpenGLResources), pointer :: jresult
    if (.not. OpenGLResources_jset_instance) then
      OpenGLResources_jset_instance = .true.
      OpenGLResources_jcell_instance => OpenGLResources_jnew_0()
    end if
    jresult => OpenGLResources_jcell_instance
  end function

  subroutine OpenGLResources_jsetstatic_instance(jvalue)
    class(OpenGLResources), target, optional :: jvalue
    OpenGLResources_jset_instance = .true.
    if (present(jvalue)) then
      OpenGLResources_jcell_instance => jvalue
    else
      OpenGLResources_jcell_instance => null()
    end if
  end subroutine

  function OpenGLResources_jnew_0() result(this)
    class(OpenGLResources), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLResources'
  end function

  recursive function OpenGLResources_jm_getInstance_0() result(jresult)
    class(OpenGLResources), pointer :: jresult
        jresult => OpenGLResources_jstatic_instance()
        return
  end function

  recursive subroutine OpenGLResources_jm_init_0(this)
    class(OpenGLResources), target :: this
    continue
  end subroutine

  recursive function OpenGLResources_jm_isExcluded_1(this, j_name) result(jresult)
    class(OpenGLResources), target :: this
    character(len=*), intent(in) :: j_name
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLResources_jm_getIdentifier_3(this, j_name, j_defType, j_defPackage) result(jresult)
    class(OpenGLResources), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_defType
    character(len=*), intent(in) :: j_defPackage
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLResources_jm_openRawResource_1(this, j_id) result(jresult)
    class(OpenGLResources), target :: this
    integer(4), value :: j_id
    class(InputStream), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLResources_jm_openRawResourceFromName_1(this, j_resourceName) result(jresult)
    class(OpenGLResources), target :: this
    character(len=*), intent(in) :: j_resourceName
    class(InputStream), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLResources_jm_getResourceAsStream_1(this, j_resourceName) result(jresult)
    class(OpenGLResources), target :: this
    character(len=*), intent(in) :: j_resourceName
    class(InputStream), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLResources_jm_getPackageName_0(this) result(jresult)
    class(OpenGLResources), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module OpenGLResources_m

