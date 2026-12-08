Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A981E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a437vJwC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1718910E154;
	Tue,  8 Dec 2026 18:58:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 805F810E154
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:58:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2661044807;
 Tue,  8 Dec 2026 18:58:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC2B21F0092B;
 Tue,  8 Dec 2026 18:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796756306;
 bh=Lg5P+zQGTSsQelnLQtkCtT8V0GK4LVIwX6TUsDXGPgA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a437vJwC30hyyjTerrDMTklCsIBvBDjvXTsFen5xhYURTVyj/9LmW9MDSNUvhoRC9
 4uENewojVHlHXuxfVQUF9Uii/d6RQ7EGMfF2yRUBHiqEhHAQYqfMvyR5tNwUj1cxXy
 d+0p++/EKxyH1NKvQRfOP94k0Pq0KAIh4olgV8C3Nf0DmpPtw3ATqmRxX3FNdN2bXN
 mjocv+y1pUbKJTqOdpVlVYNsusYoRnJ0A9WooAQMhV23IK6KmW+iBiXgpgcQ9dZS9Y
 7Q18YG/RNOn5e3B9kEEKBU16HuUNT5whPnAggLtJXl8CvLx2UhHOnDTHFaObKCRN8u
 Mvl9OnaBR2JSw==
Message-ID: <sashiko-outbox-257279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/msm: keep the self refresh entry delay at
 around half a second
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208184438.3580083-3-ramonjesusmiranda@gmail.com>
References: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
 <20261208184438.3580083-3-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:58:25 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm: synthetic EWMA samples distort self-refresh delay
  and helper API
- [Low] drm/msm: unbounded psr_entry_bias_ms overflows EWMA and delay
  calculations
--

commit 3107be82d5e375fcf00b0ae2cab6605419a84281
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

drm/msm: keep the self refresh entry delay at around half a second

This commit adds a psr_entry_bias_ms module parameter (default 300 ms) and
injects an extra sample into the DRM self-refresh helper averages from
msm_atomic_commit_tail() on each self-refresh transition.

> diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_a=
tomic.c
> index a8babf1dbe0d3..486f1edc2b57a 100644
> --- a/drivers/gpu/drm/msm/msm_atomic.c
> +++ b/drivers/gpu/drm/msm/msm_atomic.c

[ ... ]

> @@ -210,6 +211,43 @@ int msm_atomic_check(struct drm_device *dev, struct =
drm_atomic_commit *state)
>  	return drm_atomic_helper_check(dev, state);
>  }
> =20
> +static unsigned int psr_entry_bias_ms =3D 300;
> +module_param(psr_entry_bias_ms, uint, 0644);
> +MODULE_PARM_DESC(psr_entry_bias_ms,
> +		 "Weight (ms) added to the self refresh entry delay average on each PS=
R transition (0: off)");

[Severity: Low]
Can large values of psr_entry_bias_ms overflow the EWMA and entry delay
calculations?

psr_entry_bias_ms is writable at runtime with no upper bound and passed
directly to drm_self_refresh_helper_update_avg_times().  In
drm_self_refresh_helper_alter_state(), the doubled sum of both averages is
stored in a 32-bit unsigned int before calling msecs_to_jiffies().

Large values either wrap modulo 2^32 to small delays (causing PSR thrashing)
or set bit 31 so __msecs_to_jiffies() returns MAX_JIFFY_OFFSET and disables
PSR.  On 32-bit builds, ewma_psr_time_add() also overflows unsigned long wh=
en
shifting val << 4 or internal << 2.

Exposing this at mode 0644 also adds a permanent driver ABI knob whose
description is misleading, since it injects an EWMA sample rather than addi=
ng
to the delay and leaves prior bias decaying when set to 0.  Clamping the
parameter via kernel_param_ops, or using a bounded core delay floor, fixes =
it.

[ ... ]

> +	if (changed)
> +		drm_self_refresh_helper_update_avg_times(state, bias, entering);
> +}
> +
>  void msm_atomic_commit_tail(struct drm_atomic_commit *state)
>  {
>  	struct drm_device *dev =3D state->dev;
> @@ -221,6 +259,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit =
*state)
> =20
>  	trace_msm_atomic_commit_tail_start(async, crtc_mask);
> =20
> +	msm_atomic_bias_self_refresh(state);
> +
>  	kms->funcs->enable_commit(kms);

[Severity: Medium]
Should msm inject synthetic samples via
drm_self_refresh_helper_update_avg_times() instead of enforcing a minimum
delay in the core self-refresh helper?

drm_self_refresh_helper_update_avg_times() is documented to be called once =
by
commit_tail() after atomic_commit_tail() with the measured commit duration.
Calling it again with a fixed bias couples msm to the core helper's private
EWMA math and distorts the delay calculation:

With weight_rcp =3D 4, feeding bias followed by real duration T makes each =
EWMA
converge to (3/7)*bias + (4/7)*T.  This reduces the weight of real commit
times and actively shortens the entry delay when real commits (such as under
GPU fence contention) exceed bias.

When a fast transition finishes in under 1 ms, commit_tail() skips its samp=
le
(commit_time_ms =3D=3D 0) while msm_atomic_bias_self_refresh() still injects
bias, unexpectedly inflating the entry delay by ~340 ms.

Because msm_atomic_bias_self_refresh() runs at the start of
msm_atomic_commit_tail(), a concurrent nonblocking commit can also observe
the spiked EWMA before commit_tail() adds the real sample, and setting
psr_entry_bias_ms to 0 leaves prior samples decaying in the averages.

Enforcing a minimum entry-delay floor in
drm_self_refresh_helper_alter_state() avoids corrupting the measured averag=
es
and handles all of these cases cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208184438.3580=
083-1-ramonjesusmiranda@gmail.com?part=3D2
