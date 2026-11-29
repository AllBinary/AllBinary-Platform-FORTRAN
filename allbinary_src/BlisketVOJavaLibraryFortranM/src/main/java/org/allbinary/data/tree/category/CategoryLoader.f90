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
! package org.allbinary.data.tree.category
module CategoryLoader_m
  use JR_m
  use CategoryData_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use CategoryProperties_m
  use CategoryPropertiesInterface_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use LogUtil_m
  use CryptFileReader_m
  use AbFile_m
  use AbPath_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryModifierTree_m
  use CategoryLoaderInterface_m
  use CategoryHierarchyInterface_m
  implicit none

  type, extends(CategoryModifierTree) :: CategoryLoader
  contains
    procedure :: jm_getDoc_1 => CategoryLoader_jm_getDoc_1
    procedure :: jm_get_1 => CategoryLoader_jm_get_1
    procedure :: jm_get_1b => CategoryLoader_jm_get_1b
    procedure :: jm_getAll_1 => CategoryLoader_jm_getAll_1
    procedure :: jm_getAll_1b => CategoryLoader_jm_getAll_1b
    procedure :: jm_getAll_2 => CategoryLoader_jm_getAll_2
    procedure :: jm_addProperties_2 => CategoryLoader_jm_addProperties_2
  end type

  ! CategoryLoader used as a CategoryLoaderInterface
  type, extends(CategoryLoaderInterface) :: CategoryLoader_jas_CategoryLoaderInterface
    class(CategoryLoader), pointer :: jtarget => null()
  contains
    procedure :: jm_getDoc_1 => CategoryLoader_jas_CategoryLoaderInterface_jm_getDoc_1
    procedure :: jm_get_1 => CategoryLoader_jas_CategoryLoaderInterface_jm_get_1
    procedure :: jm_get_1b => CategoryLoader_jas_CategoryLoaderInterface_jm_get_1b
    procedure :: jm_getAll_1 => CategoryLoader_jas_CategoryLoaderInterface_jm_getAll_1
    procedure :: jm_getAll_1b => CategoryLoader_jas_CategoryLoaderInterface_jm_getAll_1b
  end type


