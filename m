Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A343606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=E8N+7khw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA02110E340;
	Wed, 16 Dec 2026 00:16:20 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5FCC10E33F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:16:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797380173; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=h3ypK1PwcZu7chIakwRb3HniBRc1tAuPoOXBqtbZ5KgiBlw7xa6ibcqZ0HOocHfFClQwh4xzLF4Zno03pLGNevkEs+CnhPLSNgdloqpoEtXN7nV03yI7AYFbH1222PD+vg2Q1HVW+wRMoe1znGUuoJhRtnuf4ajq6mxPCBEHXwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797380173;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=bR9ebou6q1Wdh8xdNyZw+AQIrKj6l4f+leamL2QeUI8=; 
 b=CQjZuuLc47QfuvqNZxpQJ+1o4sfMpZdPpGtENf/ntwtx2o5T+1nndu938rNDMEdyAoHQSbmn2a7MYXmY8aaa3IfT7j4/Tb4WkocPq+LfYX6EPoV4ghVvm2q70SdnuyZWmqUA4vH8yzcsgewtxA6VHEpWDq4AJtjIzeSGpfrOWPE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=E8N+7khwcBtHwc1qjhKdOvl0gpPp5h7sN55lvK76jg3IDmWJpcHozWP9KgpVOO25M+qLVm/cYR2x5zi+x5MEHQXatTA6SjOmgYE24axPO/7fnC4k+skRVT+k6UAmpssTgMWTXCglnb7qjNYHjDzv22WiY62Eqiq3uA3YOAU9wSQ=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=bR9ebou6q1Wdh8xdNyZw+AQIrKj6l4f+leamL2QeUI8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797380172738532.2488923964834;
 Tue, 15 Dec 2026 16:16:12 -0800 (PST)
Date: Tue, 15 Dec 2026 17:16:11 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Alvin Sun <alvin.sun@linux.dev>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sami Tolvanen <samitolvanen@google.com>,
 rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Ke Sun <sunke@kylinos.cn>
