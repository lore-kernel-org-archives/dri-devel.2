Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D688D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuHHOhmU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CDD51139D8;
	Fri, 18 Dec 2026 18:40:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 238C31139DB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:39:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8211562697;
 Fri, 18 Dec 2026 18:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265791F000D9;
 Fri, 18 Dec 2026 18:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619194;
 bh=EnLB6pr1lDPBJdvrfQQ5F2Cn2qPWBP22G/DPuq3o07M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XuHHOhmUgNEzM8YVuAI2CpOFl37Zb+OJRtTKhCYvfb+P0QIvtgHYvSH0Q+IXdMQeb
 K/OAKS2kT+GcTom7NFbdsZnvZGCQLV95V9Gem1iRCT9S5J3cQxj8uaASVfPHvH8Rho
 fV6DOL+P/6UVSLRGEi1qFBFWoyMqTQcMt3UjfVFa3f8+X/dGsL7WRXRqmMEAL9enGa
 5D3ecGzbnQvWbaAHdzKv4ReBEYl7XAyPjMTP87+9hw/xJh6UoJGQ1IDrTKq18/ZPxm
 P3xektWWoJM0pXEw9h4Wkx4HBY6zg8gnn6fdGqm4rCDYPDMpJx6qZzSrodsEqmPaWe
 9pBnSUQohU0ZA==
Message-ID: <sashiko-outbox-278412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:39:53 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/blend: DRM_ROTATION_FMT_ARGS breaks DRM_*_ARG naming
  convention
- [Low] drm/blend: new kernel-doc in drm_blend.h not wired into
  Documentation
--

commit dc5b30a2b5d5e1a9d0cacadc085331ccb2b666ca
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/blend: Get a rotation name from its bitfield

This commit adds the DRM_ROTATION_FMT and DRM_ROTATION_FMT_ARGS printf
helper macros to include/drm/drm_blend.h for formatting rotation bitmasks.

> diff --git a/include/drm/drm_blend.h b/include/drm/drm_blend.h
> index bebbb77a8f214..f000b10a16e70 100644
> --- a/include/drm/drm_blend.h
> +++ b/include/drm/drm_blend.h
> @@ -43,6 +43,40 @@ static inline bool drm_rotation_90_or_270(unsigned int=
 rotation)
> =20
>  #define DRM_BLEND_ALPHA_OPAQUE		0xffff
> =20
> +/**
> + * DRM_ROTATION_FMT - printf format string describing a rotation bitmask

[Severity: Low]
Should include/drm/drm_blend.h be wired into Documentation/gpu/drm-kms.rst?
This adds the first kernel-doc blocks to the header, but Plane Composition
Functions Reference only includes drivers/gpu/drm/drm_blend.c, so htmldocs
will neither render nor validate these comments.

[ ... ]

> +#define DRM_ROTATION_FMT_ARGS(rot) \

[Severity: Low]
Should this macro be named DRM_ROTATION_ARG to match the other DRM printf
helpers?  The existing pairs in include/drm/ (DRM_MODE_FMT/DRM_MODE_ARG,
DRM_RECT_FMT/DRM_RECT_ARG, and DRM_RECT_FP_FMT/DRM_RECT_FP_ARG) all use
the DRM_*_ARG suffix without repeating _FMT_.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D4
