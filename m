Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0AD606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/X/hmWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E71B10E302;
	Fri, 11 Dec 2026 14:51:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 624BA10E302
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CEDAF416FD;
 Fri, 11 Dec 2026 14:51:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AAFD1F01566;
 Fri, 11 Dec 2026 14:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797000709;
 bh=RbU/qUdeDHry6dAdhUVh1z5pWqDU+incU0hes9ZWtdE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H/X/hmWzxHKJKquWfoG7Ai/+a8WNVY1lPe2mSfYCkADzl1AHs1h3CGbYu2FAboX7J
 oHunZkmsrzMqSZ7KEM2kAiZztuOH/54p4CgIiVR9EtGkplz7rlEZxTOyPJ89M3DZl4
 N5wgXQzWUbdvNczqTPwB5kkYeTOMpZ5fPW+WykqSnzvOJNAnlN9e26gNBbgJ3olE3g
 g3gVRzfIikrk4OYca/WYcTFzY7qcAnk3E9l0bZMh5BSIjE5NJB3w9veol5WMIHjHHs
 usDKTVvjabNWtrR4FhFfN5M9HaBeFrWyUxbvNu29XJTaA3SQ+ODxlCh91LLFFKj8Nb
 Y+b0jSbwXeJig==
Message-ID: <sashiko-outbox-263737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/gpuvm: rust: add drm_gpuvm_exec support
To: "Alice Ryhl" <aliceryhl@google.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261211-gpuvm-drm-exec-v2-1-c260f6b90a42@google.com>
References: <20261211-gpuvm-drm-exec-v2-1-c260f6b90a42@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:51:49 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/gpuvm: GpuVmExec::resv_add_fence() NULL deref after
  GpuVm::prepare(0)
- [Medium] drm/gpuvm: GpuVm::prepare() omits DRM_EXEC_IGNORE_DUPLICATES
- [Medium] drm/gpuvm: unbounded num_fences in GpuVm::prepare() overflows
  dma_resv
- [Low] drm/gpuvm: missing INVARIANT comment constructing GpuVmExec in
  prepare()
--

commit 038ebe28dde891c0c0f651acc8ab4a351daa3575
Author: Alice Ryhl <aliceryhl@google.com>

drm/gpuvm: rust: add drm_gpuvm_exec support

This commit adds Rust abstractions for drm_gpuvm_exec via GpuVm::prepare()
and GpuVmExec::resv_add_fence(), along with DmaResvUsage and a public
Fence::as_raw() helper.

> diff --git a/rust/kernel/drm/gpuvm/mod.rs b/rust/kernel/drm/gpuvm/mod.rs
> index 23e73da865fb4..dc6b25d508cab 100644
> --- a/rust/kernel/drm/gpuvm/mod.rs
> +++ b/rust/kernel/drm/gpuvm/mod.rs

[ ... ]

> @@ -218,6 +222,30 @@ pub fn obtain(
>          Ok(GpuVmBoAlloc::new(self, obj, data)?.obtain())
>      }
> =20
> +    /// Prepare this GPUVM.
> +    ///
> +    /// The parameter indicates how many fences to preallocate space for.
> +    #[inline]
> +    pub fn prepare(&self, num_fences: u32) -> impl PinInit<GpuVmExec<'_,=
 T>, Error> {
> +        try_pin_init!(GpuVmExec {

[Severity: Low]
GpuVmExec documents an Invariants section, so this construction site should
carry an // INVARIANT: comment explaining why the invariants hold.

> +            exec <- Opaque::try_ffi_init(|exec: *mut bindings::drm_gpuvm=
_exec| {
> +                // SAFETY: exec is valid but unused memory, so we can wr=
ite.
> +                unsafe {
> +                    ptr::write_bytes(exec, 0u8, 1usize);
> +                    ptr::write(&raw mut (*exec).vm, self.as_raw());
> +                    ptr::write(&raw mut (*exec).flags, bindings::DRM_EXE=
C_INTERRUPTIBLE_WAIT);

[Severity: Medium]
Should this also set DRM_EXEC_IGNORE_DUPLICATES in the exec flags?

Distinct external GEM objects can share a dma_resv (for example via
ObjectConfig::parent_resv_obj) and both get added to gpuvm->extobj.list.
Without DRM_EXEC_IGNORE_DUPLICATES, drm_exec_lock_obj() returns -EALREADY
on the second object and aborts prepare().

> +                    ptr::write(&raw mut (*exec).num_fences, num_fences);
> +                }
> +
> +                // SAFETY: If successful, this `struct drm_gpuvm_exec` r=
emains valid until this is
> +                // unlocked because it's pinned and unlocks it in drop. =
The contained pointer to
> +                // `self` remains valid because `GpuVmExec` borrows from=
 `self`.
> +                to_result(unsafe { bindings::drm_gpuvm_exec_lock(exec) })
> +            }),
> +            _gpuvm: PhantomData,
> +        })
> +    }

