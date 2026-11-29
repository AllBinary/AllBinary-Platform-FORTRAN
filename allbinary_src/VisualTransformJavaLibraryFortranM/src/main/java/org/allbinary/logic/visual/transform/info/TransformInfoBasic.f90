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
! package org.allbinary.logic.visual.transform.info
module TransformInfoBasic_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use AbContext_m
  use StoreFrontInterface_m
  use AbPath_m
  use TransformInfoObjectConfigInterface_m
  use Document_m
  use WeblisketSessionInterface_m
  use TransformInfoHttpInterface_m
  implicit none

  type, extends(AbContext) :: TransformInfoBasic
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
  contains
    procedure :: jm_getStoreName_0 => TransformInfoBasic_jm_getStoreName_0
    procedure :: jm_log_0 => TransformInfoBasic_jm_log_0
    procedure :: jm_override_1 => TransformInfoBasic_jm_override_1
    procedure :: jm_getName_0 => TransformInfoBasic_jm_getName_0
    procedure :: jm_getObjectFile_0 => TransformInfoBasic_jm_getObjectFile_0
    procedure :: jm_getObject_0 => TransformInfoBasic_jm_getObject_0
    procedure :: jm_getObjectConfigInterface_0 => TransformInfoBasic_jm_getObjectConfigInterface_0
    procedure :: jm_setObjectConfigInterface_1 => TransformInfoBasic_jm_setObjectConfigInterface_1
    procedure :: jm_getTemplateFilePath_0 => TransformInfoBasic_jm_getTemplateFilePath_0
    procedure :: jm_getTemplateFile_0 => TransformInfoBasic_jm_getTemplateFile_0
    procedure :: jm_getTemplate_0 => TransformInfoBasic_jm_getTemplate_0
    procedure :: jm_getDataFilePath_0 => TransformInfoBasic_jm_getDataFilePath_0
    procedure :: jm_getDataFile_0 => TransformInfoBasic_jm_getDataFile_0
    procedure :: jm_getDataDocument_0 => TransformInfoBasic_jm_getDataDocument_0
    procedure :: jm_setName_1 => TransformInfoBasic_jm_setName_1
    procedure :: jm_setStoreName_1 => TransformInfoBasic_jm_setStoreName_1
    procedure :: jm_setObjectFile_1 => TransformInfoBasic_jm_setObjectFile_1
    procedure :: jm_setObject_1 => TransformInfoBasic_jm_setObject_1
    procedure :: jm_setObjectConfigFile_1 => TransformInfoBasic_jm_setObjectConfigFile_1
    procedure :: jm_setTemplateFile_1 => TransformInfoBasic_jm_setTemplateFile_1
    procedure :: jm_setTemplate_1 => TransformInfoBasic_jm_setTemplate_1
    procedure :: jm_setDataFile_1 => TransformInfoBasic_jm_setDataFile_1
    procedure :: jm_setData_1 => TransformInfoBasic_jm_setData_1
    procedure :: jm_setChild_0 => TransformInfoBasic_jm_setChild_0
    procedure :: jm_isChild_0 => TransformInfoBasic_jm_isChild_0
    procedure :: jm_getImportUriPath_0 => TransformInfoBasic_jm_getImportUriPath_0
    procedure :: jm_setImportUriPath_1 => TransformInfoBasic_jm_setImportUriPath_1
    procedure :: jm_getKey_0 => TransformInfoBasic_jm_getKey_0
    procedure :: jm_toVector_0 => TransformInfoBasic_jm_toVector_0
    procedure :: jm_toHashMap_0 => TransformInfoBasic_jm_toHashMap_0
    procedure :: jm_getWeblisketSession_0 => TransformInfoBasic_jm_getWeblisketSession_0
    procedure :: jm_getPageContext_0 => TransformInfoBasic_jm_getPageContext_0
    procedure :: jm_getPropertiesHashMap_0 => TransformInfoBasic_jm_getPropertiesHashMap_0
  end type

  ! TransformInfoBasic used as a TransformInfoHttpInterface
  type, extends(TransformInfoHttpInterface) :: TransformInfoBasic_jas_TransformInfoHttpInterface
    class(TransformInfoBasic), pointer :: jtarget => null()
  contains
    procedure :: jm_getWeblisketSession_0 => TransformInfoBasic_jas_TransformInfoHttpInterface_jm_g_8eb7a143
    procedure :: jm_getPageContext_0 => TransformInfoBasic_jas_TransformInfoHttpInterface_jm_g_09ba915d
    procedure :: jm_getPropertiesHashMap_0 => TransformInfoBasic_jas_TransformInfoHttpInterface_jm_g_2d92c638
  end type


