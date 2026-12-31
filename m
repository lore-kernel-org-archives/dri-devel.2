Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A23606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Y1Qk1tAb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A431310E8C2;
	Thu, 31 Dec 2026 00:45:51 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67CE110E8C2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:45:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798677942; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=XFdi5Iw8w0hxAU1B2l1h8Q7jcySlkeQnJ3vOXzPoTw+C2/3wd/sp6bWEeh8dZlOGBQVPSApMGFeO6saVVj0DKKR9zx8+pp5Wfelb8RNQ8rBPV2/W2jw8OB1XIyFZ3zrHnXZOOiJvcwAoqcL0iRMOzUvGoA3kzTwvY6Uavi74oyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798677942;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=CZeFxo3/s25SUolLvxIFWiYaZd80mtVBbbLLtwwjIBE=; 
 b=dalK5NFXm1X0Kt2V0AaIddM0T8dzAX7Pa1cHBolDbf+ZxkLWVpc8zKsFl2o8HR5hcM4uWz6U0r3A0cOg50dUviUAhntZgYD7Q00HyDzCfKHWpAkQRROOSdKO8nsoPl2grHfGLUvrIJF+4Vn9mWGSzZAszQKtuyItC+NGUgOnnsk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Y1Qk1tAbQkSMWViK1vOoUY2TSP9rQ75mxvTLekPZBIyNE9dsYkFDqcQwen1Q1MtbFbNGHtTSYn7ggD+FMnp9kE2QV4L0HY6xwE574TxpbeJHxiH3Jp/3maRUkh5S+YW0k9milm0vH+A3SHxDBPI9NwZioGrUND+cSW5nuoo4jSQ=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=CZeFxo3/s25SUolLvxIFWiYaZd80mtVBbbLLtwwjIBE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798677940506234.04411555295906; 
 Wed, 30 Dec 2026 16:45:40 -0800 (PST)
Date: Wed, 30 Dec 2026 17:45:39 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, Matthew Leach <matthew.leach@collabora.com>
Subject: Re: [PATCH] rust: drm: gpuvm: store the driver data in UniqueRefGpuVm
Message-ID: <azWls_m7NXPsYhj8@um790>
References: <20261126-gpuvm-data-in-handle-v1-1-47b1e9928f20@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-gpuvm-data-in-handle-v1-1-47b1e9928f20@collabora.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.657.1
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:44:40PM -0300, Daniel Almeida wrote:
> GpuVm<T> keeps the driver data in an UnsafeCell<T> inside the
> refcounted allocation, and UniqueRefGpuVm hands it out through unsafe
> accessors. Only UniqueRefGpuVm accesses the data, so it does not need
> to live in the shared allocation.
> 
> Move the data into UniqueRefGpuVm, which turns data() and data_mut()
> into plain field accesses. GpuVm<T> keeps a PhantomData<*mut T> so that
> it stays invariant in T without the UnsafeCell.
> 
> The data is now dropped with UniqueRefGpuVm rather than when the last
> reference to the GpuVm goes away, and UniqueRefGpuVm is Unpin only if T
> is.
> 
> Suggested-by: Matthew Leach <matthew.leach@collabora.com>
> Suggested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Daniel Almeida <daniel.almeida@collabora.com>

Hi Daniel,
This suggestion was really Matthew's and I reviewed it.
So, could you replace my Suggested-by tag with Reviewed-by.

And then pick up this patch so we don't lose it in the mix?

Reviewed-by: Deborah Brouwer <deborah.brouwer@collabora.com>

