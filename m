Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67BF606A693
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE4ce+3Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 593DA10FA3D;
	Tue, 22 Dec 2026 10:31:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D0A010EE5B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:30:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CC8ED62000;
 Tue, 22 Dec 2026 10:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529DB1F000DB;
 Tue, 22 Dec 2026 10:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797935454;
 bh=EMX+y1FZLb5KfZg8r7VgStMzrE4DzwWylqCJBX16RgU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iE4ce+3Q1tznVQS/BL9Xlv6Y8Xt72AVtHd1DDa90P9vYMSYnKPcCm8aFe4Vys4NYD
 R13pa6IlYIs8afUrxWMd3I/LuMjiEWXaFtQV1HJxHn592sqShXxqUIP+iuE9lBFO6y
 H1OFCh1lB9CFIu6HXDOekebjWqpyfJ9lPQoih/WPdMnZtxIrioVt1mMDspnqgQ0U04
 7+0pAxN6a1toSyPJq7GOrWhgDwEe9eCphI+CxvCOaRNJgFnKaYCnmQ65ehMvILli+U
 2uEGl0/U+Tx1Wfip/Jvg5b0nLg+Bc0wnSZu2Yh2oE5SpVpM0HYuRHKFAB+YaDnlDZR
 /VnfvvJ26zpLg==
Message-ID: <sashiko-outbox-284135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] rust: DmaFence: Replace call_rcu() with RcuState
To: "Philipp Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org, ojeda@kernel.org,
 gary@garyguo.net
In-Reply-To: <20261222101534.620641-7-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-7-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:30:53 +0000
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
- [High] rust: dma_fence: UB in DriverFence::drop() via drop_in_place
  and as_raw()
- [Medium] rust: dma_fence: RcuState::new() fails to start RCU grace
  period
- [Medium] rust: dma_fence: DriverFence::drop() stalls workers and O(N)
  teardown on RCU
--

commit a48c444cd98a173055eeebf28084c7c0f92ed628
Author: Philipp Stanner <phasta@kernel.org>

rust: DmaFence: Replace call_rcu() with RcuState

This commit replaces the deferred call_rcu() cleanup in DriverFence::drop()
with an RcuState cookie recorded in DriverFence::signal() and waited on via
cond_synchronize(), and changes FenceContext::drop() from rcu_barrier() to
synchronize_rcu().

> diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_f=
ence.rs
> index 2e7d558f98b8a..ee4c9b7926b63 100644
> --- a/rust/kernel/dma_buf/dma_fence.rs
> +++ b/rust/kernel/dma_buf/dma_fence.rs

[ ... ]

> @@ -841,6 +839,11 @@ pub fn signal(&self, res: Result) {
>              // SAFETY: `fence` is valid because `self` is valid. The loc=
k must
>              // be held, which we acquired above.
>              unsafe { bindings::dma_fence_signal_locked(fence.as_raw()) };
> +
> +            // SAFETY: `self.data` is valid because `self` is valid.
> +            // The lock guarantees exclusivity.
> +            let rcu_cookie =3D unsafe { &mut *self.data.as_ref().synchro=
nize_rcu_cookie.get() };
> +            *rcu_cookie =3D Some(RcuState::new());
>          }
>      }
>  }

[Severity: Medium]
Does RcuState::new() actually start an RCU grace period here?

RcuState::new() calls get_state_synchronize_rcu(), which only snapshots
the current state without starting a grace period.  On a quiet system,
cond_synchronize() in DriverFence::drop() will always fall back to a
blocking synchronize_rcu() regardless of how long ago signal() ran.

Using start_poll_synchronize_rcu() when recording the cookie would ensure
a grace period is actually started.

[ ... ]

> @@ -990,59 +993,29 @@ fn drop(&mut self) {
>              return;
>          }
> =20
> -        // SAFETY: Valid because `self` is valid.
> -        let rcu_head_ptr =3D unsafe { &raw mut (*self.data.as_ptr()).rcu=
_head };
> +        // SAFETY: `self` is valid.
> +        let data =3D unsafe { self.data.as_ref() };
> +        // SAFETY: Access is exclusive because we are dropping.
> +        let rcu_cookie =3D unsafe { &mut *data.synchronize_rcu_cookie.ge=
t() };
> =20
> -        // SAFETY: `call_rcu()` is always safe to be called. `rcu_head_p=
tr` was
> -        // created validly above. The module must perform a `synchronize=
_rcu()`
> -        // or `rcu_barrier()` call to guard against module unload.
> -        unsafe { bindings::call_rcu(rcu_head_ptr, Some(drop_driver_fence=
_data::<T>)) };
> -    }
> -}
> +        // Make sure none of the fence backend_ops can access fence-data=
 anymore.
> +        //
> +        // TODO:
> +        // This would not be necessary if the C dma_fence backend were u=
sing a
> +        // spinlock to properly synchronize its signaled state. Fix it i=
n C and
> +        // then remove synchronize_rcu().
> +        if let Some(cookie) =3D rcu_cookie {
> +            cookie.cond_synchronize();
> +        } else {
> +            synchronize_rcu();
> +        }

[Severity: Medium]
Can this synchronous wait stall workqueue workers and cause O(N) teardown
delays compared to call_rcu()?

When a work item drops a fence right after signal(), a grace period has
not yet elapsed, so cond_synchronize() blocks the worker in
synchronize_rcu() for tens of milliseconds instead of returning
immediately.

In addition, when DriverFence::drop() signals an unsignaled fence, it
leaves synchronize_rcu_cookie as None.  Tearing down a batch of N
unsignaled fences then runs N sequential full synchronize_rcu() waits
rather than coalescing into a single grace period.

> +        // SAFETY: Valid because `self` is valid. RCU above ensures that=
 all
> +        // accessors are gone.
> +        unsafe { NonNull::drop_in_place(self.data) };

[ ... ]

> +        // SAFETY: Valid because `self` is valid. This is the initial re=
ference
> +        // from when this `DriverFence` was created.
> +        unsafe { bindings::dma_fence_put(self.as_raw()) };
> +    }
>  }

[Severity: High]
Does NonNull::drop_in_place(self.data) drop the entire DriverFenceData
struct rather than only its data payload field?

self.data points to DriverFenceData, whose first field is the shared,
refcounted inner Fence that other ARef<Fence> or C dma_fence holders may
still access until dma_fence_put() drops the last reference.  Dropping the
whole struct violates drop_in_place()'s exclusivity requirement.

Calling self.as_raw() on the next line is also undefined behavior because
as_raw() creates a shared reference &DriverFenceData via &*self.data.as_ptr=
()
after the data payload has already been dropped.

Caching let fence =3D self.as_raw() first, calling
core::ptr::drop_in_place(&raw mut (*self.data.as_ptr()).data), and then
passing fence to dma_fence_put() avoids both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222101534.6206=
41-2-phasta@kernel.org?part=3D5
