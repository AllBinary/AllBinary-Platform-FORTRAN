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
! package org.allbinary.logic.visual.transform.template.util
module TransformTemplateCustomizerUtil_m
  use JR_m
  use HashMap_m
  use GLOBALS2_m
  use StdUtil_m
  use LogUtil_m
  use StringUtil_m
  use Replace_m
  use CustomizerTransformInfoData_m
  use BodyData_m
  use TitleData_m
  use CommonSeps_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: TransformTemplateCustomizerUtil
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_CUSTOMIZER_NAME
    character(len=:), allocatable :: f_BODY_VIEWNAMEKEY
    character(len=:), allocatable :: f_TITLE_VIEWNAMEKEY
    character(len=:), allocatable :: f_GLOBALS_NEW
    character(len=:), allocatable :: f_GLOBALS_INSERT
    character(len=:), allocatable :: f_GLOBALS_DELETE
    character(len=:), allocatable :: f_GLOBALS_EDIT
    character(len=:), allocatable :: f_GLOBALS_UPDATE
  contains
    procedure :: jm_getPageNameHack_2 => TransformTemplateCustomizerUtil_jm_getPageNameHack_2
  end type

  class(TransformTemplateCustomizerUtil), pointer, save :: TransformTemplateCustomizerUtil_jcell_instance => null()
  logical, save :: TransformTemplateCustomizerUtil_jset_instance = .false.

contains

  function TransformTemplateCustomizerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformTemplateCustomizerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformTemplateCustomizerUtil)
      jresult => object
    end select
  end function

  function TransformTemplateCustomizerUtil_jstatic_instance() result(jresult)
    class(TransformTemplateCustomizerUtil), pointer :: jresult
    if (.not. TransformTemplateCustomizerUtil_jset_instance) then
      TransformTemplateCustomizerUtil_jset_instance = .true.
      TransformTemplateCustomizerUtil_jcell_instance => TransformTemplateCustomizerUtil_jnew_0()
    end if
    jresult => TransformTemplateCustomizerUtil_jcell_instance
  end function

  subroutine TransformTemplateCustomizerUtil_jsetstatic_instance(jvalue)
    class(TransformTemplateCustomizerUtil), target, optional :: jvalue
    TransformTemplateCustomizerUtil_jset_instance = .true.
    if (present(jvalue)) then
      TransformTemplateCustomizerUtil_jcell_instance => jvalue
    else
      TransformTemplateCustomizerUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformTemplateCustomizerUtil_jnew_0() result(this)
    class(TransformTemplateCustomizerUtil), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    character(len=:), allocatable :: j_SPACE
    class(CommonSeps), pointer :: jtemp1
    class(BodyData), pointer :: jtemp2
    class(TitleData), pointer :: jtemp3
    allocate(this)
    this%jclass = 'TransformTemplateCustomizerUtil'
    this%f_CUSTOMIZER_NAME = ''
    this%f_BODY_VIEWNAMEKEY = ''
    this%f_TITLE_VIEWNAMEKEY = ''
    this%f_GLOBALS_NEW = ''
    this%f_GLOBALS_INSERT = ''
    this%f_GLOBALS_DELETE = ''
    this%f_GLOBALS_EDIT = ''
    this%f_GLOBALS_UPDATE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
    
    
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp1 => CommonSeps_jm_getInstance_0()
        j_SPACE = jtemp1%f_SPACE
        this%f_CUSTOMIZER_NAME = (j_SPACE // CustomizerTransformInfoData_jstatic_NAME())
        jtemp2 => BodyData_jm_getInstance_0()
        this%f_BODY_VIEWNAMEKEY = (j_SPACE // jtemp2%f_VIEWNAMEKEY)
        jtemp3 => TitleData_jm_getInstance_0()
        this%f_TITLE_VIEWNAMEKEY = (j_SPACE // jtemp3%f_VIEWNAMEKEY)
        this%f_GLOBALS_NEW = (GLOBALS2_jstatic_NEW() // j_SPACE)
        this%f_GLOBALS_INSERT = (j_commonStrings%f_INSERT // j_SPACE)
        this%f_GLOBALS_DELETE = (j_commonStrings%f_DELETE_u6 // j_SPACE)
        this%f_GLOBALS_EDIT = (GLOBALS2_jstatic_EDIT() // j_SPACE)
        this%f_GLOBALS_UPDATE = (j_commonStrings%f_UPDATE // j_SPACE)
  end function

  recursive function TransformTemplateCustomizerUtil_jm_getInstance_0() result(jresult)
    class(TransformTemplateCustomizerUtil), pointer :: jresult
        jresult => TransformTemplateCustomizerUtil_jstatic_instance()
        return
  end function

  recursive function TransformTemplateCustomizerUtil_jm_getPageNameHack_2(this, j_viewName, j_storeName) result(jresult)
    class(TransformTemplateCustomizerUtil), target :: this
    character(len=*), intent(in) :: j_viewName
    character(len=*), intent(in) :: j_storeName
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_SPACE
    type(JString), allocatable :: j_ONE_EMPTY_STRING_ARRAY(:)
    class(HashMap), pointer :: j_hashMap
    class(Replace), pointer :: j_replace
    character(len=:), allocatable :: j_rootViewName
    class(CommonSeps), pointer :: jtemp4
    class(StringUtil), pointer :: jtemp5
    class(StdUtil), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => CommonSeps_jm_getInstance_0()
        j_SPACE = jtemp4%f_SPACE
        jtemp5 => StringUtil_jm_getInstance_0()
        j_ONE_EMPTY_STRING_ARRAY = jtemp5%f_ONE_EMPTY_STRING_ARRAY
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString((j_viewName // j_SPACE))], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString((j_storeName // j_SPACE))], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_CUSTOMIZER_NAME)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_BODY_VIEWNAMEKEY)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_TITLE_VIEWNAMEKEY)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_GLOBALS_NEW)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_GLOBALS_INSERT)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_GLOBALS_DELETE)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_GLOBALS_EDIT)], j_ONE_EMPTY_STRING_ARRAY)
        jdiscardRef => j_hashMap%jm_put_2([JString :: JString(this%f_GLOBALS_UPDATE)], j_ONE_EMPTY_STRING_ARRAY)
        j_replace => null()
        j_rootViewName = j_replace%jm_all_1(j_viewName)
        associate (jstatic_N71928 => LogConfigTypes_jstatic_LOGGING())
        jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71928%jm_contains_1(jtemp7%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('RootViewName for ObjectConfig: ' // j_rootViewName), this, 'getPageNameHack')
        end if
        end associate
        jresult = j_rootViewName
        return
  end function
end module TransformTemplateCustomizerUtil_m

