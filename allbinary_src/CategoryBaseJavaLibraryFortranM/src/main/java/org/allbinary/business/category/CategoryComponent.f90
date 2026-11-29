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
module CategoryComponent_m
  use JR_m
  use DomDocumentHelper_m
  use TransformInterface_m
  use TransformDocumentInterface_m
  use TransformInfoInterface_m
  use Document_m
  use CategoryView_m
  use CategoryInterface_m
  implicit none

  type, extends(CategoryView) :: CategoryComponent
    integer(4) :: f_NO_TYPE = 0
  contains
    procedure :: jm_getTypeId_0 => CategoryComponent_jm_getTypeId_0
    procedure :: jm_getTransformDocumentInterface_0 => CategoryComponent_jm_getTransformDocumentInterface_0
    procedure :: jm_getTransformInfoInterface_0 => CategoryComponent_jm_getTransformInfoInterface_0
    procedure :: jm_setTransformDocumentInterface_1 => CategoryComponent_jm_setTransformDocumentInterface_1
    procedure :: jm_toXmlDoc_0 => CategoryComponent_jm_toXmlDoc_0
    procedure :: jm_view_0 => CategoryComponent_jm_view_0
  end type

  ! CategoryComponent used as a TransformInterface
  type, extends(TransformInterface) :: CategoryComponent_jas_TransformInterface
    class(CategoryComponent), pointer :: jtarget => null()
  contains
    procedure :: jm_getTypeId_0 => CategoryComponent_jas_TransformInterface_jm_getTypeId_0
    procedure :: jm_getTransformDocumentInterface_0 => CategoryComponent_jas_TransformInterface_jm_getTransfo_5fef148c
    procedure :: jm_setTransformDocumentInterface_1 => CategoryComponent_jas_TransformInterface_jm_setTransfo_5ad87799
    procedure :: jm_view_0 => CategoryComponent_jas_TransformInterface_jm_view_0
  end type


contains

  function CategoryComponent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryComponent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryComponent)
      jresult => object
    class is (CategoryComponent_jas_TransformInterface)
      jresult => object%jtarget
    end select
  end function

  function CategoryComponent_jas_TransformInterface_jnew(object) result(jresult)
    class(CategoryComponent), target :: object
    class(CategoryComponent_jas_TransformInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CategoryComponent'
    jresult%jtarget => object
  end function

  recursive function CategoryComponent_jas_TransformInterface_jm_getTypeId_0(this) result(jresult)
    class(CategoryComponent_jas_TransformInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getTypeId_0()
  end function

  recursive function CategoryComponent_jas_TransformInterface_jm_getTransfo_5fef148c(this) result(jresult)
    class(CategoryComponent_jas_TransformInterface), target :: this
    class(TransformDocumentInterface), pointer :: jresult
    jresult => this%jtarget%jm_getTransformDocumentInterface_0()
  end function

  recursive subroutine CategoryComponent_jas_TransformInterface_jm_setTransfo_5ad87799(this, j_viewDocumentInterface)
    class(CategoryComponent_jas_TransformInterface), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
    call this%jtarget%jm_setTransformDocumentInterface_1(j_viewDocumentInterface)
  end subroutine

  recursive function CategoryComponent_jas_TransformInterface_jm_view_0(this) result(jresult)
    class(CategoryComponent_jas_TransformInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_view_0()
  end function

  recursive function CategoryComponent_jnew_1(j_categoryInterface) result(this)
    class(CategoryInterface), target, optional :: j_categoryInterface
    class(CategoryComponent), pointer :: this
    allocate(this)
    this%jclass = 'CategoryComponent'
    this%f_NO_TYPE = 0
        continue ! super()
  end function

  recursive function CategoryComponent_jm_getTypeId_0(this) result(jresult)
    class(CategoryComponent), target :: this
    integer(4) :: jresult
        jresult = this%f_NO_TYPE
        return
  end function

  recursive function CategoryComponent_jm_getTransformDocumentInterface_0(this) result(jresult)
    class(CategoryComponent), target :: this
    class(TransformDocumentInterface), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CategoryComponent_jm_getTransformInfoInterface_0(this) result(jresult)
    class(CategoryComponent), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine CategoryComponent_jm_setTransformDocumentInterface_1(this, j_viewDocumentInterface)
    class(CategoryComponent), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
    continue
  end subroutine

  recursive function CategoryComponent_jm_toXmlDoc_0(this) result(jresult)
    class(CategoryComponent), target :: this
    class(Document), pointer :: jresult
    class(Document), pointer :: j_document
    class(CategoryView), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => DomDocumentHelper_jm_create_0()
        jtemp1 => CategoryView_jnew_1(this%jm_getCategoryInterface_0())
        call j_document%jm_appendChild_1(jtemp1%jm_toXmlNode_1(j_document))
        jresult => j_document
        return
  end function

  recursive function CategoryComponent_jm_view_0(this) result(jresult)
    class(CategoryComponent), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module CategoryComponent_m

