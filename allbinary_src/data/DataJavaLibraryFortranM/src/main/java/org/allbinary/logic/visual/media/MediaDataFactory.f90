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
! package org.allbinary.logic.visual.media
module MediaDataFactory_m
  use JR_m
  use MediaData_m
  implicit none

  type, extends(JObject) :: MediaDataFactory
    class(MediaData), pointer :: f_AVI => null()
    class(MediaData), pointer :: f_BMP => null()
    class(MediaData), pointer :: f_CEL => null()
    class(MediaData), pointer :: f_FITS => null()
    class(MediaData), pointer :: f_FLI => null()
    class(MediaData), pointer :: f_GBR => null()
    class(MediaData), pointer :: f_GIF => null()
    class(MediaData), pointer :: f_GIH => null()
    class(MediaData), pointer :: f_JPG => null()
    class(MediaData), pointer :: f_PIX => null()
    class(MediaData), pointer :: f_PNG => null()
    class(MediaData), pointer :: f_PNM => null()
    class(MediaData), pointer :: f_PSD => null()
    class(MediaData), pointer :: f_PSP => null()
    class(MediaData), pointer :: f_PS => null()
    class(MediaData), pointer :: f_SGI => null()
    class(MediaData), pointer :: f_SWF => null()
    class(MediaData), pointer :: f_TGA => null()
    class(MediaData), pointer :: f_TIFF => null()
    class(MediaData), pointer :: f_WMF => null()
  end type

  class(MediaDataFactory), pointer, save :: MediaDataFactory_jcell_instance => null()
  logical, save :: MediaDataFactory_jset_instance = .false.

contains

  function MediaDataFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MediaDataFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MediaDataFactory)
      jresult => object
    end select
  end function

  function MediaDataFactory_jstatic_instance() result(jresult)
    class(MediaDataFactory), pointer :: jresult
    if (.not. MediaDataFactory_jset_instance) then
      MediaDataFactory_jset_instance = .true.
      MediaDataFactory_jcell_instance => MediaDataFactory_jnew_0()
    end if
    jresult => MediaDataFactory_jcell_instance
  end function

  subroutine MediaDataFactory_jsetstatic_instance(jvalue)
    class(MediaDataFactory), target, optional :: jvalue
    MediaDataFactory_jset_instance = .true.
    if (present(jvalue)) then
      MediaDataFactory_jcell_instance => jvalue
    else
      MediaDataFactory_jcell_instance => null()
    end if
  end subroutine

  function MediaDataFactory_jnew_0() result(this)
    class(MediaDataFactory), pointer :: this
    allocate(this)
    this%jclass = 'MediaDataFactory'
    this%f_AVI => MediaData_jnew_1('avi')
    this%f_BMP => MediaData_jnew_1('bmp')
    this%f_CEL => MediaData_jnew_1('cel')
    this%f_FITS => MediaData_jnew_1('fits')
    this%f_FLI => MediaData_jnew_1('fli')
    this%f_GBR => MediaData_jnew_1('gbr')
    this%f_GIF => MediaData_jnew_1('gif')
    this%f_GIH => MediaData_jnew_1('gih')
    this%f_JPG => MediaData_jnew_1('jpg')
    this%f_PIX => MediaData_jnew_1('pix')
    this%f_PNG => MediaData_jnew_1('png')
    this%f_PNM => MediaData_jnew_1('pnm')
    this%f_PSD => MediaData_jnew_1('psd')
    this%f_PSP => MediaData_jnew_1('psp')
    this%f_PS => MediaData_jnew_1('ps')
    this%f_SGI => MediaData_jnew_1('SGI')
    this%f_SWF => MediaData_jnew_1('swf')
    this%f_TGA => MediaData_jnew_1('tga')
    this%f_TIFF => MediaData_jnew_1('tiff')
    this%f_WMF => MediaData_jnew_1('wmf')
  end function

  recursive function MediaDataFactory_jm_getInstance_0() result(jresult)
    class(MediaDataFactory), pointer :: jresult
        jresult => MediaDataFactory_jstatic_instance()
        return
  end function
end module MediaDataFactory_m

