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
! package org.allbinary.business.category.properties
module CategoryProperties_m
  use JR_m
  use HashMap_m
  use CategoryData_m
  use CategoryInterface_m
  use CategoryUtil_m
  use CategoryHierarchyInterface_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlData_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use CategoryPropertiesInterface_m
  implicit none

  type, extends(CategoryPropertiesInterface) :: CategoryProperties
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_category
  contains
    procedure :: jm_isRealRoot_0 => CategoryProperties_jm_isRealRoot_0
    procedure :: jm_isRoot_0 => CategoryProperties_jm_isRoot_0
    procedure :: jm_getKey_0 => CategoryProperties_jm_getKey_0
    procedure :: jm_getValue_0 => CategoryProperties_jm_getValue_0
    procedure :: jm_getPath_1 => CategoryProperties_jm_getPath_1
    procedure :: jm_getFileName_0 => CategoryProperties_jm_getFileName_0
    procedure :: jm_getWebAppPath_0 => CategoryProperties_jm_getWebAppPath_0
    procedure :: jm_setValue_1 => CategoryProperties_jm_setValue_1
    procedure :: jm_isValid_0 => CategoryProperties_jm_isValid_0
    procedure :: jm_toHashMap_0 => CategoryProperties_jm_toHashMap_0
    procedure :: jm_toVector_0 => CategoryProperties_jm_toVector_0
    procedure :: jm_toValidationInfoDoc_0 => CategoryProperties_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => CategoryProperties_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => CategoryProperties_jm_validationInfo_0
  end type

  integer(4), save :: CategoryProperties_jcell_MAXDEPTH
  logical, save :: CategoryProperties_jset_MAXDEPTH = .false.

