Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD79606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acoWJzgu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A39A10E0D3;
	Thu, 31 Dec 2026 08:50:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF2AB10E0D3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:50:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7123A41110;
 Thu, 31 Dec 2026 08:50:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A9A1F000DA;
 Thu, 31 Dec 2026 08:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798707011;
 bh=yReFm6VRDRWspmv/tKqegyeTpP3xvRxraGAziFtYEW8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=acoWJzguxWCxYZ00YsBQ2wP7oKw2V8xoK8iCQhx9d3WpwK/QLbaU3GM4ORCYvAz0w
 iTQ6r89bt3g8znQWu48CyPiUxytBM+sJDnm5nLBI2Q2l7Su17B7spDR2h95i+7DgEF
 +tyXYZ0KEyDmQ/8aXsU3Y1xchldsBPJ+epkIuRrJwyEFoO4rE6/aZ+XgU7ZJIfxOzr
 T8+IfqAS36kQ8to/94yiLC4DgQj+JJlfosumA7fPOv03ordW3+wGPTMpVIvRS7Xy+e
 Wlz8LXhPxLZJf2bjgK+OSFeAg0VyQKMaXFLRqZVrEeNoYwIm4ynQL1VtiuLo8hAEgv
 zFkm66DcAd3Aw==
Message-ID: <sashiko-outbox-293754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/vc4: Fail async page flips on drm_crtc_vblank_get()
 failure
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-vc4-async-vblank-failure-v1-1-db004ba696d9@gmail.com>
References: <20261231-vc4-async-vblank-failure-v1-1-db004ba696d9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 08:50:10 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vc4: missing Fixes trailer for commit ee7c10e10b63
--

commit cfa4daae23dacd82b027f91fe530bd451a8ba7bc
Author: Oarora Etimis <oaroraetimis@gmail.com>

> drm/vc4: Fail async page flips on drm_crtc_vblank_get() failure
>
> Add failure handling for drm_crtc_vblank_get() in the async page flip
> path, so a failed reference acquisition aborts the flip and cleans up.
>
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>

[Severity: Low]
This looks like a userspace-reachable bug fix rather than a theoretical
path.  drm_mode_page_flip_ioctl() only checks that plane->state->fb is
non-NULL, not crtc->state->active, and async flips in vc4_page_flip()
call vc4_async_page_flip_common() directly.

On a DPMS-off CRTC where drm_crtc_vblank_off() has disabled vblank,
drm_crtc_vblank_get() returns -EINVAL; without this fix, WARN_ON() fires
and vc4_async_page_flip_work() still executes an unmatched
drm_crtc_vblank_put(), corrupting the vblank refcount.

Should this include:

  Fixes: ee7c10e10b63 ("drm/vc4: Fix drm_vblank_put/get imbalance in page f=
lip path.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-vc4-async-=
vblank-failure-v1-1-db004ba696d9@gmail.com?part=3D1
