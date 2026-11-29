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
module StoreThemeCategoryView_m
  use JR_m
  use Arrays_m
  use CategoryView_m
  use DomNodeInterface_m
  use ThemeValidation_m
  use Document_m
  use Node_m
  use StoreThemeCategoryInterface_m
  use ThemeComparator_m
  use BasicArrayList_m
  implicit none

  type, extends(CategoryView) :: StoreThemeCategoryView
  contains
    procedure :: jm_toXmlNode_1 => StoreThemeCategoryView_jm_toXmlNode_1
  end type

  ! StoreThemeCategoryView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: StoreThemeCategoryView_jas_DomNodeInterface
    class(StoreThemeCategoryView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreThemeCategoryView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function StoreThemeCategoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoryView)
      jresult => object
    class is (StoreThemeCategoryView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreThemeCategoryView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(StoreThemeCategoryView), target :: object
    class(StoreThemeCategoryView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreThemeCategoryView'
    jresult%jtarget => object
  end function

  recursive function StoreThemeCategoryView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoryView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function StoreThemeCategoryView_jnew_1(j_categoryInterface) result(this)
    class(StoreThemeCategoryInterface), target, optional :: j_categoryInterface
    class(StoreThemeCategoryView), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategoryView'
        continue ! super()
  end function

  recursive function StoreThemeCategoryView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(StoreThemeCategoryInterface), pointer :: j_storeThemeCategoryInterface
    type(JRef), allocatable :: j_themeValidationArray(:)
    integer(4) :: j_size
    class(ThemeValidation), pointer :: j_themeValidation
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%CategoryView%jm_toXmlNode_1(j_document)
        j_storeThemeCategoryInterface => StoreThemeCategoryInterface_jcast(this%jm_getCategoryInterface_0())
        jtemp1 => j_storeThemeCategoryInterface%jm_getThemes_0()
        j_themeValidationArray = jtemp1%jm_toArray_0()
        call Arrays_jm_sort_2(j_themeValidationArray, ThemeComparator_jnew_0())
        j_size = size(j_themeValidationArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_themeValidation => ThemeValidation_jcast(ThemeValidation_jcast(j_themeValidationArray((j_index) + 1)%v))
            call j_node%jm_appendChild_1(j_themeValidation%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function
end module StoreThemeCategoryView_m

