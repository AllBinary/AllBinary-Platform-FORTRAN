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
module FileDomDataModel_m
  use JR_m
  use HashMap_m
  use TableMappingInterface_m
  use AbFile_m
  use Document_m
  use Node_m
  use DomNodeInterface_m
  use FileTableMapping_m
  use ModDomHelper_m
  implicit none

  type, extends(DomNodeInterface) :: FileDomDataModel
    class(AbFile), pointer :: f_file => null()
  contains
    procedure :: jm_toXmlNode_1 => FileDomDataModel_jm_toXmlNode_1
  end type


contains

  function FileDomDataModel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileDomDataModel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileDomDataModel)
      jresult => object
    end select
  end function

  recursive function FileDomDataModel_jnew_1(j_file) result(this)
    class(AbFile), target, optional :: j_file
    class(FileDomDataModel), pointer :: this
    allocate(this)
    this%jclass = 'FileDomDataModel'
    
        this%f_file => j_file
  end function

  recursive function FileDomDataModel_jm_toXmlNode_1(this, j_document) result(jresult)
    class(FileDomDataModel), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(TableMappingInterface), pointer :: j_tableMappingInterface
    class(HashMap), pointer :: j_hashMap
        j_tableMappingInterface => TableMappingInterface_jcast(FileTableMapping_jnew_1(this%f_file))
        j_hashMap => j_tableMappingInterface%jm_toHashMap_0()
        jresult => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, 'file', j_hashMap)
        return
  end function
end module FileDomDataModel_m