[Severity: Medium]
Can an unbounded num_fences trigger undefined behavior or overflow in
dma_resv_reserve_fences()?

Calling safe GpuVm::prepare() with num_fences > 0x80000000 reaches
__roundup_pow_of_two() via dma_resv_reserve_fences(), which evaluates
1UL << 32 on 32-bit targets (C undefined behavior).  On 64-bit targets,
0x100000000UL truncates to 0 in unsigned int max, allocating only one slot.

When the reservation already has a fence list, old->num_fences + num_fences
can also wrap in 32-bit unsigned arithmetic and return 0 without reserving
slots.  Rejecting num_fences > i32::MAX as u32 (or checking for overflow in
dma_resv_reserve_fences()) would avoid both issues.

[ ... ]

> @@ -332,3 +360,50 @@ fn deref(&self) -> &GpuVm<T> {
>          &self.0
>      }
>  }
> +
> +/// The exec token for preparing the objects.
> +///
> +/// # Invariants
> +///
> +/// Owns a GPUVM exec context.
> +#[pin_data(PinnedDrop)]
> +pub struct GpuVmExec<'vm, T: DriverGpuVm> {
> +    #[pin]
> +    exec: Opaque<bindings::drm_gpuvm_exec>,
> +    _gpuvm: PhantomData<&'vm mut GpuVm<T>>,
> +}
> +
> +impl<'vm, T: DriverGpuVm> GpuVmExec<'vm, T> {
> +    /// Add a fence.
> +    ///
> +    /// The caller must ensure that the preallocated space for fences is=
 sufficient.
> +    #[inline]
> +    pub fn resv_add_fence(
> +        &self,
> +        fence: &Fence,
> +        private_usage: DmaResvUsage,
> +        extobj_usage: DmaResvUsage,
> +    ) {
> +        // SAFETY: This method takes a refcount on the fence, so it's on=
ly required to be valid for
> +        // the duration of this method. If there is not enough space for=
 the pre-allocated fence,
> +        // then this leads to a BUG_ON() but does not trigger UB.
> +        unsafe {
> +            bindings::drm_gpuvm_resv_add_fence(
> +                (*self.exec.get()).vm,
> +                &raw mut (*self.exec.get()).exec,
> +                fence.as_raw(),
> +                private_usage as u32,
> +                extobj_usage as u32,
> +            )
> +        }
> +    }
> +}

[Severity: High]
As reported by Onur =C3=96zkan on v1 [1], can calling resv_add_fence() with=
out
tracking reserved fence slots cause a NULL pointer dereference?

When GpuVm::prepare(0) is called on a fresh GpuVm, exec_prepare_obj() calls
drm_exec_lock_obj() instead of drm_exec_prepare_obj(), skipping
dma_resv_reserve_fences() so obj->fences remains NULL.  Calling
resv_add_fence() then reaches dma_resv_add_fence():

drivers/dma-buf/dma-resv.c:dma_resv_add_fence() {
    ...
	fobj =3D dma_resv_fences_list(obj);
	count =3D fobj->num_fences;
    ...
}

This dereferences NULL before reaching BUG_ON(fobj->num_fences >=3D
fobj->max_fences), contradicting the safety comment that insufficient space
only triggers BUG_ON().  Even when num_fences > 0, calling resv_add_fence()
more times than reserved still hits that BUG_ON().

Tracking the remaining reserved fence count in GpuVmExec and checking it in
resv_add_fence() would prevent both the NULL pointer dereference and the
BUG_ON().

[1] https://lore.kernel.org/r/20260506064240.29720-1-work@onurozkan.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gpuvm-drm-=
exec-v2-1-c260f6b90a42@google.com?part=3D1