Subject: Re: [PATCH v8 8/9] drm/tyr: add VM-related ioctls
Message-ID: <ayHYS1rSOmItLaCf@um790>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
 <20261215-tyr-ioctls-v8-8-d37cfdea70e6@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-tyr-ioctls-v8-8-d37cfdea70e6@linux.dev>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.355.45
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:47:51AM +0800, Alvin Sun wrote:
> The only VM in Tyr is the one the MCU runs in, and userspace has no way
> to create one.
> 
> Add the four VM ioctls of the Panthor uAPI:
> 
> - VM_CREATE creates a user VM and adds it to the VM pool of the file.
> - VM_DESTROY removes a VM from the pool and kills it.
> - VM_BIND maps and unmaps BO ranges in a VM. A failed operation can
>   leave the VM inconsistent, in which case it is marked unusable so
>   userspace destroys and recreates it.
> - VM_GET_STATE reports whether a VM is usable.
> 
> VM_BIND is synchronous only. DRM_PANTHOR_VM_BIND_ASYNC fails with
> EOPNOTSUPP.
> 
> Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
> ---
>  drivers/gpu/drm/tyr/driver.rs |   8 +-
>  drivers/gpu/drm/tyr/file.rs   | 302 ++++++++++++++++++++++++++++++++++++++++--
>  drivers/gpu/drm/tyr/gem.rs    |   1 -
>  drivers/gpu/drm/tyr/vm.rs     |  84 ++++++++++--
>  4 files changed, 372 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
> index a2fa7350f1446..08cf081d34356 100644
> --- a/drivers/gpu/drm/tyr/driver.rs
> +++ b/drivers/gpu/drm/tyr/driver.rs
> @@ -78,7 +78,7 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
>      /// MMU shared by the firmware and its buffer objects.
>      #[pin]
>      #[uses('iomem: invariant)]
> -    mmu: Mmu<'iomem>,
> +    pub(crate) mmu: Mmu<'iomem>,
>  
>      #[pin]
>      clks: Mutex<Clocks>,
> @@ -209,7 +209,7 @@ fn drop(self: Pin<&mut Self>) {}
>  #[vtable]
>  impl drm::Driver for TyrDrmDriver {
>      type RegistrationData<'drm> = TyrDrmRegistrationData<'drm>;
> -    type File<'a> = TyrDrmFileData;
> +    type File<'a> = TyrDrmFileData<'a>;
>      type Object = Bo;
>      type ParentDevice<Ctx: DeviceContext> = platform::Device<Ctx>;
>  
> @@ -218,6 +218,10 @@ impl drm::Driver for TyrDrmDriver {
>  
>      kernel::declare_drm_ioctls! {
>          (PANTHOR_DEV_QUERY, drm_panthor_dev_query, ioctl::RENDER_ALLOW, TyrDrmFileData::dev_query),
> +        (PANTHOR_VM_CREATE, drm_panthor_vm_create, ioctl::RENDER_ALLOW, TyrDrmFileData::vm_create),
> +        (PANTHOR_VM_DESTROY, drm_panthor_vm_destroy, ioctl::RENDER_ALLOW, TyrDrmFileData::vm_destroy),
> +        (PANTHOR_VM_BIND, drm_panthor_vm_bind, ioctl::RENDER_ALLOW, TyrDrmFileData::vm_bind),
> +        (PANTHOR_VM_GET_STATE, drm_panthor_vm_get_state, ioctl::RENDER_ALLOW, TyrDrmFileData::vm_get_state),
>      }
>  }
>  
> diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
> index 54a3fc836ee3d..e5a12c9a7ee72 100644
> --- a/drivers/gpu/drm/tyr/file.rs
> +++ b/drivers/gpu/drm/tyr/file.rs
> @@ -5,19 +5,32 @@
>  use kernel::{
>      drm::{
>          self,
> +        gem::BaseObject,
>          Registered, //
>      },
>      num::casts::FromSafeCast,
>      prelude::*,
> +    sizes::SizeConstants,
> +    sync::Arc,
> +    transmute::FromBytes,
>      uaccess::UserSlice,
>      uapi, //
>  };
>  use zerocopy::Immutable;
>  
> -use crate::driver::{
> -    TyrDrmDevice,
> -    TyrDrmDriver,
> -    TyrDrmRegistrationData, //
> +use crate::{
> +    driver::{
> +        TyrDrmDevice,
> +        TyrDrmDriver,
> +        TyrDrmRegistrationData, //
> +    },
> +    vm::{
> +        UserVaRequest,
> +        Vm,
> +        VmBindOpType,
> +        VmMapFlags,
> +        VmPool, //
> +    }, //
>  };
>  
>  trait UobjMinSize {
> @@ -53,23 +66,31 @@ fn set_uobj<T: IntoBytes + Immutable>(
>  }
>  
>  #[pin_data]
> -pub(crate) struct TyrDrmFileData {}
> +pub(crate) struct TyrDrmFileData<'a> {
> +    reg: Pin<&'a TyrDrmRegistrationData<'a>>,
> +
> +    #[pin]
> +    vm_pool: VmPool<'a>,
> +}
>  
>  /// Convenience type alias for our DRM `File` type.
>  pub(crate) type TyrDrmFile = drm::file::File<TyrDrmDriver>;
>  
> -impl drm::file::DriverFile<'_> for TyrDrmFileData {
> +impl<'a> drm::file::DriverFile<'a> for TyrDrmFileData<'a> {
>      type Driver = TyrDrmDriver;
>  
>      fn open(
>          _device: &TyrDrmDevice<Registered>,
> -        _reg_data: Pin<&TyrDrmRegistrationData<'_>>,
> +        reg_data: Pin<&'a TyrDrmRegistrationData<'a>>,
>      ) -> impl PinInit<Self, Error> {
> -        Ok(Self {})
> +        try_pin_init!(Self {
> +            reg: reg_data,
> +            vm_pool <- VmPool::new()?,
> +        })
>      }
>  }
>  
> -impl TyrDrmFileData {
> +impl TyrDrmFileData<'_> {
>      pub(crate) fn dev_query(
>          _ddev: &TyrDrmDevice<Registered>,
>          reg_data: &TyrDrmRegistrationData<'_>,
> @@ -99,4 +120,267 @@ pub(crate) fn dev_query(
>              }
>          }
>      }
> +
> +    pub(crate) fn vm_create(
> +        ddev: &TyrDrmDevice<Registered>,
> +        _reg_data: &TyrDrmRegistrationData<'_>,
> +        vmcreate: &mut uapi::drm_panthor_vm_create,
> +        file: &TyrDrmFile,
> +    ) -> Result<u32> {
> +        if vmcreate.flags != 0 {
> +            dev_dbg!(
> +                ddev.as_ref(),
> +                "Invalid VM create flags: {:#x}\n",
> +                vmcreate.flags
> +            );
> +            return Err(EINVAL);
> +        }
> +
> +        let ret: Result<u32, Error> = file.inner_with(|pfile| {
> +            pfile.reg.with_project_ref(|registration| {
> +                let vm = Arc::pin_init(
> +                    Vm::new_for_user(
> +                        pfile.reg.pdev.as_ref(),
> +                        ddev,
> +                        registration.mmu.get_ref(),
> +                        &pfile.reg.gpu_info,
> +                        UserVaRequest::from_uapi(vmcreate.user_va_range),
> +                    ),
> +                    GFP_KERNEL,
> +                )?;
> +                let user_va_range = vm.layout.user.end;
> +                let id = pfile.vm_pool.add(vm).map_err(|e| {
> +                    e.vm.kill();
> +                    e.error
> +                })?;
> +                vmcreate.user_va_range = user_va_range;
> +                vmcreate.id = id;
> +
> +                Ok(0)
> +            })
> +        });
> +        ret
> +    }
> +
> +    pub(crate) fn vm_destroy(
> +        ddev: &TyrDrmDevice<Registered>,
> +        _reg_data: &TyrDrmRegistrationData<'_>,
> +        vmdestroy: &mut uapi::drm_panthor_vm_destroy,
> +        file: &TyrDrmFile,
> +    ) -> Result<u32> {
> +        if vmdestroy.pad != 0 {
> +            dev_dbg!(
> +                ddev.as_ref(),
> +                "Invalid VM destroy pad: {:#x}\n",
> +                vmdestroy.pad
> +            );
> +            return Err(EINVAL);
> +        }
> +
> +        let ret: Result<u32, Error> = file.inner_with(|pfile| {
> +            pfile.vm_pool.remove(vmdestroy.id)?;
> +            Ok(0)
> +        });
> +        ret
> +    }
> +
> +    pub(crate) fn vm_bind(
> +        ddev: &TyrDrmDevice<Registered>,
> +        _reg_data: &TyrDrmRegistrationData<'_>,
> +        vmbind: &mut uapi::drm_panthor_vm_bind,
> +        file: &TyrDrmFile,
> +    ) -> Result<u32> {
> +        let async_flag = uapi::drm_panthor_vm_bind_flags_DRM_PANTHOR_VM_BIND_ASYNC;
> +
> +        if vmbind.flags & !async_flag != 0 {
> +            dev_dbg!(
> +                ddev.as_ref(),
> +                "Invalid VM_BIND flags: {:#x}\n",
> +                vmbind.flags
> +            );
> +            return Err(EINVAL);
> +        }
> +
> +        if vmbind.flags & async_flag != 0 {
> +            dev_dbg!(ddev.as_ref(), "Async VM_BIND not supported\n");
> +            return Err(EOPNOTSUPP);
> +        }
> +
> +        let count = usize::from_safe_cast(vmbind.ops.count);
> +        if count == 0 {
> +            return file.inner_with(|pfile| {
> +                pfile.vm_pool.get(vmbind.vm_id).ok_or(EINVAL)?;
> +                Ok(0)
> +            });
> +        }
> +
> +        // Panthor allows larger strides; UserSliceReader::read needs an exact one.
> +        // TODO: support variable strides with copy_struct_from_user()
> +        // semantics: zero-pad shorter structs, reject non-zero trailing bytes.
> +        if usize::from_safe_cast(vmbind.ops.stride) != size_of::<VmBindOp>() {
> +            dev_dbg!(
> +                ddev.as_ref(),
> +                "Invalid VM_BIND op stride {} (expected {})\n",
> +                vmbind.ops.stride,
> +                size_of::<VmBindOp>()
> +            );
> +            return Err(EINVAL);
> +        }
> +        let total_len = size_of::<VmBindOp>().checked_mul(count).ok_or_else(|| {
> +            dev_dbg!(ddev.as_ref(), "VM_BIND ops length overflow\n");
> +            EINVAL
> +        })?;
> +        let mut reader = UserSlice::new(UserPtr::from_u64(vmbind.ops.array), total_len).reader();
> +        file.inner_with(|pfile| {
> +            // Hold the Arc<Vm> across the ops copy: a concurrent VM_DESTROY
> +            // + VM_CREATE can reuse the id mid-copy, so the ops must run
> +            // against the VM that passed the check.
> +            let vm = pfile.vm_pool.get(vmbind.vm_id).ok_or_else(|| {
> +                dev_dbg!(ddev.as_ref(), "Invalid VM_BIND vm_id: {}\n", vmbind.vm_id);
> +                EINVAL
> +            })?;
> +
> +            let mut ops = KVVec::with_capacity(count, GFP_KERNEL)?;
> +            for _ in 0..count {
> +                ops.push(reader.read::<VmBindOp>()?, GFP_KERNEL)?;
> +            }
> +
> +            for (i, op) in (0u32..).zip(ops.iter()) {
> +                if let Err(e) = vm_bind_exec_op(&vm, file, op) {
> +                    dev_dbg!(ddev.as_ref(), "VM_BIND op {} failed: {:?}\n", i, e);
> +                    vmbind.ops.count = i;
> +                    return Err(e);
> +                }
> +            }
> +
> +            Ok(0)
> +        })
> +    }
> +
> +    pub(crate) fn vm_get_state(
> +        ddev: &TyrDrmDevice<Registered>,
> +        _reg_data: &TyrDrmRegistrationData<'_>,
> +        vmgetstate: &mut uapi::drm_panthor_vm_get_state,
> +        file: &TyrDrmFile,
> +    ) -> Result<u32> {
> +        file.inner_with(|pfile| {
> +            let vm = pfile.vm_pool.get(vmgetstate.vm_id).ok_or_else(|| {
> +                dev_dbg!(
> +                    ddev.as_ref(),
> +                    "Invalid VM_GET_STATE vm_id: {}\n",
> +                    vmgetstate.vm_id
> +                );
> +                EINVAL
> +            })?;
> +            vmgetstate.state = if vm.is_unusable() {
> +                uapi::drm_panthor_vm_state_DRM_PANTHOR_VM_STATE_UNUSABLE
> +            } else {
> +                uapi::drm_panthor_vm_state_DRM_PANTHOR_VM_STATE_USABLE
> +            };
> +            Ok(0)
> +        })
> +    }
>  }
> +
> +fn vm_bind_exec_op(vm: &Vm<'_, '_>, file: &TyrDrmFile, op: &VmBindOp) -> Result {
> +    if op.syncs.count != 0 {
> +        dev_dbg!(vm.dev(), "VM_BIND op syncs not supported\n");
> +        return Err(EINVAL);
> +    }
> +
> +    if op.size == 0 {
> +        return Ok(());
> +    }
> +
> +    let end = match op.va.checked_add(op.size) {
> +        Some(end) => end,
> +        None => {
> +            dev_dbg!(vm.dev(), "VM_BIND op VA range overflow\n");
> +            return Err(EINVAL);
> +        }
> +    };
> +    if op.va < vm.layout.user.start || end > vm.layout.user.end {
> +        dev_dbg!(
> +            vm.dev(),
> +            "VM_BIND op VA range {:#x}..{:#x} outside user range\n",
> +            op.va,
> +            end
> +        );
> +        return Err(EINVAL);
> +    }
> +
> +    if (op.va | op.size | op.bo_offset) & (u64::SZ_4K - 1) != 0 {
> +        dev_dbg!(vm.dev(), "VM_BIND op not GPU-page-aligned\n");
> +        return Err(EINVAL);
> +    }
> +
> +    match VmBindOpType::try_from(op.flags) {
> +        Ok(VmBindOpType::Map) => {
> +            // Once the VM is unusable only MAP ops are rejected; UNMAP
> +            // stays available for cleanup (see the UAPI docs).
> +            if vm.is_unusable() {
> +                dev_dbg!(vm.dev(), "VM_BIND map op on unusable VM\n");
> +                return Err(EINVAL);
> +            }
> +
> +            let map_flags = match VmMapFlags::try_from(op.flags & !VmBindOpType::MASK) {
> +                Ok(flags) => flags,
> +                Err(_) => {
> +                    dev_dbg!(vm.dev(), "VM_BIND op invalid map flags {:#x}\n", op.flags);
> +                    return Err(EINVAL);
> +                }
> +            };
> +            let bo = crate::gem::lookup_handle(file, op.bo_handle).map_err(|_| {
> +                dev_dbg!(vm.dev(), "VM_BIND op invalid BO handle {}\n", op.bo_handle);
> +                EINVAL
> +            })?;
> +            // Validate the BO window before mapping.
> +            let bo_size = u64::from_safe_cast(bo.size());
> +            if op.size > bo_size || op.bo_offset > bo_size - op.size {
> +                dev_dbg!(vm.dev(), "VM_BIND op BO range out of bounds\n");
> +                return Err(EINVAL);
> +            }
> +            vm.map_bo_range(&bo, op.bo_offset, op.size, op.va, map_flags)
> +                .inspect_err(|_| vm.mark_unusable())
> +        }
> +        Ok(VmBindOpType::Unmap) => {
> +            // Unmap must not carry map-specific flags or BO references.
> +            if op.flags & !VmBindOpType::MASK != 0 || op.bo_handle != 0 || op.bo_offset != 0 {
> +                dev_dbg!(
> +                    vm.dev(),
> +                    "VM_BIND UNMAP carries flags/BO refs: flags={:#x} bo_handle={} bo_offset={}\n",
> +                    op.flags,
> +                    op.bo_handle,
> +                    op.bo_offset
> +                );
> +                return Err(EINVAL);
> +            }
> +            vm.unmap_range(op.va, op.size)
> +                .inspect_err(|_| vm.mark_unusable())

Hi! I've sent a fix for this specific issue which sashiko identified
and which we were anticipating:
https://lore.kernel.org/rust-for-linux/20261215-b4-mark_unusable-v1-1-703dc8bc8c6b@collabora.com/T/#u

My patch is intended to apply on top of your v8 series, 
(but if you do a v9 then feel free to squash it into v9 later)

I'll respond to the other patches in this series as I review them,
thanks!

> +        }
> +        Err(_) => {
> +            dev_dbg!(
> +                vm.dev(),
> +                "VM_BIND op type {:#x} not supported\n",
> +                op.flags & VmBindOpType::MASK
> +            );
> +            Err(EINVAL)
> +        }
> +    }
> +}
> +
> +#[repr(transparent)]
> +struct VmBindOp(uapi::drm_panthor_vm_bind_op);
> +
> +impl core::ops::Deref for VmBindOp {
> +    type Target = uapi::drm_panthor_vm_bind_op;
> +
> +    fn deref(&self) -> &Self::Target {
> +        &self.0
> +    }
> +}
> +
> +// TODO: use zerocopy FromBytes when these traits are derived for bindings.
> +// SAFETY: `VmBindOp` contains only integers, so any bit pattern is valid;
> +// the `#[repr(transparent)]` wrapper has the same layout as the UAPI struct.
> +unsafe impl FromBytes for VmBindOp {}
> diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> index a89dd85fbc266..211b088be1273 100644
> --- a/drivers/gpu/drm/tyr/gem.rs
> +++ b/drivers/gpu/drm/tyr/gem.rs
> @@ -108,7 +108,6 @@ pub(crate) fn new_object(
>  }
>  
>  /// Look up a GEM object by handle for a DRM file.
> -#[expect(dead_code)]
>  pub(crate) fn lookup_handle(file: &TyrDrmFile, handle: u32) -> Result<ARef<Bo>> {
>      Bo::lookup_handle(file, handle)
>  }
> diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
> index b28868627646e..b2f5c0ab5bf69 100644
> --- a/drivers/gpu/drm/tyr/vm.rs
> +++ b/drivers/gpu/drm/tyr/vm.rs
> @@ -44,7 +44,10 @@
>          ARM64LPAES1, //
>      },
>      new_mutex,
> -    num::casts::FromSafeCast,
> +    num::{
> +        casts::FromSafeCast,
> +        cv, //
> +    },
>      prelude::*,
>      ptr::{
>          Alignable,
> @@ -56,6 +59,11 @@
>      },
>      sync::{
>          aref::ARef,
> +        atomic::{
> +            Acquire,
> +            Atomic,
> +            Release, //
> +        },
>          Arc,
>          Mutex, //
>      },
> @@ -195,7 +203,6 @@ pub(crate) enum UserVaRequest {
>  
>  impl UserVaRequest {
>      /// UAPI boundary normalization: `0` -> [`Auto`](Self::Auto).
> -    #[expect(dead_code)]
>      pub(crate) fn from_uapi(v: u64) -> Self {
>          match NonZeroU64::new(v) {
>              Some(size) => Self::Fixed(size),
> @@ -204,6 +211,41 @@ pub(crate) fn from_uapi(v: u64) -> Self {
>      }
>  }
>  
> +/// Operation type, packed into the top nibble of
> +/// `drm_panthor_vm_bind_op::flags`.
> +#[derive(Debug, Clone, Copy, PartialEq, Eq)]
> +pub(crate) enum VmBindOpType {
> +    /// Map a BO range into the VM.
> +    Map,
> +    /// Unmap a VA range.
> +    Unmap,
> +}
> +
> +impl VmBindOpType {
> +    /// Bits occupied by the op type in `drm_panthor_vm_bind_op::flags`.
> +    pub(crate) const MASK: u32 = {
> +        // CAST: The binding is `i32`; same width and a bitmask, so `as u32` keeps the bits.
> +        uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND_OP_TYPE_MASK as u32
> +    };
> +}
> +
> +impl TryFrom<u32> for VmBindOpType {
> +    type Error = Error;
> +
> +    fn try_from(flags: u32) -> Result<Self, Self::Error> {
> +        const MAP: u32 =
> +            cv!(uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND_OP_TYPE_MAP => u32);
> +        const UNMAP: u32 =
> +            cv!(uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND_OP_TYPE_UNMAP => u32);
> +
> +        match flags & Self::MASK {
> +            MAP => Ok(Self::Map),
> +            UNMAP => Ok(Self::Unmap),
> +            _ => Err(EINVAL),
> +        }
> +    }
> +}
> +
>  /// Final user/kernel VA layout for a VM.
>  pub(crate) struct VmLayout {
>      /// Full GPU VA range covered by this VM.
> @@ -527,6 +569,8 @@ pub(crate) struct Vm<'a, 'res> {
>      gpuvm: ARef<GpuVm<GpuVmData<'res>>>,
>      /// VA layout for this VM.
>      pub(crate) layout: VmLayout,
> +    /// Whether the VM is unusable.
> +    unusable: Atomic<bool>,
>  }
>  
>  impl<'a, 'res> Vm<'a, 'res> {
> @@ -551,7 +595,6 @@ pub(crate) fn new_for_fw<'b>(
>      }
>  
>      /// Creates a user VM, splitting the GPU VA range per `user_va`.
> -    #[expect(dead_code)]
>      pub(crate) fn new_for_user<'b>(
>          dev: &'res Device<Bound>,
>          ddev: &'b TyrDrmDevice,
> @@ -627,6 +670,7 @@ fn new_internal<'b>(
>                  gpuvm,
>                  gpuvm_unique <- new_mutex!(gpuvm_unique),
>                  layout,
> +                unusable: Atomic::new(false),
>              }))
>          })
>      }
> @@ -654,7 +698,7 @@ fn deactivate(&self) -> Result {
>  
>      /// Kills the VM by deactivating it and unmapping all regions.
>      pub(crate) fn kill(&self) {
> -        // TODO: Turn the VM into a state where it can't be used.
> +        self.mark_unusable();
>          let _ = self.deactivate();
>          let _ = self
>              .unmap_range(
> @@ -666,6 +710,15 @@ pub(crate) fn kill(&self) {
>              });
>      }
>  
> +    /// Marks the VM unusable.
> +    pub(crate) fn mark_unusable(&self) {
> +        self.unusable.store(true, Release);
> +    }
> +
> +    pub(crate) fn is_unusable(&self) -> bool {
> +        self.unusable.load(Acquire)
> +    }
> +
>      /// Executes a virtual memory operation.
>      ///
>      /// This handles both map and unmap operations by coordinating between the
> @@ -777,7 +830,22 @@ pub(crate) fn map_bo_range(
>          };
>          let result = {
>              let mut gpuvm_unique = self.gpuvm_unique.lock();
> -            self.exec_op(gpuvm_unique.as_mut().get_mut(), req, &mut resources)
> +            // Check under the GPUVM lock, which the kill path also takes to
> +            // unmap, so this serializes against a concurrent teardown.
> +            if self.is_unusable() {
> +                dev_err!(
> +                    self.dev,
> +                    "Failed to map VA {:#x}..{:#x}: VM is unusable\n",
> +                    req.region.start,
> +                    req.region.end
> +                );
> +                // Drop the vm_bo reference before the deferred cleanup
> +                // below runs; otherwise the vm_bo would leak.
> +                drop(req);
> +                Err(EINVAL)
> +            } else {
> +                self.exec_op(gpuvm_unique.as_mut().get_mut(), req, &mut resources)
> +            }
>          };
>          // We flush the defer cleanup list now. Things will be different in
>          // the asynchronous VM_BIND path, where we want the cleanup to
> @@ -1342,9 +1410,7 @@ pub(crate) struct VmPool<'a> {
>  /// Error returned when a VM cannot be added to the pool. The caller
>  /// owns the teardown of the VM in [`AddError::vm`].
>  pub(crate) struct AddError<'a> {
> -    #[expect(dead_code)]
>      pub(crate) error: Error,
> -    #[expect(dead_code)]
>      pub(crate) vm: Arc<Vm<'a, 'a>>,
>  }
>  
> @@ -1352,7 +1418,6 @@ impl<'a> VmPool<'a> {
>      /// Creates a new [`VmPool`].
>      ///
>      /// IDs start at 1, so [`MAX_VMS_PER_FILE`] + 1 slots are needed.
> -    #[expect(dead_code)]
>      pub(crate) fn new() -> Result<impl PinInit<Self>, AllocError> {
>          let ids = IdPool::with_capacity(MAX_VMS_PER_FILE + 1, GFP_KERNEL)?;
>          Ok(pin_init!(Self {
> @@ -1367,7 +1432,6 @@ pub(crate) fn new() -> Result<impl PinInit<Self>, AllocError> {
>      /// returned in an [`AddError`] so the caller owns the teardown.
>      // TODO: allocate IDs with the XArray directly (once it grows range
>      // allocation, the equivalent of C's `XA_LIMIT`) and drop the IdPool.
> -    #[expect(dead_code)]
>      pub(crate) fn add(&self, vm: Arc<Vm<'a, 'a>>) -> Result<u32, AddError<'a>> {
>          let id32 = {
>              let mut ids = self.ids.lock();
> @@ -1413,7 +1477,6 @@ pub(crate) fn add(&self, vm: Arc<Vm<'a, 'a>>) -> Result<u32, AddError<'a>> {
>      }
>  
>      /// Removes and kills the VM with the given ID.
> -    #[expect(dead_code)]
>      pub(crate) fn remove(&self, id: u32) -> Result {
>          let mut vms = self.vms.lock();
>          let vm = match vms.remove(usize::from_safe_cast(id)) {
> @@ -1430,7 +1493,6 @@ pub(crate) fn remove(&self, id: u32) -> Result {
>      }
>  
>      /// Gets a shared reference to the VM with the given ID.
> -    #[expect(dead_code)]
>      pub(crate) fn get(&self, id: u32) -> Option<Arc<Vm<'a, 'a>>> {
>          let vms = self.vms.lock();
>          let borrow = vms.get(usize::from_safe_cast(id))?;
> 
> -- 
> 2.43.0
> 
