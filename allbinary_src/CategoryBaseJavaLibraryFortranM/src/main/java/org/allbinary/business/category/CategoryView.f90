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
! package org.allbinary.business.category
module CategoryView_m
  use JR_m
  use BasicArrayList_m
  use CategoryPropertiesInterface_m
  use CategoryPropertiesView_m
  use DomNodeInterface_m
  use LogUtil_m
  use InterfaceUtil_m
  use CommonSeps_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryInterface_m
  use CategoryData_m
  implicit none

  type, extends(DomNodeInterface) :: CategoryView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CategoryInterface), pointer :: f_categoryInterface => null()
  contains
    procedure :: jm_getCategoryInterface_0 => CategoryView_jm_getCategoryInterface_0
    procedure :: jm_toXmlNode_1 => CategoryView_jm_toXmlNode_1
  end type


contains

  function CategoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryView)
      jresult => object
    end select
  end function

  recursive function CategoryView_jnew_1(j_categoryInterface) result(this)
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryView), pointer :: this
    allocate(this)
    this%jclass = 'CategoryView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryInterface => j_categoryInterface
  end function

  recursive function CategoryView_jm_getCategoryInterface_0(this) result(jresult)
    class(CategoryView), target :: this
    class(CategoryInterface), pointer :: jresult
        jresult => this%f_categoryInterface
        return
  end function

  recursive function CategoryView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CategoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(BasicArrayList), pointer :: j_childCategoryVector
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    class(CategoryPropertiesInterface), pointer :: j_categoryPropertiesInterface
    character(len=:), allocatable :: j_isImpl
    class(CategoryInterface), pointer :: j_categoryInterface
    class(Node), pointer :: j_childCategoryNode
    integer(4) :: j_i
    class(CategoryData), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(CommonSeps), pointer :: jtemp3
    class(CategoryPropertiesView), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => CategoryData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp1%f_NAME)
        j_childCategoryVector => this%f_categoryInterface%jm_getChildNodes_0()
        associate (jstatic_N69849 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69849%jm_contains_1(jtemp2%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(('Number Of Children: ' // JR_intString(j_childCategoryVector%jm_size_0())), this, 'toXmlNode')
        end if
        end associate
        j_size = j_childCategoryVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_anyType => j_childCategoryVector%jm_get_1(j_i)
            j_categoryPropertiesInterface => null()
            if (InterfaceUtil_jm_isImplemented_2('CategoryPropertiesInterface', j_anyType)) then
                j_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(j_anyType)
            else if (InterfaceUtil_jm_isImplemented_2('CategoryInterface', j_anyType)) then
                j_categoryInterface => CategoryInterface_jcast(j_anyType)
                j_categoryPropertiesInterface => j_categoryInterface%jm_getProperties_0()
            else
                jtemp3 => CommonSeps_jm_getInstance_0()
                j_isImpl = InterfaceUtil_jm_viewAll_2(JR_className(j_anyType), jtemp3%f_NEW_LINE)
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jtemp4 => CategoryPropertiesView_jnew_1(j_categoryPropertiesInterface)
            j_childCategoryNode => jtemp4%jm_toXmlNode_1(j_document)
            call j_node%jm_appendChild_1(j_childCategoryNode)
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module CategoryView_m