> ---
>  rust/kernel/drm/gpuvm/mod.rs | 35 ++++++++++++++++-------------------
>  1 file changed, 16 insertions(+), 19 deletions(-)
> 
> diff --git a/rust/kernel/drm/gpuvm/mod.rs b/rust/kernel/drm/gpuvm/mod.rs
> index 23e73da865fb..d3b11e2a39d5 100644
> --- a/rust/kernel/drm/gpuvm/mod.rs
> +++ b/rust/kernel/drm/gpuvm/mod.rs
> @@ -28,7 +28,6 @@
>  };
>  
>  use core::{
> -    cell::UnsafeCell,
>      marker::PhantomData,
>      mem::{
>          ManuallyDrop,
> @@ -62,22 +61,21 @@
>  /// # Invariants
>  ///
>  /// * Stored in an allocation managed by the refcount in `self.vm`.
> -/// * Access to `data` and the gpuvm interval tree is controlled via the [`UniqueRefGpuVm`] type.
> +/// * Access to the gpuvm interval tree is controlled via the [`UniqueRefGpuVm`] type.
>  /// * Does not contain any sparse [`GpuVa<T>`] instances.
>  #[pin_data]
>  pub struct GpuVm<T: DriverGpuVm> {
>      #[pin]
>      vm: Opaque<bindings::drm_gpuvm>,
> -    /// Accessed only through the [`UniqueRefGpuVm`] reference.
> -    data: UnsafeCell<T>,
> +    _invariant: PhantomData<*mut T>,
>  }
>  
>  // SAFETY: It is safe to send a `GpuVm<T>` to another thread: all data reachable through it
> -// (`T`, `T::VmBoData`, and the GEM `T::Object`) is `Send` by the `DriverGpuVm` bounds.
> +// (`T::VmBoData` and the GEM `T::Object`) is `Send` by the `DriverGpuVm` bounds.
>  unsafe impl<T: DriverGpuVm> Send for GpuVm<T> {}
>  // SAFETY: It is safe to share a `&GpuVm<T>` between threads: `&self` methods only alias data
> -// that is `Sync` by the `DriverGpuVm` bounds, and any thread may drop that data, or upgrade the
> -// reference and ultimately drop `T`, which the same bounds make `Send`.
> +// that is `Sync` by the `DriverGpuVm` bounds, and any thread may drop that data, which the same
> +// bounds make `Send`.
>  unsafe impl<T: DriverGpuVm> Sync for GpuVm<T> {}
>  
>  // SAFETY: By type invariants, the allocation is managed by the refcount in `self.vm`.
> @@ -132,7 +130,7 @@ pub fn new<E, Ctx: drm::DeviceContext>(
>      {
>          let obj = KBox::try_pin_init::<E>(
>              try_pin_init!(Self {
> -                data: UnsafeCell::new(data),
> +                _invariant: PhantomData,
>                  vm <- Opaque::ffi_init(|vm| {
>                      // SAFETY: These arguments are valid. `vm` is valid until refcount drops to
>                      // zero. The `vm` is zeroed before calling this method by `__GFP_ZERO` flag
> @@ -163,7 +161,7 @@ pub fn new<E, Ctx: drm::DeviceContext>(
>              )))
>          };
>          // INVARIANT: This reference is unique.
> -        Ok(UniqueRefGpuVm(aref))
> +        Ok(UniqueRefGpuVm { vm: aref, data })
>      }
>  
>      /// Access this [`GpuVm`] from a raw pointer.
> @@ -298,29 +296,28 @@ fn sm_step_remap<'op, 'ctx>(
>  
>  /// The core of the DRM GPU VA manager.
>  ///
> -/// This object is a unique reference to the VM that can access the interval tree and the Rust
> -/// `data` field.
> +/// This object is a unique reference to the VM that can access the interval tree. It also owns
> +/// the Rust `data` field.
>  ///
>  /// # Invariants
>  ///
>  /// Each `GpuVm` instance has at most one `UniqueRefGpuVm` reference.
> -// `Send`/`Sync` derive from `ARef<GpuVm<T>>`; the trait bounds make them correct for the unique
> -// handle's `&mut T` access.
> -pub struct UniqueRefGpuVm<T: DriverGpuVm>(ARef<GpuVm<T>>);
> +pub struct UniqueRefGpuVm<T: DriverGpuVm> {
> +    vm: ARef<GpuVm<T>>,
> +    data: T,
> +}
>  
>  impl<T: DriverGpuVm> UniqueRefGpuVm<T> {
>      /// Access the data owned by this `UniqueRefGpuVm` immutably.
>      #[inline]
>      pub fn data(&self) -> &T {
> -        // SAFETY: By the type invariants we may access `data`.
> -        unsafe { &*self.0.data.get() }
> +        &self.data
>      }
>  
>      /// Access the data owned by this `UniqueRefGpuVm` mutably.
>      #[inline]
>      pub fn data_mut(&mut self) -> &mut T {
> -        // SAFETY: By the type invariants we may access `data`.
> -        unsafe { &mut *self.0.data.get() }
> +        &mut self.data
>      }
>  }
>  
> @@ -329,6 +326,6 @@ impl<T: DriverGpuVm> Deref for UniqueRefGpuVm<T> {
>  
>      #[inline]
>      fn deref(&self) -> &GpuVm<T> {
> -        &self.0
> +        &self.vm
>      }
>  }
> 
> ---
> base-commit: 94c9ad2fd7a15f58782c50e471397d1efe6b6363
> change-id: 20261126-gpuvm-data-in-handle-cb4041a661e6
> 
> Best regards,
> --  
> Daniel Almeida <daniel.almeida@collabora.com>
> 