contains

  function CategoryProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryProperties)
      jresult => object
    end select
  end function

  function CategoryProperties_jstatic_MAXDEPTH() result(jresult)
    integer(4) :: jresult
    if (.not. CategoryProperties_jset_MAXDEPTH) then
      CategoryProperties_jset_MAXDEPTH = .true.
      CategoryProperties_jcell_MAXDEPTH = 100
    end if
    jresult = CategoryProperties_jcell_MAXDEPTH
  end function

  subroutine CategoryProperties_jsetstatic_MAXDEPTH(jvalue)
    integer(4), value :: jvalue
    CategoryProperties_jset_MAXDEPTH = .true.
    CategoryProperties_jcell_MAXDEPTH = jvalue
  end subroutine

  recursive function CategoryProperties_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(CategoryProperties), pointer :: this
    allocate(this)
    this%jclass = 'CategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_category = j_name
  end function

  recursive function CategoryProperties_jnew_1b(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CategoryProperties), pointer :: this
    allocate(this)
    this%jclass = 'CategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_category = CategoryUtil_jm_getNameFromNode_1(j_node)
  end function

  recursive function CategoryProperties_jnew_1c(j_categoryPropertiesHashMap) result(this)
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(CategoryProperties), pointer :: this
    class(CategoryData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'CategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp1 => CategoryData_jm_getInstance_0()
        this%f_category = JR_toString(j_categoryPropertiesHashMap%jm_get_1(jtemp1%f_NAME))
  end function

  recursive function CategoryProperties_jm_isRealRoot_0(this) result(jresult)
    class(CategoryProperties), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function CategoryProperties_jm_isRoot_0(this) result(jresult)
    class(CategoryProperties), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive function CategoryProperties_jm_getKey_0(this) result(jresult)
    class(CategoryProperties), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getValue_0()
        return
  end function

  recursive function CategoryProperties_jm_getValue_0(this) result(jresult)
    class(CategoryProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_category
        return
  end function

  recursive function CategoryProperties_jm_getPath_1(this, j_categoryHierarchyInterface) result(jresult)
    class(CategoryProperties), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    class(AbPath), pointer :: jresult
    class(AbPathData), pointer :: j_abPathData
    class(StringMaker), pointer :: j_pathStringBuffer
    class(BasicArrayList), pointer :: j_list
    class(CategoryInterface), pointer :: j_nextParentCategoryInterface
    integer(4) :: j_depthIndex
    integer(4) :: j_size
    integer(4) :: j_index
    class(CategoryPropertiesInterface), pointer :: jtemp2
    class(CategoryPropertiesInterface), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(CategoryPropertiesInterface), pointer :: jtemp6
    class(AbPath), pointer :: jtemp7
    class(CategoryHierarchyInterface), pointer :: jtemp8
    class(CategoryHierarchyInterface), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(StringUtil), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_abPathData => AbPathData_jm_getInstance_0()
        j_pathStringBuffer => StringMaker_jnew_0()
        j_list => BasicArrayListD_jnew_0()
        j_nextParentCategoryInterface => j_categoryHierarchyInterface%jm_getParent_0()
        if ((this /= j_nextParentCategoryInterface%jm_getProperties_0())) then
            j_depthIndex = 0
            do while (associated(j_nextParentCategoryInterface))
                jtemp2 => j_nextParentCategoryInterface%jm_getProperties_0()
                if (jtemp2%jm_isRealRoot_0()) then
                    exit
                end if
                jtemp3 => j_nextParentCategoryInterface%jm_getProperties_0()
                if (jtemp3%jm_isRoot_0()) then
                    jtemp7 => j_nextParentCategoryInterface%jm_getPath_0()
                    call j_list%jm_addAt_2(0, JR_boxString(jtemp7%jm_toString_0()))
                else
                    jdiscardRef => j_pathStringBuffer%jm_delete_2(0, j_pathStringBuffer%jm_length_0())
                    jtemp6 => j_nextParentCategoryInterface%jm_getProperties_0()
                    jtemp5 => j_pathStringBuffer%jm_append_1(j_abPathData%f_SEPARATOR)
                    jtemp4 => jtemp5%jm_append_1(jtemp6%jm_getValue_0())
                    call j_list%jm_addAt_2(0, JR_boxString(jtemp4%jm_toString_0()))
                end if
                jtemp8 => j_nextParentCategoryInterface%jm_getHierarchy_0()
                if (JR_same(j_nextParentCategoryInterface, jtemp8%jm_getParent_0())) then
                    exit
                end if
                jtemp9 => j_nextParentCategoryInterface%jm_getHierarchy_0()
                j_nextParentCategoryInterface => jtemp9%jm_getParent_0()
                j_depthIndex = j_depthIndex + 1
                if ((j_depthIndex > CategoryProperties_jstatic_MAXDEPTH())) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            end do
        end if
        jdiscardRef => j_pathStringBuffer%jm_delete_2(0, j_pathStringBuffer%jm_length_0())
        jtemp10 => j_pathStringBuffer%jm_append_1(j_abPathData%f_SEPARATOR)
        jdiscardRef => jtemp10%jm_append_1(this%jm_getValue_0())
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            jdiscardRef => j_pathStringBuffer%jm_append_1(JR_toString(j_list%jm_get_1(j_index)))
            j_index = j_index + 1
        end do
        jdiscardRef => j_pathStringBuffer%jm_append_1(j_abPathData%f_SEPARATOR)
        associate (jstatic_N72663 => LogConfigTypes_jstatic_LOGGING())
        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72663%jm_contains_1(jtemp11%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(('path = ' // j_pathStringBuffer%jm_toString_0()), this, 'getPath')
        end if
        end associate
        jtemp12 => StringUtil_jm_getInstance_0()
        jresult => AbPath_jnew_2(j_pathStringBuffer%jm_toString_0(), jtemp12%f_EMPTY_STRING)
        return
  end function

  recursive function CategoryProperties_jm_getFileName_0(this) result(jresult)
    class(CategoryProperties), target :: this
    character(len=:), allocatable :: jresult
    class(AbPathData), pointer :: jtemp13
    class(CategoryData), pointer :: jtemp14
        jtemp13 => AbPathData_jm_getInstance_0()
        jtemp14 => CategoryData_jm_getInstance_0()
        jresult = ((JR_toString(this%jm_getValue_0()) // jtemp13%f_EXTENSION_SEP) // jtemp14%f_UNCRYPTED_EXTENSION)
        return
  end function

  recursive function CategoryProperties_jm_getWebAppPath_0(this) result(jresult)
    class(CategoryProperties), target :: this
    class(AbPath), pointer :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive subroutine CategoryProperties_jm_setValue_1(this, j_value)
    class(CategoryProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_category = j_value
  end subroutine

  recursive function CategoryProperties_jm_isValid_0(this) result(jresult)
    class(CategoryProperties), target :: this
    logical :: jresult
    logical :: j_returnBoolean
    class(StringValidationUtil), pointer :: jtemp15
        j_returnBoolean = .false.
        jtemp15 => StringValidationUtil_jm_getInstance_0()
        if (jtemp15%jm_isValidRequired_3(this%f_category, 1, AbSqlData_jstatic_MAXSTRING())) then
            j_returnBoolean = .true.
        end if
        jresult = j_returnBoolean
        return
  end function

  recursive function CategoryProperties_jm_toHashMap_0(this) result(jresult)
    class(CategoryProperties), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_categoryHashMap
    class(StdUtil), pointer :: jtemp16
    class(CategoryData), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => StdUtil_jm_getInstance_0()
        j_categoryHashMap => jtemp16%jm_createHashMap_0()
        jtemp17 => CategoryData_jm_getInstance_0()
        jdiscardRef => j_categoryHashMap%jm_put_2(jtemp17%f_NAME, this%f_category)
        jresult => j_categoryHashMap
        return
  end function

  recursive function CategoryProperties_jm_toVector_0(this) result(jresult)
    class(CategoryProperties), target :: this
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

  recursive function CategoryProperties_jm_toValidationInfoDoc_0(this) result(jresult)
    class(CategoryProperties), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CategoryProperties_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(CategoryProperties), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CategoryProperties_jm_validationInfo_0(this) result(jresult)
    class(CategoryProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module CategoryProperties_m

