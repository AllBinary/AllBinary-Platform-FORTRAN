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
module StoreThemeCategoriesView_m
  use JR_m
  use CategoryInterface_m
  use DomNodeInterface_m
  use Document_m
  use Node_m
  use StoreThemeCategoryInterface_m
  use StoreThemeCategoryView_m
  implicit none

  type, extends(DomNodeInterface) :: StoreThemeCategoriesView
    class(StoreThemeCategoryInterface), pointer :: f_categoryInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreThemeCategoriesView_jm_toXmlNode_1
  end type


contains

  function StoreThemeCategoriesView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoriesView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoriesView)
      jresult => object
    end select
  end function

  recursive function StoreThemeCategoriesView_jnew_1(j_categoryInterface) result(this)
    class(StoreThemeCategoryInterface), target, optional :: j_categoryInterface
    class(StoreThemeCategoriesView), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategoriesView'
    
        this%f_categoryInterface => j_categoryInterface
  end function

  recursive function StoreThemeCategoriesView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoriesView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    type(JRef), allocatable :: j_childArray(:)
    integer(4) :: j_size
    class(CategoryInterface), pointer :: j_childCategoryInterface
    class(Node), pointer :: j_childCategoryNode
    integer(4) :: j_i
    class(StoreThemeCategoryView), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(StoreThemeCategoriesView), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StoreThemeCategoryView_jnew_1(this%f_categoryInterface)
        j_node => jtemp1%jm_toXmlNode_1(j_document)
        jtemp2 => this%f_categoryInterface%jm_getChildNodes_0()
        j_childArray = jtemp2%jm_toArray_0()
        j_size = size(j_childArray, 1)
        j_i = 0
        do while ((j_i < j_size))
            j_childCategoryInterface => CategoryInterface_jcast(j_childArray((j_i) + 1)%v)
            jtemp3 => StoreThemeCategoriesView_jnew_1(StoreThemeCategoryInterface_jcast(j_childCategoryInterface))
            j_childCategoryNode => jtemp3%jm_toXmlNode_1(j_document)
            call j_node%jm_appendChild_1(j_childCategoryNode)
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module StoreThemeCategoriesView_m

