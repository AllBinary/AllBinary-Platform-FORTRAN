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
! package org.allbinary.business.category.store.theme
module StoreThemeCategory_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Category_m
  use CategoryInterface_m
  use CategoryPropertiesFactoryInterface_m
  use DomSearchHelper_m
  use ThemeData_m
  use ThemeValidation_m
  use ThemesData_m
  use TransformInfoInterface_m
  use Node_m
  use NodeList_m
  use Boolean_m
  use StoreThemeCategoryInterface_m
  use Boolean_m
  implicit none

  type, extends(Category) :: StoreThemeCategory
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
    class(BasicArrayList), pointer :: f_themeVector => null()
  contains
    procedure :: jm_getTransformInfoInterface_0 => StoreThemeCategory_jm_getTransformInfoInterface_0
    procedure :: jm_addThemes_1 => StoreThemeCategory_jm_addThemes_1
    procedure :: jm_addTheme_1 => StoreThemeCategory_jm_addTheme_1
    procedure :: jm_getThemes_0 => StoreThemeCategory_jm_getThemes_0
    procedure :: jm_isValid_0 => StoreThemeCategory_jm_isValid_0
    procedure :: jm_toHashMap_0 => StoreThemeCategory_jm_toHashMap_0
    procedure :: jm_toVector_0 => StoreThemeCategory_jm_toVector_0
  end type

  ! StoreThemeCategory used as a StoreThemeCategoryInterface
  type, extends(StoreThemeCategoryInterface) :: StoreThemeCategory_jas_StoreThemeCategoryInterface
    class(StoreThemeCategory), pointer :: jtarget => null()
  contains
    procedure :: jm_addTheme_1 => StoreThemeCategory_jas_StoreThemeCategoryInterface_jm__4fbca98e
    procedure :: jm_getThemes_0 => StoreThemeCategory_jas_StoreThemeCategoryInterface_jm__5dc56abd
  end type


contains

  function StoreThemeCategory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategory)
      jresult => object
    class is (StoreThemeCategory_jas_StoreThemeCategoryInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreThemeCategory_jas_StoreThemeCategoryInterface_jnew(object) result(jresult)
    class(StoreThemeCategory), target :: object
    class(StoreThemeCategory_jas_StoreThemeCategoryInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreThemeCategory'
    jresult%jtarget => object
  end function

  recursive subroutine StoreThemeCategory_jas_StoreThemeCategoryInterface_jm__4fbca98e(this, j_themeValidation)
    class(StoreThemeCategory_jas_StoreThemeCategoryInterface), target :: this
    class(ThemeValidation), target, optional :: j_themeValidation
    call this%jtarget%jm_addTheme_1(j_themeValidation)
  end subroutine

  recursive function StoreThemeCategory_jas_StoreThemeCategoryInterface_jm__5dc56abd(this) result(jresult)
    class(StoreThemeCategory_jas_StoreThemeCategoryInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    jresult => this%jtarget%jm_getThemes_0()
  end function

  recursive function StoreThemeCategory_jnew_3(j_transformInfoInterface, j_categoryPropertiesFactoryInterface, j_level) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    integer(4), value :: j_level
    class(StoreThemeCategory), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategory'
    
    
        continue ! super()
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_themeVector => BasicArrayListD_jnew_0()
  end function

  recursive function StoreThemeCategory_jnew_4(j_transformInfoInterface, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    class(StoreThemeCategory), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategory'
    
    
        continue ! super()
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_themeVector => BasicArrayListD_jnew_0()
  end function

  recursive function StoreThemeCategory_jnew_4b(j_transformInfoInterface, j_node, j_categoryPropertiesFactoryInterface, j_level) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Node), target, optional :: j_node
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    integer(4), value :: j_level
    class(StoreThemeCategory), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreThemeCategory'
    
    
        continue ! super()
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_themeVector => BasicArrayListD_jnew_0()
        call this%jm_addThemes_1(j_node)
  end function

  recursive function StoreThemeCategory_jnew_5(j_transformInfoInterface, j_node, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Node), target, optional :: j_node
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    class(StoreThemeCategory), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreThemeCategory'
    
    
        continue ! super()
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_themeVector => BasicArrayListD_jnew_0()
        call this%jm_addThemes_1(j_node)
  end function

  recursive function StoreThemeCategory_jm_getTransformInfoInterface_0(this) result(jresult)
    class(StoreThemeCategory), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_transformInfoInterface
        return
  end function

  recursive subroutine StoreThemeCategory_jm_addThemes_1(this, j_node)
    class(StoreThemeCategory), target :: this
    class(Node), target, optional :: j_node
    class(Node), pointer :: j_themesNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_themeNode
    integer(4) :: j_index
    class(ThemesData), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(ThemeData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => ThemesData_jm_getInstance_0()
        j_themesNode => DomSearchHelper_jm_getNode_2(jtemp1%f_NAME, j_node%jm_getChildNodes_0())
        j_nodeList => j_themesNode%jm_getChildNodes_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_themeNode => j_nodeList%jm_item_1(j_index)
            jtemp3 => ThemeData_jm_getInstance_0()
            jtemp2 => j_themeNode%jm_getNodeName_0()
            if ((jtemp2%jm_compareTo_1(jtemp3%f_NAME) == 0)) then
                jdiscardBoolean = this%f_themeVector%jm_add_1(ThemeValidation_jnew_2(this, j_themeNode))
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine StoreThemeCategory_jm_addTheme_1(this, j_themeValidation)
    class(StoreThemeCategory), target :: this
    class(ThemeValidation), target, optional :: j_themeValidation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_themeVector%jm_add_1(j_themeValidation)
  end subroutine

  recursive function StoreThemeCategory_jm_getThemes_0(this) result(jresult)
    class(StoreThemeCategory), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_themeVector
        return
  end function

  recursive function StoreThemeCategory_jm_isValid_0(this) result(jresult)
    class(StoreThemeCategory), target :: this
    logical :: jresult
    logical :: jtemp4
        jtemp4 = this%Category%jm_isValid_0()
        if ((.not. jtemp4)) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function StoreThemeCategory_jm_toHashMap_0(this) result(jresult)
    class(StoreThemeCategory), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_categoryHashMap
    class(ThemesData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_categoryHashMap => this%Category%jm_toHashMap_0()
        jtemp5 => ThemesData_jm_getInstance_0()
        jdiscardRef => j_categoryHashMap%jm_put_2(jtemp5%f_NAME, this%f_themeVector)
        jresult => j_categoryHashMap
        return
  end function

  recursive function StoreThemeCategory_jm_toVector_0(this) result(jresult)
    class(StoreThemeCategory), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_categoryVector
        j_categoryVector => this%Category%jm_toVector_0()
        jresult => j_categoryVector
        return
  end function
end module StoreThemeCategory_m

