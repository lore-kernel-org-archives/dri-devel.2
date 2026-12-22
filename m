Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E80606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KATTl5je
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29FE210E491;
	Tue, 22 Dec 2026 10:28:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C87FA10E491
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:28:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2978661333;
 Tue, 22 Dec 2026 10:28:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3BF71F000DA;
 Tue, 22 Dec 2026 10:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797935285;
 bh=E7HqfRi5b8Qn61XfKQBAhrabBLvAUWdzcUKqmiMu0g0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KATTl5jeVrX+7pn81VTrVQKXqj9J4XXiH95UmmrRZylbrJ5RN1syi8bnaF6sNwyCv
 nNGbjeL8AYD9P4Vqg2YLJ5YgH5OmwqLdpPpuWFfQtc8M7lz+Qn/21ao1QNninTemD/
 8k/ek986LyUgFAJvTPeqc+GJA8KhPJ7WDCPd4qMirZuu3nlvX1L4zMUH+vrcxTwo5P
 n0OTs7hZ9YcVgM52ixjGwTfpQw/6g8XJxgqrnVOAZ36DCMbWlLI7SzbBNXuk69ql+S
 pOhHmYJefEnanJb1+K9Bab5czAkFGLOujQUW0+vlzOcinpvIsTbhiU0rjOWCTsImda
 R764129ToCTGQ==
Message-ID: <sashiko-outbox-284130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/9] rust: DmaFence: Don't drop on signal
To: "Philipp Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org, ojeda@kernel.org,
 gary@garyguo.net
In-Reply-To: <20261222101534.620641-6-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-6-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:28:05 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: dma_fence: DriverFence::signal() breaks ForeignOwnable
  SAFETY comment
--

commit 748df4f8e02c04f26da358e5ced009f2ead74c4e
Author: Philipp Stanner <phasta@kernel.org>

rust: DmaFence: Don't drop on signal

This commit changes DriverFence::signal() to take &self instead of self so
signaling a fence no longer drops it, and moves the nr_of_unsignaled_fences
decrement inside the unsignaled check.

> diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_f=
ence.rs
> index 9173f6ae5b66b..2e7d558f98b8a 100644
> --- a/rust/kernel/dma_buf/dma_fence.rs
> +++ b/rust/kernel/dma_buf/dma_fence.rs
> @@ -822,7 +822,7 @@ pub fn as_fence(&self) -> &Fence {
>      }
> =20
>      /// Signal the fence. This will invoke all registered callbacks.
> -    pub fn signal(self, res: Result) {
> +    pub fn signal(&self, res: Result) {
>          let fence =3D self.as_fence().lock();
> =20
>          // SAFETY: `fence` is valid because `self` is valid. The lock mu=
st be
> @@ -833,14 +833,15 @@ pub fn signal(self, res: Result) {
>                  // must not have been signaled yet, which we check direc=
tly above.
>                  unsafe { bindings::dma_fence_set_error(fence.as_raw(), e=
rr.to_errno()) };
>              }
> +
> +            // SAFETY: `self.data` is valid because `self` is valid.
> +            let fctx =3D unsafe { self.data.as_ref().fctx };
> +            let _ =3D fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed);
> +
>              // SAFETY: `fence` is valid because `self` is valid. The loc=
k must
>              // be held, which we acquired above.
>              unsafe { bindings::dma_fence_signal_locked(fence.as_raw()) };
>          }
> -
> -        // SAFETY: `self.data` is valid because `self` is valid.
> -        let fctx =3D unsafe { self.data.as_ref().fctx };
> -        let _ =3D fctx.nr_of_unsignaled_fences.fetch_sub(1, Relaxed);
>      }
>  }

[Severity: Low]
Does changing DriverFence::signal() to take &self invalidate the safety
comment on ForeignOwnable for DriverFence?

DriverFenceBorrow dereferences to DriverFence, so borrowed foreign-owned
handles now expose signal(&self, res) with state-mutating and callback
side effects.  This contradicts the safety comment on ForeignOwnable for
DriverFence, which relies on Borrowed only allowing side-effect-free calls.

The safety comment should be updated to justify why signaling through a
shared borrow is sound, or DriverFenceBorrow should not dereference directly
to DriverFence.  Similarly, the comment in FenceContext::drop() still says
nr_of_unsignaled_fences reaching zero means all DriverFences were dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222101534.6206=
41-2-phasta@kernel.org?part=3D4
