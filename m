Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190F7606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQRqks9D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AC1C10E7B3;
	Fri, 18 Dec 2026 19:06:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95D7E10E7B3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:05:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6176D44227;
 Fri, 18 Dec 2026 19:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB421F00ACA;
 Fri, 18 Dec 2026 19:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620754;
 bh=OL5biPHAWZTkG6sBbHmY1qN+U9cMmn6dswjJAkyznk0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iQRqks9Ds3GQJbp2BUhA2Y81qw0kBCgDFDLlJwVHk3mcIexnThiQYhdMeaa4f3UZ7
 Ekm3zJPOwvtmyTWev46lF3O6CcnHneScQFdyPjF9uJK3D3Igp5SMocFViPf1Qn3bQW
 CBkBSKJPO3Xg8vU9LsK9afTvM0RG/PHddyV6tA8jE0pPpbgFJhxtVecBzH1rE+2YFD
 jyIM2783fdFHBs4ojwV10647Umdfsd73Vl/dyLHXOoDJf+EZ/Zg2OtenWtBTBf8+iL
 wNP6/H6nMwssbWL2V6GSlHaduFWDHwvInuu7vNiMzzYhWGrbz3Q5Mgoe0OPtYyTPWr
 G03m4PgJVZAPQ==
Message-ID: <sashiko-outbox-278473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 21/42] drm/vkms: Introduce config for plane color range
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:05:53 +0000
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
- [Low] drm/vkms: vkms_config_test_default_config() omits default color
  range checks
--

commit b23a4fc63a03e14d64874b3be73f4d345b2959d1
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for plane color range

This commit adds per-plane configuration for supported and default YCbCr
color ranges in vkms_config, validates them alongside color encodings,
uses them when creating plane color properties, and adds KUnit tests.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 931ddf5009078..c007b99a64215 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -532,6 +568,9 @@ struct vkms_config_plane __must_check *vkms_config_cr=
eate_plane(struct vkms_conf
>  							BIT(DRM_COLOR_YCBCR_BT709) |
>  							BIT(DRM_COLOR_YCBCR_BT2020));
>  	vkms_config_plane_set_default_color_encoding(plane_cfg, DRM_COLOR_YCBCR=
_BT601);
> +	vkms_config_plane_set_supported_color_ranges(plane_cfg, BIT(DRM_COLOR_Y=
CBCR_LIMITED_RANGE) |
> +								BIT(DRM_COLOR_YCBCR_FULL_RANGE));
> +	vkms_config_plane_set_default_color_range(plane_cfg, DRM_COLOR_YCBCR_FU=
LL_RANGE);
> =20
>  	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);

[Severity: Low]
Should vkms_config_test_default_config() in
drivers/gpu/drm/vkms/tests/vkms_config_test.c also verify these default
color range values?

It checks the default rotations and color encodings set in
vkms_config_create_plane(), and vkms_config_test_valid_plane_color_range()
overwrites both color range fields before checking them, leaving the
default initialization untested by KUnit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D21
