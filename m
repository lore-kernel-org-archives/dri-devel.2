Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A52A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlYX+2Q+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9FB210E335;
	Tue, 15 Dec 2026 06:56:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9BCE10E335
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:56:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 867E061195;
 Tue, 15 Dec 2026 06:56:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8511F01564;
 Tue, 15 Dec 2026 06:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797317782;
 bh=Nw7ieg3UHDX/9Rensn17eza+lnBK6RVL3VIeEdpLQtE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hlYX+2Q+9dD53y9gm3hn8nwsPolAJW+6Fe/oUq/7tcZqaDmerE19iHlAmcWie3vw3
 mko/KVBpUdCC1g4fGZzi5g/DqeQETylgC0cBGg5F+PP8XI3vB5r1IwyndCf9id2YF/
 EX32M9dU57xmrlXUxTW1+b3WaiQIdVu7SrC3AekC+uvYZSu43KP6OZl1ZgqVeXciOo
 6EN9ZqSTxGHUxMrN5Lq6jQw+enysWFS9sFdXgHeMZdaeH/lzPiuJYrH/Y6bFvamXwP
 e7uT2ysm9FGBW3pWi0Tlnni5sGftCgaet+vHGXFKKFICnKgGlbtOvHHDBxfZU+R1SZ
 P+m8bsZwj4hqQ==
Message-ID: <sashiko-outbox-270092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/drm_crtc: Skip the grace period for CRTCs that
 never created a fence
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-feat-drm-crtc-cleanup-gp-v1-1-8eac50a5c4a5@linux.dev>
References: <20261215-feat-drm-crtc-cleanup-gp-v1-1-8eac50a5c4a5@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:56:21 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/drm_crtc: 32-bit fence_seqno wraparound skips
  synchronize_rcu()
- [Low] drm/drm_crtc: stale drm_crtc_cleanup() kerneldoc for conditional
  RCU wait
--

commit d01159188f0cf75c808265f34f8941e71e6a4f4d
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

drm/drm_crtc: Skip the grace period for CRTCs that never created a fence

This commit makes the synchronize_rcu() call in drm_crtc_cleanup()
conditional on crtc->fence_seqno being non-zero so CRTCs that never
created an out-fence skip the RCU grace period during teardown.

> diff --git a/drivers/gpu/drm/drm_crtc.c b/drivers/gpu/drm/drm_crtc.c
> index 5295ec122e0d1..cc3b2b9b3ecd8 100644
> --- a/drivers/gpu/drm/drm_crtc.c
> +++ b/drivers/gpu/drm/drm_crtc.c
> @@ -503,9 +503,10 @@ void drm_crtc_cleanup(struct drm_crtc *crtc)
> =20
>  	/* Ensure our dma_fence_ops remain valid for an RCU grace period after
>  	 * the fence is signaled. This is necessary because our dma_fence_ops
> -	 * dereference crtc->dev.
> +	 * dereference crtc->dev. Skip the wait if no fence was ever created.
>  	 */
> -	synchronize_rcu();
> +	if (crtc->fence_seqno)
> +		synchronize_rcu();

[Severity: Medium]
Can crtc->fence_seqno wrap back to 0 on 32-bit architectures and skip
synchronize_rcu() while a live fence exists?

fence_seqno is an unsigned long incremented by drm_crtc_create_fence().
prepare_signaling() calls it on DRM_IOCTL_MODE_ATOMIC with OUT_FENCE_PTR
without rolling back on error, so a DRM master can wrap a 32-bit counter
to 0 without waiting for vblanks.

If drm_crtc_cleanup() runs while fence_seqno is 0, it skips
synchronize_rcu() and zeroes crtc.  A concurrent RCU reader in
sync_fill_fence_info() calling drm_crtc_fence_get_driver_name() can then
dereference a zeroed or freed crtc->dev->driver->name.

Tracking fence creation with a sticky boolean flag or widening
fence_seqno to u64 would avoid skipping the grace period on wraparound.

[Severity: Low]
Should the kerneldoc comment above drm_crtc_cleanup() also be updated?
It still states that the function removes the CRTC "after first waiting
an RCU grace period", which now contradicts the conditional wait here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-feat-drm-c=
rtc-cleanup-gp-v1-1-8eac50a5c4a5@linux.dev?part=3D1
