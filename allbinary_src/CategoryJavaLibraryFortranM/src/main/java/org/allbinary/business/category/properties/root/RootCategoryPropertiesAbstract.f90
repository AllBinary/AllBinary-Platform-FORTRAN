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
! package org.allbinary.business.category.properties.root
module RootCategoryPropertiesAbstract_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CategoryData_m
  use CategoryHierarchyInterface_m
  use StdUtil_m
  use AbPath_m
  use AbPathData_m
  use Document_m
  use Node_m
  use Boolean_m
  use RootCategoryPropertiesInterface_m
  implicit none

  type, extends(RootCategoryPropertiesInterface) :: RootCategoryPropertiesAbstract
    character(len=:), allocatable :: f_category
    character(len=:), allocatable :: f_fileName
  contains
    procedure :: jm_getKey_0 => RootCategoryPropertiesAbstract_jm_getKey_0
    procedure :: jm_getValue_0 => RootCategoryPropertiesAbstract_jm_getValue_0
    procedure :: jm_setValue_1 => RootCategoryPropertiesAbstract_jm_setValue_1
    procedure :: jm_setRootFilePath_1 => RootCategoryPropertiesAbstract_jm_setRootFilePath_1
    procedure :: jm_setRootFilePath_1b => RootCategoryPropertiesAbstract_jm_setRootFilePath_1b
    procedure :: jm_getRootFilePath_0 => RootCategoryPropertiesAbstract_jm_getRootFilePath_0
    procedure :: jm_isRealRoot_0 => RootCategoryPropertiesAbstract_jm_isRealRoot_0
    procedure :: jm_isRoot_0 => RootCategoryPropertiesAbstract_jm_isRoot_0
    procedure :: jm_getWebAppPath_1 => RootCategoryPropertiesAbstract_jm_getWebAppPath_1
    procedure :: jm_getPath_1 => RootCategoryPropertiesAbstract_jm_getPath_1
    procedure :: jm_getFileName_0 => RootCategoryPropertiesAbstract_jm_getFileName_0
    procedure :: jm_isValid_0 => RootCategoryPropertiesAbstract_jm_isValid_0
    procedure :: jm_toHashMap_0 => RootCategoryPropertiesAbstract_jm_toHashMap_0
    procedure :: jm_toVector_0 => RootCategoryPropertiesAbstract_jm_toVector_0
    procedure :: jm_toValidationInfoDoc_0 => RootCategoryPropertiesAbstract_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => RootCategoryPropertiesAbstract_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => RootCategoryPropertiesAbstract_jm_validationInfo_0
  end type


contains

  function RootCategoryPropertiesAbstract_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootCategoryPropertiesAbstract), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootCategoryPropertiesAbstract)
      jresult => object
    end select
  end function

  recursive function RootCategoryPropertiesAbstract_jnew_0() result(this)
    class(RootCategoryPropertiesAbstract), pointer :: this
    class(CategoryData), pointer :: jtemp1
    class(AbPathData), pointer :: jtemp2
    class(CategoryData), pointer :: jtemp3
    allocate(this)
    this%jclass = 'RootCategoryPropertiesAbstract'
    this%f_category = ''
    this%f_fileName = ''
    jtemp1 => CategoryData_jm_getInstance_0()
    this%f_category = jtemp1%f_ROOTCATEGORY
    jtemp2 => AbPathData_jm_getInstance_0()
    jtemp3 => CategoryData_jm_getInstance_0()
    this%f_fileName = ((this%f_category // jtemp2%f_EXTENSION_SEP) // jtemp3%f_UNCRYPTED_EXTENSION)
        continue
  end function

  recursive function RootCategoryPropertiesAbstract_jm_getKey_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getValue_0()
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_getValue_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_category
        return
  end function

  recursive subroutine RootCategoryPropertiesAbstract_jm_setValue_1(this, j_value)
    class(RootCategoryPropertiesAbstract), target :: this
    character(len=*), intent(in) :: j_value
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine

  recursive subroutine RootCategoryPropertiesAbstract_jm_setRootFilePath_1(this, j_value)
    class(RootCategoryPropertiesAbstract), target :: this
    class(AbPath), target, optional :: j_value
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine RootCategoryPropertiesAbstract_jm_setRootFilePath_1b(this, j_value)
    class(RootCategoryPropertiesAbstract), target :: this
    character(len=*), intent(in) :: j_value
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine

  recursive function RootCategoryPropertiesAbstract_jm_getRootFilePath_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(AbPath), pointer :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function RootCategoryPropertiesAbstract_jm_isRealRoot_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function RootCategoryPropertiesAbstract_jm_isRoot_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function RootCategoryPropertiesAbstract_jm_getWebAppPath_1(this, j_categoryHierarchyInterface) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function RootCategoryPropertiesAbstract_jm_getPath_1(this, j_categoryHierarchyInterface) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    class(AbPath), pointer :: jresult
        jresult => AbPath_jm_createAbPath_0()
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_getFileName_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_fileName
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_isValid_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_toHashMap_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_categoryHashMap
    class(StdUtil), pointer :: jtemp4
    class(CategoryData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => StdUtil_jm_getInstance_0()
        j_categoryHashMap => jtemp4%jm_createHashMap_0()
        jtemp5 => CategoryData_jm_getInstance_0()
        jdiscardRef => j_categoryHashMap%jm_put_2(jtemp5%f_NAME, this%f_category)
        jresult => j_categoryHashMap
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_toVector_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_categoryVector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_categoryVector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_categoryVector%jm_add_1(JR_boxString(this%f_category))
        jresult => j_categoryVector
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_toValidationInfoDoc_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function RootCategoryPropertiesAbstract_jm_validationInfo_0(this) result(jresult)
    class(RootCategoryPropertiesAbstract), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module RootCategoryPropertiesAbstract_m