contains

  function TransformInfoBasic_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoBasic), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoBasic)
      jresult => object
    class is (TransformInfoBasic_jas_TransformInfoHttpInterface)
      jresult => object%jtarget
    end select
  end function

  function TransformInfoBasic_jas_TransformInfoHttpInterface_jnew(object) result(jresult)
    class(TransformInfoBasic), target :: object
    class(TransformInfoBasic_jas_TransformInfoHttpInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransformInfoBasic'
    jresult%jtarget => object
  end function

  recursive function TransformInfoBasic_jas_TransformInfoHttpInterface_jm_g_8eb7a143(this) result(jresult)
    class(TransformInfoBasic_jas_TransformInfoHttpInterface), target :: this
    class(WeblisketSessionInterface), pointer :: jresult
    jresult => this%jtarget%jm_getWeblisketSession_0()
  end function

  recursive function TransformInfoBasic_jas_TransformInfoHttpInterface_jm_g_09ba915d(this) result(jresult)
    class(TransformInfoBasic_jas_TransformInfoHttpInterface), target :: this
    class(PageContext), pointer :: jresult
    jresult => this%jtarget%jm_getPageContext_0()
  end function

  recursive function TransformInfoBasic_jas_TransformInfoHttpInterface_jm_g_2d92c638(this) result(jresult)
    class(TransformInfoBasic_jas_TransformInfoHttpInterface), target :: this
    class(HashMap), pointer :: jresult
    jresult => this%jtarget%jm_getPropertiesHashMap_0()
  end function

  recursive function TransformInfoBasic_jnew_3(j_storeFrontInterface, j_propertiesHashMap, j_pageContext) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoBasic), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoBasic'
    
        continue ! super()
        this%f_storeFrontInterface => j_storeFrontInterface
  end function

  recursive function TransformInfoBasic_jm_getStoreName_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeFrontInterface%jm_getName_0()
        return
  end function

  recursive function TransformInfoBasic_jm_log_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_commonStrings%f_NOT_IMPLEMENTED
        return
  end function

  recursive subroutine TransformInfoBasic_jm_override_1(this, j_hashMap)
    class(TransformInfoBasic), target :: this
    class(HashMap), target, optional :: j_hashMap
    continue
  end subroutine

  recursive function TransformInfoBasic_jm_getName_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function TransformInfoBasic_jm_getObjectFile_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function TransformInfoBasic_jm_getObject_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TransformInfoBasic_jm_getObjectConfigInterface_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(TransformInfoObjectConfigInterface), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine TransformInfoBasic_jm_setObjectConfigInterface_1(this, j_transformInfoObjectConfigInterface)
    class(TransformInfoBasic), target :: this
    class(TransformInfoObjectConfigInterface), target, optional :: j_transformInfoObjectConfigInterface
    continue
  end subroutine

  recursive function TransformInfoBasic_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(AbPath), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TransformInfoBasic_jm_getTemplateFile_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function TransformInfoBasic_jm_getTemplate_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function TransformInfoBasic_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(AbPath), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TransformInfoBasic_jm_getDataFile_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function TransformInfoBasic_jm_getDataDocument_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(Document), pointer :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive subroutine TransformInfoBasic_jm_setName_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setStoreName_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setObjectFile_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setObject_1(this, j_anyType)
    class(TransformInfoBasic), target :: this
    class(JObject), target, optional :: j_anyType
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setObjectConfigFile_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setTemplateFile_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setTemplate_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setDataFile_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setData_1(this, j_value)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_value
    continue
  end subroutine

  recursive subroutine TransformInfoBasic_jm_setChild_0(this)
    class(TransformInfoBasic), target :: this
    continue
  end subroutine

  recursive function TransformInfoBasic_jm_isChild_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function TransformInfoBasic_jm_getImportUriPath_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive subroutine TransformInfoBasic_jm_setImportUriPath_1(this, j_importUriPath)
    class(TransformInfoBasic), target :: this
    character(len=*), intent(in) :: j_importUriPath
    continue
  end subroutine

  recursive function TransformInfoBasic_jm_getKey_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(JObject), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TransformInfoBasic_jm_toVector_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TransformInfoBasic_jm_toHashMap_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(HashMap), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function TransformInfoBasic_jm_getWeblisketSession_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(WeblisketSessionInterface), pointer :: jresult
        jresult => this%AbContext%jm_getWeblisketSession_0()
        return
  end function

  recursive function TransformInfoBasic_jm_getPageContext_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(PageContext), pointer :: jresult
        jresult => this%AbContext%jm_getPageContext_0()
        return
  end function

  recursive function TransformInfoBasic_jm_getPropertiesHashMap_0(this) result(jresult)
    class(TransformInfoBasic), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%AbContext%jm_getPropertiesHashMap_0()
        return
  end function
end module TransformInfoBasic_m

