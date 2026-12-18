Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26339606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfrYTkjB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8689410F228;
	Fri, 18 Dec 2026 15:35:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89D4510F228
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:35:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3ED28459C6;
 Fri, 18 Dec 2026 15:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3103C1F000DD;
 Fri, 18 Dec 2026 15:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608103;
 bh=tUpPNvebQvRxKSP9w3kZpkIWBPPr8I2TkSKew7VeJpE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JfrYTkjBYbaT0SokRKk2xCZ1lpDjrTQTU5L7ROJFigVYhPbxLMEkz9EhkQ/2k/epb
 SfPktAxzWKxbHN9orZfp1aTMwK6fNhyd09aGL7Ac3lR/oQ0kEb4rSBJCaqUNyi9Bgo
 gnzxs/pFENpvs8pG9sSUWUGKD4uLLg3iNaaiKO2W9vZ2wu03eMGcwyM+r0g3hnNwUG
 5jM8heeywLMzHsdeggsKoUeMIR7jtzNds6WcvkmqDJPJzVrU3T2uymDBWwN4QIqcYt
 uG2kqvyXhGMJhbz6muhgVoObNPc8brT0uV9YVntHzgTnb6gvaQWf2+2B8OF3nGIZkm
 Xa8s1uAunaoOA==
Message-ID: <sashiko-outbox-278047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/exynos: Remove conflicting framebuffers before
 registering
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-exynos-aperture-remove-v1-1-f8a2977016e8@gmail.com>
References: <20261218-drm-exynos-aperture-remove-v1-1-f8a2977016e8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:35:00 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/exynos: aperture removal tears down sysfb without physical
  CRTC
--

commit c0834b13f6652770b548117cdd8ed8d3a452dc74
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

drm/exynos: Remove conflicting framebuffers before registering

This commit adds an aperture_remove_all_conflicting_devices() call in
exynos_drm_bind() before registering the DRM device so that firmware
framebuffers are removed.

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_drv.c
> index 712e5ac86f504..9b90b6c93dc15 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_drv.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.c

[ ... ]

> @@ -284,6 +285,10 @@ static int exynos_drm_bind(struct device *dev)
>  	/* init kms poll for handling hpd */
>  	drm_kms_helper_poll_init(drm);
> =20
> +	ret =3D aperture_remove_all_conflicting_devices(exynos_drm_driver.name);
> +	if (ret)
> +		goto err_cleanup_poll;

[Severity: High]
Can this tear down the active firmware framebuffer when no physical Exynos
display CRTC is bound?

exynos_drm_init() unconditionally registers virtual platform devices
(including exynos-drm-vidi when CONFIG_DRM_EXYNOS_VIDI is enabled), and
exynos_drm_drivers[] also binds non-display accelerators such as G2D and GSC
through exynos_drm_bind().

On a multiplatform kernel with CONFIG_DRM_EXYNOS_VIDI enabled, or an Exynos
board where only accelerators bind, exynos_drm_bind() runs without any
physical display hardware and unregisters the active simpledrm or efidrm
framebuffer, leaving the system without display output.

Because vidi_bind() creates a virtual EXYNOS_DISPLAY_TYPE_VIDI CRTC, checki=
ng
drm->mode_config.num_crtc > 0 is not enough; this should only remove
conflicting devices when at least one physical CRTC (EXYNOS_DISPLAY_TYPE_LCD
or EXYNOS_DISPLAY_TYPE_HDMI) has been registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-exynos=
-aperture-remove-v1-1-f8a2977016e8@gmail.com?part=3D1
