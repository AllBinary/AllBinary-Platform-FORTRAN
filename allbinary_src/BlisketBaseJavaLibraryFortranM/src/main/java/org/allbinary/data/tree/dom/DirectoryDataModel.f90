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
! package org.allbinary.data.tree.dom
module DirectoryDataModel_m
  use JR_m
  use XmlDocumentHelper_m
  use AbFile_m
  use Directory_m
  use TransformInterface_m
  use TransformDocumentFactory_m
  use TransformDocumentInterface_m
  use TransformInfoInterface_m
  use BasicArrayList_m
  use Document_m
  use Node_m
  use DomNodeInterface_m
  use FileDomDataModel_m
  implicit none

  type, extends(DomNodeInterface) :: DirectoryDataModel
    class(BasicArrayList), pointer :: f_fileBasicArrayList => null()
    class(TransformDocumentInterface), pointer :: f_transformDocumentInterface => null()
    integer(4) :: f_NO_TYPE = 0
  contains
    procedure :: jm_getTypeId_0 => DirectoryDataModel_jm_getTypeId_0
    procedure :: jm_getTransformInfoInterface_0 => DirectoryDataModel_jm_getTransformInfoInterface_0
    procedure :: jm_setTransformDocumentInterface_1 => DirectoryDataModel_jm_setTransformDocumentInterface_1
    procedure :: jm_getTransformDocumentInterface_0 => DirectoryDataModel_jm_getTransformDocumentInterface_0
    procedure :: jm_toXmlNode_1 => DirectoryDataModel_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => DirectoryDataModel_jm_toXmlDoc_0
    procedure :: jm_view_0 => DirectoryDataModel_jm_view_0
  end type

  ! DirectoryDataModel used as a TransformInterface
  type, extends(TransformInterface) :: DirectoryDataModel_jas_TransformInterface
    class(DirectoryDataModel), pointer :: jtarget => null()
  contains
    procedure :: jm_getTypeId_0 => DirectoryDataModel_jas_TransformInterface_jm_getTypeId_0
    procedure :: jm_setTransformDocumentInterface_1 => DirectoryDataModel_jas_TransformInterface_jm_setTransf_bbe95a2c
    procedure :: jm_getTransformDocumentInterface_0 => DirectoryDataModel_jas_TransformInterface_jm_getTransf_c0fff71f
    procedure :: jm_view_0 => DirectoryDataModel_jas_TransformInterface_jm_view_0
  end type


contains

  function DirectoryDataModel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DirectoryDataModel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DirectoryDataModel)
      jresult => object
    class is (DirectoryDataModel_jas_TransformInterface)
      jresult => object%jtarget
    end select
  end function

  function DirectoryDataModel_jas_TransformInterface_jnew(object) result(jresult)
    class(DirectoryDataModel), target :: object
    class(DirectoryDataModel_jas_TransformInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DirectoryDataModel'
    jresult%jtarget => object
  end function

  recursive function DirectoryDataModel_jas_TransformInterface_jm_getTypeId_0(this) result(jresult)
    class(DirectoryDataModel_jas_TransformInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getTypeId_0()
  end function

  recursive subroutine DirectoryDataModel_jas_TransformInterface_jm_setTransf_bbe95a2c(this, j_viewDocumentInterface)
    class(DirectoryDataModel_jas_TransformInterface), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
    call this%jtarget%jm_setTransformDocumentInterface_1(j_viewDocumentInterface)
  end subroutine

  recursive function DirectoryDataModel_jas_TransformInterface_jm_getTransf_c0fff71f(this) result(jresult)
    class(DirectoryDataModel_jas_TransformInterface), target :: this
    class(TransformDocumentInterface), pointer :: jresult
    jresult => this%jtarget%jm_getTransformDocumentInterface_0()
  end function

  recursive function DirectoryDataModel_jas_TransformInterface_jm_view_0(this) result(jresult)
    class(DirectoryDataModel_jas_TransformInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_view_0()
  end function

  recursive function DirectoryDataModel_jnew_1(j_file) result(this)
    class(AbFile), target, optional :: j_file
    class(DirectoryDataModel), pointer :: this
    class(Directory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'DirectoryDataModel'
    
    
    this%f_NO_TYPE = 0
        jtemp1 => Directory_jm_getInstance_0()
        this%f_fileBasicArrayList => jtemp1%jm_search_1(j_file)
        this%f_transformDocumentInterface => TransformDocumentInterface_jcast(TransformDocumentFactory_jm_getInstance_0())
  end function

  recursive function DirectoryDataModel_jm_getTypeId_0(this) result(jresult)
    class(DirectoryDataModel), target :: this
    integer(4) :: jresult
        jresult = this%f_NO_TYPE
        return
  end function

  recursive function DirectoryDataModel_jm_getTransformInfoInterface_0(this) result(jresult)
    class(DirectoryDataModel), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine DirectoryDataModel_jm_setTransformDocumentInterface_1(this, j_transformDocumentInterface)
    class(DirectoryDataModel), target :: this
    class(TransformDocumentInterface), target, optional :: j_transformDocumentInterface
        this%f_transformDocumentInterface => j_transformDocumentInterface
  end subroutine

  recursive function DirectoryDataModel_jm_getTransformDocumentInterface_0(this) result(jresult)
    class(DirectoryDataModel), target :: this
    class(TransformDocumentInterface), pointer :: jresult
        jresult => this%f_transformDocumentInterface
        return
  end function

  recursive function DirectoryDataModel_jm_toXmlNode_1(this, j_document) result(jresult)
    class(DirectoryDataModel), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_dirNode
    integer(4) :: j_size
    class(AbFile), pointer :: j_nextFile
    class(Node), pointer :: j_fileNode
    integer(4) :: j_index
    class(FileDomDataModel), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_dirNode => j_document%jm_createElement_1('dir')
        j_size = this%f_fileBasicArrayList%jm_size_0()
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_nextFile => AbFile_jcast(this%f_fileBasicArrayList%jm_get_1(j_index))
            jtemp2 => FileDomDataModel_jnew_1(j_nextFile)
            j_fileNode => jtemp2%jm_toXmlNode_1(j_document)
            call j_dirNode%jm_appendChild_1(j_fileNode)
            j_index = j_index + 1
        end do
        jresult => j_dirNode
        return
  end function

  recursive function DirectoryDataModel_jm_toXmlDoc_0(this) result(jresult)
    class(DirectoryDataModel), target :: this
    class(Document), pointer :: jresult
    class(TransformDocumentInterface), pointer :: jtemp3
        jtemp3 => this%jm_getTransformDocumentInterface_0()
        jresult => jtemp3%jm_getDoc_0()
        return
  end function

  recursive function DirectoryDataModel_jm_view_0(this) result(jresult)
    class(DirectoryDataModel), target :: this
    character(len=:), allocatable :: jresult
    class(Node), pointer :: j_node
    class(TransformDocumentInterface), pointer :: jtemp4
    class(Node), pointer :: jtemp5
    class(TransformDocumentInterface), pointer :: jtemp6
    class(TransformDocumentInterface), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => this%jm_getTransformDocumentInterface_0()
        j_node => this%jm_toXmlNode_1(jtemp4%jm_getDoc_0())
        jtemp6 => this%jm_getTransformDocumentInterface_0()
        jtemp5 => jtemp6%jm_getBaseNode_0()
        jdiscardRef => jtemp5%jm_appendChild_1(j_node)
        jtemp7 => this%jm_getTransformDocumentInterface_0()
        jresult = XmlDocumentHelper_jm_toString_1(jtemp7%jm_getDoc_0())
        return
  end function
end module DirectoryDataModel_m