contains

  function CategoryLoader_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryLoader), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryLoader)
      jresult => object
    class is (CategoryLoader_jas_CategoryLoaderInterface)
      jresult => object%jtarget
    end select
  end function

  function CategoryLoader_jas_CategoryLoaderInterface_jnew(object) result(jresult)
    class(CategoryLoader), target :: object
    class(CategoryLoader_jas_CategoryLoaderInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CategoryLoader'
    jresult%jtarget => object
  end function

  recursive function CategoryLoader_jas_CategoryLoaderInterface_jm_getDoc_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoader_jas_CategoryLoaderInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_getDoc_1(j_categoryInterface)
  end function

  recursive function CategoryLoader_jas_CategoryLoaderInterface_jm_get_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoader_jas_CategoryLoaderInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_get_1(j_categoryInterface)
  end function

  recursive function CategoryLoader_jas_CategoryLoaderInterface_jm_get_1b(this, j_categoryInterface) result(jresult)
    class(CategoryLoader_jas_CategoryLoaderInterface), target :: this
    class(Document), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_get_1b(j_categoryInterface)
  end function

  recursive function CategoryLoader_jas_CategoryLoaderInterface_jm_getAll_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoader_jas_CategoryLoaderInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_getAll_1(j_categoryInterface)
  end function

  recursive function CategoryLoader_jas_CategoryLoaderInterface_jm_getAll_1b(this, j_categoryInterface) result(jresult)
    class(CategoryLoader_jas_CategoryLoaderInterface), target :: this
    class(Document), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_getAll_1b(j_categoryInterface)
  end function

  recursive function CategoryLoader_jnew_1(j_categoryFactoryInterface) result(this)
    class(CategoryFactoryInterface), target, optional :: j_categoryFactoryInterface
    class(CategoryLoader), pointer :: this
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
    this%jclass = 'CategoryLoader'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N71711 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71711%jm_contains_1(jtemp1%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)')
        end if
        end associate
  end function

  recursive function CategoryLoader_jm_getDoc_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoader), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(Document), pointer :: jresult
    class(AbFile), pointer :: j_rootAbFile
    class(AbPath), pointer :: j_fileAbPath
    class(CryptFileReader), pointer :: j_cryptFileReader
    class(Document), pointer :: j_document
    class(CategoryPropertiesInterface), pointer :: jtemp2
    class(CategoryHierarchyInterface), pointer :: jtemp3
    class(CategoryData), pointer :: jtemp4
    class(CategoryData), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => j_categoryInterface%jm_getProperties_0()
            if (associated(jtemp2%jm_getPath_1(j_categoryInterface%jm_getHierarchy_0()))) then
                jtemp3 => j_categoryInterface%jm_getHierarchy_0()
                if ((jtemp3%jm_getLevel_0() == 1)) then
                    j_rootAbFile => AbFile_jm_createAbFileFromAbPath_1(j_categoryInterface%jm_getRootFilePath_0())
                    if ((.not. j_rootAbFile%jm_isDirectory_0())) then
                        jdiscardBoolean = j_rootAbFile%jm_mkdirs_0()
                        if ((.not. j_rootAbFile%jm_isDirectory_0())) then
                            error stop JR_toString(JR_newJObject('Exception'))
                        end if
                        call this%jm_save_1(j_categoryInterface)
                    end if
                end if
                j_fileAbPath => j_categoryInterface%jm_getFilePath_0()
                jtemp4 => CategoryData_jm_getInstance_0()
                jtemp5 => CategoryData_jm_getInstance_0()
                j_cryptFileReader => CryptFileReader_jnew_2(jtemp4%f_UNCRYPTED_EXTENSION, jtemp5%f_ENCRYPTED_EXTENSION)
                j_document => DomDocumentHelper_jm_create_1(j_cryptFileReader%jm_get_1(j_fileAbPath))
                jresult => j_document
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end function

  recursive function CategoryLoader_jm_get_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoader), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_categoryNode
    class(CategoryData), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_document => this%jm_getDoc_1(j_categoryInterface)
            jtemp7 => CategoryData_jm_getInstance_0()
            j_categoryNode => DomSearchHelper_jm_getNode_2(jtemp7%f_NAME, j_document%jm_getChildNodes_0())
            jresult => this%jm_addProperties_2(j_categoryInterface, j_categoryNode%jm_getChildNodes_0())
            return
  end function

  recursive function CategoryLoader_jm_get_1b(this, j_document) result(jresult)
    class(CategoryLoader), target :: this
    class(Document), target, optional :: j_document
    class(CategoryInterface), pointer :: jresult
    class(Node), pointer :: j_categoryNode
    class(CategoryInterface), pointer :: j_loadedCategoryInterface
    class(CategoryData), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp9 => CategoryData_jm_getInstance_0()
            j_categoryNode => DomSearchHelper_jm_getNode_2(jtemp9%f_NAME, j_document%jm_getChildNodes_0())
            j_loadedCategoryInterface => this%f_categoryFactoryInterface%jm_getRootInstanceFromNode_1(j_categoryNode)
            jresult => this%jm_addProperties_2(j_loadedCategoryInterface, j_categoryNode%jm_getChildNodes_0())
            return
  end function

  recursive function CategoryLoader_jm_getAll_1(this, j_categoryInterface) result(jresult)
    class(CategoryLoader), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryInterface), pointer :: jresult
    class(Document), pointer :: j_document
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_document => this%jm_getDoc_1(j_categoryInterface)
            jresult => this%jm_getAll_1b(j_document)
            return
  end function

  recursive function CategoryLoader_jm_getAll_1b(this, j_document) result(jresult)
    class(CategoryLoader), target :: this
    class(Document), target, optional :: j_document
    class(CategoryInterface), pointer :: jresult
    class(Node), pointer :: j_categoryNode
    class(CategoryInterface), pointer :: j_loadedCategoryInterface
    class(CategoryData), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp12 => CategoryData_jm_getInstance_0()
            j_categoryNode => DomSearchHelper_jm_getNode_2(jtemp12%f_NAME, j_document%jm_getChildNodes_0())
            j_loadedCategoryInterface => this%f_categoryFactoryInterface%jm_getRootInstanceFromNode_1(j_categoryNode)
            jresult => this%jm_addProperties_2(j_loadedCategoryInterface, j_categoryNode%jm_getChildNodes_0())
            return
  end function

  recursive function CategoryLoader_jm_getAll_2(this, j_parentCategoryInterface, j_categoryNodeList) result(jresult)
    class(CategoryLoader), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(NodeList), target, optional :: j_categoryNodeList
    class(CategoryInterface), pointer :: jresult
    class(Node), pointer :: j_categoryNode
    class(CategoryInterface), pointer :: j_categoryInterface
    integer(4) :: j_index
    class(JObject), pointer :: jtemp14
    class(CategoryData), pointer :: jtemp15
    class(CategoryHierarchyInterface), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    logical :: jsc_N74441
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (present(j_categoryNodeList)) then
                j_index = 0
                do while ((j_index < j_categoryNodeList%jm_getLength_0()))
                    j_categoryNode => j_categoryNodeList%jm_item_1(j_index)
                    jsc_N74441 = associated(j_categoryNode)
                    if (jsc_N74441) then
                        jtemp14 => j_categoryNode%jm_getNodeName_0()
                        jtemp15 => CategoryData_jm_getInstance_0()
                        jsc_N74441 = (jtemp14%jm_compareTo_1(jtemp15%f_NAME) == 0)
                    end if
                    if (jsc_N74441) then
                        jtemp16 => j_parentCategoryInterface%jm_getHierarchy_0()
                        j_categoryInterface => CategoryInterface_jcast(this%f_categoryFactoryInterface%jm_getInstance_3(jtemp16%jm_getRoot_0(), j_parentCategoryInterface, j_categoryNode))
                        jdiscardBoolean = j_parentCategoryInterface%jm_addChild_1(j_categoryInterface)
                    end if
                    j_index = j_index + 1
                end do
            end if
            jresult => j_parentCategoryInterface
            return
  end function

  recursive function CategoryLoader_jm_addProperties_2(this, j_loadedCategoryInterface, j_categoryNodeList) result(jresult)
    class(CategoryLoader), target :: this
    class(CategoryInterface), target, optional :: j_loadedCategoryInterface
    class(NodeList), target, optional :: j_categoryNodeList
    class(CategoryInterface), pointer :: jresult
    class(Node), pointer :: j_categoryNode
    class(CategoryPropertiesInterface), pointer :: j_categoryPropertiesInterface
    integer(4) :: j_index
    class(JObject), pointer :: jtemp18
    class(CategoryData), pointer :: jtemp19
    class(LogConfigTypeFactory), pointer :: jtemp20
    logical :: jsc_N75097
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (present(j_categoryNodeList)) then
                j_index = 0
                do while ((j_index < j_categoryNodeList%jm_getLength_0()))
                    j_categoryNode => j_categoryNodeList%jm_item_1(j_index)
                    jsc_N75097 = associated(j_categoryNode)
                    if (jsc_N75097) then
                        jtemp18 => j_categoryNode%jm_getNodeName_0()
                        jtemp19 => CategoryData_jm_getInstance_0()
                        jsc_N75097 = (jtemp18%jm_compareTo_1(jtemp19%f_NAME) == 0)
                    end if
                    if (jsc_N75097) then
                        j_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(CategoryProperties_jnew_1(j_categoryNode))
                        jdiscardBoolean = j_loadedCategoryInterface%jm_addChildProperty_1(j_categoryPropertiesInterface)
                    end if
                    j_index = j_index + 1
                end do
            end if
            jresult => j_loadedCategoryInterface
            return
  end function
end module CategoryLoader_m

