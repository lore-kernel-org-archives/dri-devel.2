Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6B7606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rse/4OVC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A245710EDE2;
	Mon, 21 Dec 2026 16:46:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C236D10F79D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:46:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9325743A23;
 Mon, 21 Dec 2026 16:46:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 651261F000DA;
 Mon, 21 Dec 2026 16:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797871613;
 bh=XfqDVnVgPTDXOQ/Otmpeji6rVJ2RaMB16feEq2lLeds=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Rse/4OVCv7wqIysG2lWAnApGikfWFagXkU2HXKwRhGSndjls4+aIFsb3EayYqKpdp
 M90+fFAl55j0SJPPhvgFRO5w+m89FqlNTyIgpZMphBnlT8efY0Hk4DhKoQYFAvJ/eZ
 y9svHbcgCRoeb8jkoxoaavxsm5CjIk+bMomxz8GjwDJ6Be1NHIJ1q/aWKBh3B1Ln7i
 Mersv1gGPZCRk+WabkPOjRfeb8gXVzA6QtzXxPcDj+j5a2Qe0FrIEROc4jXXj0xXTe
 WtnGn8592JvdyGyWH79bZKQVebxhmV4vPl5ESAl/9nIjov0BeKnkwvuqL8etUDwlKw
 t6/aIPUe81F+w==
Message-ID: <sashiko-outbox-281951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/exynos: fimd: Fix runtime PM usage counter
 underflow
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221163800.14863-2-s921975628@gmail.com>
References: <20261221163800.14863-1-s921975628@gmail.com>
 <20261221163800.14863-2-s921975628@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 16:46:53 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/exynos: fimd_atomic_flush() drops event after resume
  failure
--

commit 6a6313e5c718ba65264894584e3120bc49e893de
Author: Yiwei Lin <s921975628@gmail.com>

drm/exynos: fimd: Fix runtime PM usage counter underflow

This commit moves clearing ctx->suspended in fimd_atomic_enable() after
pm_runtime_resume_and_get() succeeds so that a failed resume does not
leave the device marked active.

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/e=
xynos/exynos_drm_fimd.c
> index 60af868ac2141..a1118a501f1af 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> @@ -945,13 +945,13 @@ static void fimd_atomic_enable(struct exynos_drm_cr=
tc *crtc)
>  	if (!ctx->suspended)
>  		return;
> =20
> -	ctx->suspended =3D false;
> -
>  	if (pm_runtime_resume_and_get(ctx->dev) < 0) {
>  		dev_warn(ctx->dev, "failed to enable FIMD device.\n");
>  		return;
>  	}
> =20
> +	ctx->suspended =3D false;

[Severity: Medium]
Does leaving ctx->suspended set here cause fimd_atomic_flush() to drop
crtc->base.state->event?

During an atomic commit enabling a CRTC, drm_atomic_helper_commit_tail_rpm()
runs fimd_atomic_enable() and then calls fimd_atomic_flush() through
drm_atomic_helper_commit_planes().  If pm_runtime_resume_and_get() fails,
ctx->suspended remains true and fimd_atomic_flush() returns early:

drivers/gpu/drm/exynos/exynos_drm_fimd.c:fimd_atomic_flush() {
	if (ctx->suspended)
		return;
...
	exynos_crtc_handle_event(crtc);
}

Because the event is never consumed, drm_atomic_helper_commit_hw_done() hits
WARN_ON(new_crtc_state->event) and commit->flip_done is never completed,
causing subsequent nonblocking commits to fail with -EBUSY.

When ctx->suspended is true, fimd_atomic_flush() could send
crtc->base.state->event via drm_crtc_send_vblank_event() under
crtc->base.dev->event_lock, as exynos_drm_crtc_atomic_disable() does, since
exynos_crtc_handle_event() fails on fimd_enable_vblank() while suspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221163800.1486=
3-1-s921975628@gmail.com?part=3D1
