Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCFB606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWso1fcs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8E8210EAFA;
	Tue, 22 Dec 2026 10:28:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF3FC10EAFA
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:28:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5ADF243359;
 Tue, 22 Dec 2026 10:28:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7211F000D9;
 Tue, 22 Dec 2026 10:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797935312;
 bh=aWU0qxB61k5RQbgZZVqnlHlR1dbJ6dQF2Hf4radyJ0k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LWso1fcs/RDm7hjrjdQGPNw42D2fjnfdhgiwMXwBG0BlHU/5Jo4h9gX+sFfMRzZMV
 E2Fnh4z4cb0ppIsXAnxfiEqHrsgpIJ1q9V8pgUqSXFkIDBWZiTRqQ70ae1hKLH1j0u
 FV8ttc1b4cT/lRvhxszpAFkMUos8JcEhXghHp52KnVNac71sy6q2rQkUqvYKYm8KoW
 f/pCfj1YOiiNJG94q6Ly8jfcwpgnUKJQc/Pyd8NTRUij5wasLtGIQiajqpLPXM+533
 uy25esFmI54j/xxoTchkEVN3AMNEIFxYunJXV8ZUFR44teqBx4EOCltvHiUIAYwX+u
 vZNujTgbq+y/A==
Message-ID: <sashiko-outbox-284131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] rust: DmaFence: Replace is_signaled() with status()
To: "Philipp Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org, ojeda@kernel.org,
 gary@garyguo.net
In-Reply-To: <20261222101534.620641-8-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-8-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:28:31 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] rust: dma_fence: UB in DriverFence::drop() dropping whole
  DriverFenceData
- [Medium] rust: dma_fence: Fence::status() drops lock syncing signaling
  callbacks
- [Low] rust: dma_fence: DriverFence doctest ignores Result from
  Fence::status()
--

commit 089f9efb766ff2bafd2aa572e793055b632fb11b
Author: Philipp Stanner <phasta@kernel.org>

rust: DmaFence: Replace is_signaled() with status()

This commit replaces Fence::is_signaled() with Fence::status() returning
Poll<Result> so callers also check whether a signaled fence completed with
an error, and updates the DriverFence doctest accordingly.

> diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_f=
ence.rs
> index ee4c9b7926b63..933f2f2c750aa 100644
> --- a/rust/kernel/dma_buf/dma_fence.rs
> +++ b/rust/kernel/dma_buf/dma_fence.rs

[ ... ]

> @@ -509,39 +510,33 @@ unsafe impl Send for Fence {}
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
> +    /// # Safety
> +    ///
> +    /// The caller must only call this on fences that are already signal=
ed. It
> +    /// must be ensured that this is ordered properly against checking o=
f the
> +    /// signaled status (fence->signaled bit).
>      #[inline]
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
> +    unsafe fn __status(&self) -> Result {
> +        // SAFETY: Safe by the function's safety requirements.
> +        let res =3D unsafe { (*self.as_raw()).error };
> =20
> -        ret
> +        to_result(res)
> +    }
> +
> +    /// Query a fence's status at the moment of the function call.
> +    #[inline]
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
Should Fence::status() still take self.lock() before returning Poll::Ready,
or document that fence callbacks may still be running?

Fence::is_signaled() acquired self.lock() to guarantee all fence callbacks
had finished, as in commit c8a5d5ea3ba6 ("nouveau: fix client work fence
deletion race"), and C's dma_fence_get_status() takes fence->lock for the
same reason.  Without it, lockless dma_fence_is_signaled() can return true
before dma_fence_signal_timestamp_locked() finishes running cb_list:

CPU0                                  CPU1
dma_fence_signal_timestamp_locked()
  lock(fence->lock)
  set DMA_FENCE_FLAG_SIGNALED_BIT
                                      Fence::status()
                                        dma_fence_is_signaled() -> true
                                        __status()
                                        return Poll::Ready(...)
                                      /* assumes callbacks finished */
  for cur in cb_list:
    cur->func(fence, cur)  <-- races with CPU1
  unlock(fence->lock)

Neither the commit message nor the doc comment on Fence::status() mentions
relaxing this guarantee.  Taking self.lock() on the signaled branch
preserves it without locking the Poll::Pending path; if dropping the lock
is intentional, both should state that Poll::Ready does not wait for
callbacks to complete.

[ ... ]

> @@ -721,9 +716,16 @@ struct DriverFenceData<'a, T: Send + Sync + FenceCon=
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
>  ///
>  /// Ok::<(), Error>(())
>  /// ```

[Severity: Low]
Does this doctest discard the inner Result inside Poll::Ready?  Checking
only status.is_pending() lets the test pass even if Fence::__status()
returned an error after fence.signal(Ok(())).

[Severity: High]
Does DriverFence::drop(), introduced in commit "rust: DmaFence: Replace
call_rcu() with RcuState", trigger Undefined Behavior by dropping the
whole DriverFenceData struct and then calling self.as_raw()?

rust/kernel/dma_buf/dma_fence.rs:DriverFence::drop() {
    ...
        unsafe { NonNull::drop_in_place(self.data) };

        unsafe { bindings::dma_fence_put(self.as_raw()) };
}

NonNull::drop_in_place(self.data) requires exclusive, unaliased access to
all of DriverFenceData, including inner: Fence, even though consumer
threads can still hold live ARef<Fence> references to inner before
dma_fence_put().

Immediately afterward, self.as_raw() creates &*self.data.as_ptr(), forming
a shared reference to a DriverFenceData whose data: T::FenceDataType field
has already been dropped in place.  Saving the raw pointer from
self.as_raw() first and calling core::ptr::drop_in_place() only on
(*self.data.as_ptr()).data avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222101534.6206=
41-2-phasta@kernel.org?part=3D6
