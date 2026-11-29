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
module TransformInfoHttpStore_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use StoreFrontInterface_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoHttp_m
  use TransformInfoHttpStoreInterface_m
  implicit none

  type, extends(TransformInfoHttp) :: TransformInfoHttpStore
  contains
    procedure :: jm_getPath_0 => TransformInfoHttpStore_jm_getPath_0
    procedure :: jm_getTemplateFilePath_0 => TransformInfoHttpStore_jm_getTemplateFilePath_0
    procedure :: jm_getObjectConfigFilePath_0 => TransformInfoHttpStore_jm_getObjectConfigFilePath_0
    procedure :: jm_getDataFilePath_0 => TransformInfoHttpStore_jm_getDataFilePath_0
    procedure :: jm_setStoreName_1 => TransformInfoHttpStore_jm_setStoreName_1
    procedure :: jm_getStoreName_0 => TransformInfoHttpStore_jm_getStoreName_0
  end type

  ! TransformInfoHttpStore used as a TransformInfoHttpStoreInterface
  type, extends(TransformInfoHttpStoreInterface) :: TransformInfoHttpStore_jas_TransformInfoHttpStoreInterface
    class(TransformInfoHttpStore), pointer :: jtarget => null()
  contains
    procedure :: jm_setStoreName_1 => TransformInfoHttpStore_jas_TransformInfoHttpStoreInter_87729fd0
    procedure :: jm_getStoreName_0 => TransformInfoHttpStore_jas_TransformInfoHttpStoreInter_f10d2c5b
  end type


contains

  function TransformInfoHttpStore_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpStore), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpStore)
      jresult => object
    class is (TransformInfoHttpStore_jas_TransformInfoHttpStoreInterface)
      jresult => object%jtarget
    end select
  end function

  function TransformInfoHttpStore_jas_TransformInfoHttpStoreInterface_jnew(object) result(jresult)
    class(TransformInfoHttpStore), target :: object
    class(TransformInfoHttpStore_jas_TransformInfoHttpStoreInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransformInfoHttpStore'
    jresult%jtarget => object
  end function

  recursive subroutine TransformInfoHttpStore_jas_TransformInfoHttpStoreInter_87729fd0(this, j_value)
    class(TransformInfoHttpStore_jas_TransformInfoHttpStoreInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setStoreName_1(j_value)
  end subroutine

  recursive function TransformInfoHttpStore_jas_TransformInfoHttpStoreInter_f10d2c5b(this) result(jresult)
    class(TransformInfoHttpStore_jas_TransformInfoHttpStoreInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getStoreName_0()
  end function

  recursive function TransformInfoHttpStore_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttpStore), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpStore'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70782 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70782%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function TransformInfoHttpStore_jnew_3(j_databaseHashMap, j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_databaseHashMap
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttpStore), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StoreFrontData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpStore'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N71023 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71023%jm_contains_1(jtemp2%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Database HashMap: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_databaseHashMap%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nProperties HashMap: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_propertiesHashMap%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'Constructor(HashMap, HashMap , PageContext)')
        end if
        end associate
        jtemp3 => StoreFrontData_jm_getInstance_0()
        call this%jm_setStoreName_1(JR_toString(j_databaseHashMap%jm_get_1(jtemp3%f_NAME)))
  end function

  recursive function TransformInfoHttpStore_jnew_3b(j_storeFrontInterface, j_propertiesHashMap, j_pageContext) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttpStore), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpStore'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N71493 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71493%jm_contains_1(jtemp4%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_setStoreName_1(j_storeFrontInterface%jm_getName_0())
  end function

  recursive function TransformInfoHttpStore_jm_getPath_0(this) result(jresult)
    class(TransformInfoHttpStore), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp5
    class(AbPathData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jtemp5 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getStoreName_0())
        jtemp6 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%f_SEPARATOR)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function TransformInfoHttpStore_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfoHttpStore), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getTemplateFile_0())
        return
  end function

  recursive function TransformInfoHttpStore_jm_getObjectConfigFilePath_0(this) result(jresult)
    class(TransformInfoHttpStore), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getObjectConfigFile_0())
        return
  end function

  recursive function TransformInfoHttpStore_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfoHttpStore), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getDataFile_0())
        return
  end function

  recursive subroutine TransformInfoHttpStore_jm_setStoreName_1(this, j_value)
    class(TransformInfoHttpStore), target :: this
    character(len=*), intent(in) :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%TransformInfoHttp%jm_setStoreName_1(j_value)
  end subroutine

  recursive function TransformInfoHttpStore_jm_getStoreName_0(this) result(jresult)
    class(TransformInfoHttpStore), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%TransformInfoHttp%jm_getStoreName_0()
        return
  end function
end module TransformInfoHttpStore_m

