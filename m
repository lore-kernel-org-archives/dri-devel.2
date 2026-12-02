Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD24E606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltSpPlIy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26E4710E92B;
	Wed,  2 Dec 2026 11:54:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E947C10E92B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:54:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9DAA641946;
 Wed,  2 Dec 2026 11:54:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8361F000C1;
 Wed,  2 Dec 2026 11:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796212455;
 bh=Am3Lv1Z5jqFM/Jkg8fvJyBL05k6aNCZRFIpghVwIMeE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ltSpPlIy+QF3oxKwt7JaxDje8Upg0rcqDOeejAW5FGHUhpTFjG3t2Hnc7UPuy5c1F
 L2PkHrni45nCDRpHAawuxkel1GqZrl3BrEq96U98p5kxBUKPEbEgvx3hKJhUxGDblS
 8PmHnNapK5WDrPOoynL474xkkcJwDEeta60qhBmYtE8FkScfUNPdIO7+njzzgMKti0
 vHYq0dby6qPM6kTu2BA4N0aAMajE2sqbmem1nMc+wjQyz7pE32N46zrBh/h+IocYgu
 s15EEELfhrO97xu1lTmyjzjuU2Ny1J1H5ziUTyTb0386QHdiSnr4tnCAckudsahp/N
 1643eJLNVgRUQ==
Message-ID: <sashiko-outbox-245642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] rust: DmaFence: Replace is_signaled() with status()
To: "Philipp Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org, ojeda@kernel.org,
 gary@garyguo.net
In-Reply-To: <20261202113914.1660411-8-phasta@kernel.org>
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-8-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:54:14 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] rust: dma_fence: payload leak in DriverFence::drop() dropping
  NonNull wrapper
- [Medium] rust: dma_fence: unordered error read and dropped lock in
  Fence::status()
- [Low] rust: dma_fence: unused must_use Poll<()> from status? in
  DriverFence doctest
- [Low] rust: dma_fence: missing #[inline] on Fence::status() and
  Fence::__status()
--

commit f56e1b83c890ce88ce5d8586f8dbd63eb0c3c0e7
Author: Philipp Stanner <phasta@kernel.org>

rust: DmaFence: Replace is_signaled() with status()

This commit replaces Fence::is_signaled() with Fence::status() returning
Poll<Result> so callers also check whether a signaled fence completed with
an error, and updates the DriverFence documentation example accordingly.

> diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_f=
ence.rs
> index f3889994e69d3..931d3a084e452 100644
> --- a/rust/kernel/dma_buf/dma_fence.rs
> +++ b/rust/kernel/dma_buf/dma_fence.rs
[ ... ]
> @@ -503,39 +504,34 @@ unsafe impl Send for Fence {}
>  unsafe impl Sync for Fence {}
> =20
>  impl Fence {
> -    /// Check whether the fence was signaled at the moment of the functi=
on call.
> +    /// Query a fence's error code and turn it into a [`Result`].
>      ///
> -    /// Note that this can return `true` for a [`Fence`] whose [`DriverF=
ence`]
> -    /// has not yet been dropped. The reason is that the fence ops callb=
acks can
> -    /// cause the fence to get signaled by the C backend.
> -    #[inline]
> -    pub fn is_signaled(&self) -> bool {
> -        // We should not use `dma_fence_is_signaled_locked()` here, beca=
use
> -        // according to the C backend's recommendations, that function is
> -        // problematic and we should avoid calling that function with a =
lock
> -        // held.
> -
> -        // SAFETY: Inner `fence` is valid because `self` is valid.
> -        let ret =3D unsafe { bindings::dma_fence_is_signaled(self.as_raw=
()) };
> -
> -        // To be as robust as possible for the future we guarantee that =
an API
> -        // caller can 100% rely on the signaling being completed (i.e., =
all
> -        // fence callbacks ran), so we have to take the lock.
> -        //
> -        // The reason is that the C dma_fence backend currently does not
> -        // carefully synchronize the `dma_fence_is_signaled()` function =
with the
> -        // proper spinlock. This can lead to the function returning `tru=
e` while
> -        // fence callbacks are still being executed. This can be mitigat=
ed by
> -        // guarding the entire function with the spinlock.
> -        //
> -        // The fundamental reason is that the C backend currently does g=
uard
> -        // setting of the fence's signaled-bit with the fence's spinlock=
, but
> -        // reading is done locklessly.
> -        //
> -        // See commit c8a5d5ea3ba6a.
> -        let _ =3D self.lock();
> +    /// # Safety
> +    ///
> +    /// The caller must only call this on fences that are already signal=
ed. It
> +    /// must be ensured that this is ordered properly against checking o=
f the
> +    /// signaled status (fence->signaled bit).
> +    unsafe fn __status(&self) -> Result {
> +        // SAFETY: Safe by the function's safety requirements.
> +        let res =3D unsafe { (*self.as_raw()).error };
> +
> +        to_result(res)
> +    }
> =20
> -        ret
> +    /// Query a fence's status at the moment of the function call.
> +    ///
> +    /// If it is signaled, return the fence's result, i.e., determine if=
 it was
> +    /// signaled with an error.
> +    pub fn status(&self) -> Poll<Result> {
> +        // SAFETY: `self` is valid.
> +        if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
> +            // SAFETY: The fence is signaled. The C backend ensures orde=
ring.
> +            let status =3D unsafe { self.__status() };
> +
> +            return Poll::Ready(status);
> +        }
> +
> +        Poll::Pending
>      }

[Severity: Medium]
Does dma_fence_is_signaled() actually provide the memory ordering that
__status() requires before reading (*self.as_raw()).error?

On the fast path, dma_fence_is_signaled() calls
dma_fence_test_signaled_flag(), which is a plain test_bit() with no
acquire barrier or lock:

include/linux/dma-fence.h:dma_fence_test_signaled_flag() {
	return test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &fence->flags);
}

Because a branch on test_bit() only creates a control dependency, which
does not order load-to-load, a weakly-ordered CPU can reorder the
non-atomic read of fence->error in __status() ahead of the read of
fence->flags:

CPU0                              CPU1
DriverFence::signal(Err(...))     Fence::status()
  dma_fence_lock_irqsave()          (speculatively loads fence->error =3D=
=3D 0)
  dma_fence_set_error()
    fence->error =3D err;
  dma_fence_signal_locked()
    test_and_set_bit(SIGNALED_BIT)
                                    dma_fence_is_signaled() -> true
                                    __status() -> Ok(())  <-- stale error /=
 data race

C's dma_fence_get_status() takes dma_fence_lock_irqsave() around
dma_fence_get_status_locked().  Removing let _ =3D self.lock() here also
drops the guarantee documented in the old is_signaled() comment that all
registered fence callbacks have finished running before the fence is
observed as signaled.

[Severity: Low]
This isn't a bug, but Fence::is_signaled() was marked #[inline]; should
Fence::status() and Fence::__status() also carry #[inline] as small
kernel-crate abstraction wrappers?

[ ... ]

> @@ -714,9 +710,18 @@ struct DriverFenceData<'a, T: Send + Sync + FenceCon=
textOps> {
>  /// let cb_reg =3D KBox::pin_init(cb_reg, GFP_KERNEL)?;
>  ///
>  /// // TODO signalling guards
> -/// assert_eq!(waiting_fence.is_signaled(), false);
> +///
> +/// let status =3D waiting_fence.status();
> +/// if status.is_ready() {
> +///      return Err(ENOMSG);
> +/// }
>  /// fence.signal(Ok(()));
> -/// assert_eq!(waiting_fence.is_signaled(), true);
> +/// let status =3D waiting_fence.status();
> +/// if status.is_pending() {
> +///     return Err(ENOENT);
> +/// }
> +///
> +/// status?;
>  ///
>  /// Ok::<(), Error>(())
>  /// ```

[Severity: Low]
Does "status?;" fail to compile when CONFIG_RUST_KERNEL_DOCTESTS=3Dy,
CONFIG_DMA_SHARED_BUFFER=3Dy, and CONFIG_WERROR=3Dy are enabled?

Applying ? to Poll<Result> yields a Poll<()>, which is annotated with
#[must_use] and triggers an unused_must_use warning when discarded.

[Severity: High]
Also, while this doctest constructs FenceData with a CString payload,
commit "rust: DmaFence: Replace call_rcu() with RcuState" earlier in this
series changed DriverFence::drop() to pass the outer NonNull field to
drop_in_place():

rust/kernel/dma_buf/dma_fence.rs:DriverFence::drop() {
    ...
        unsafe { drop_in_place(&raw mut self.data) };

        unsafe { bindings::dma_fence_put(self.as_raw()) };
}

Because self.data is a NonNull<DriverFenceData<'a, T>>, drop_in_place()
is a no-op and T::FenceDataType's destructor never runs, leaking the user
payload on every DriverFence drop.  Should this drop
&raw mut (*self.data.as_ptr()).data (after caching self.as_raw() so
as_raw() does not create a shared reference to DriverFenceData after its
data field is dropped)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202113914.1660=
411-2-phasta@kernel.org?part=3D6
