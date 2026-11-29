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
module CategoryPropertiesView_m
  use JR_m
  use CategoryData_m
  use DomNodeInterface_m
  use Document_m
  use Element_m
  use Node_m
  use CategoryPropertiesInterface_m
  implicit none

  type, extends(DomNodeInterface) :: CategoryPropertiesView
    class(CategoryPropertiesInterface), pointer :: f_categoryPropertiesInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => CategoryPropertiesView_jm_toXmlNode_1
  end type


contains

  function CategoryPropertiesView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryPropertiesView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryPropertiesView)
      jresult => object
    end select
  end function

  recursive function CategoryPropertiesView_jnew_1(j_categoryPropertiesInterface) result(this)
    class(CategoryPropertiesInterface), target, optional :: j_categoryPropertiesInterface
    class(CategoryPropertiesView), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesView'
    
        this%f_categoryPropertiesInterface => j_categoryPropertiesInterface
  end function

  recursive function CategoryPropertiesView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CategoryPropertiesView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_categoryNode
    class(Element), pointer :: j_newCategoryNode
    class(CategoryData), pointer :: jtemp1
    class(CategoryData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => CategoryData_jm_getInstance_0()
        j_categoryNode => j_document%jm_createElement_1(jtemp1%f_NAME)
        j_newCategoryNode => Element_jcast(j_categoryNode)
        jtemp2 => CategoryData_jm_getInstance_0()
        call j_newCategoryNode%jm_setAttribute_2(jtemp2%f_LABEL, this%f_categoryPropertiesInterface%jm_getValue_0())
        jresult => j_categoryNode
        return
  end function
end module CategoryPropertiesView_m

