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
module StoreThemeCategoryPathView_m
  use JR_m
  use CategoryView_m
  use DomNodeInterface_m
  use ThemeInterface_m
  use ThemePropertiesView_m
  use ThemeValidation_m
  use Document_m
  use Node_m
  use StoreThemeCategoryInterface_m
  use BasicArrayList_m
  implicit none

  type, extends(CategoryView) :: StoreThemeCategoryPathView
  contains
    procedure :: jm_toXmlNode_1 => StoreThemeCategoryPathView_jm_toXmlNode_1
  end type

  ! StoreThemeCategoryPathView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: StoreThemeCategoryPathView_jas_DomNodeInterface
    class(StoreThemeCategoryPathView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => StoreThemeCategoryPathView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function StoreThemeCategoryPathView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoryPathView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoryPathView)
      jresult => object
    class is (StoreThemeCategoryPathView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreThemeCategoryPathView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(StoreThemeCategoryPathView), target :: object
    class(StoreThemeCategoryPathView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreThemeCategoryPathView'
    jresult%jtarget => object
  end function

  recursive function StoreThemeCategoryPathView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoryPathView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function StoreThemeCategoryPathView_jnew_1(j_categoryInterface) result(this)
    class(StoreThemeCategoryInterface), target, optional :: j_categoryInterface
    class(StoreThemeCategoryPathView), pointer :: this
    allocate(this)
    this%jclass = 'StoreThemeCategoryPathView'
        continue ! super()
  end function

  recursive function StoreThemeCategoryPathView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(StoreThemeCategoryPathView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(StoreThemeCategoryInterface), pointer :: j_storeThemeCategoryInterface
    type(JRef), allocatable :: j_themeArray(:)
    integer(4) :: j_size
    class(ThemeValidation), pointer :: j_themeValidation
    class(DomNodeInterface), pointer :: j_domNodeInterface
    integer(4) :: j_i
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
        j_themeArray = jtemp1%jm_toArray_0()
        j_size = size(j_themeArray, 1)
        j_i = 0
        do while ((j_i < j_size))
            j_themeValidation => ThemeValidation_jcast(j_themeArray((j_i) + 1)%v)
            j_domNodeInterface => DomNodeInterface_jcast(ThemePropertiesView_jnew_1(ThemeInterface_jcast(j_themeValidation)))
            call j_node%jm_appendChild_1(j_domNodeInterface%jm_toXmlNode_1(j_document))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module StoreThemeCategoryPathView_m

