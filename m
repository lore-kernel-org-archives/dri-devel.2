Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA913606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9dWgW9x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFE1E10E5E9;
	Mon,  7 Dec 2026 17:06:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B135210E5E9
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:06:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96A6B43723;
 Mon,  7 Dec 2026 17:06:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6D11F00A11;
 Mon,  7 Dec 2026 17:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663188;
 bh=EI7F/TI+TDrjzLmO9VPzx9DADepa3A1tOKyK7T8ewmM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a9dWgW9x0x5kGHFyVN1JmtiLaAVgI5sui9mreuqUHGFjJ8jJ4oJOHwixwYccI1eo0
 weSBr+QwC2ov3rhARwQw6YlaMiy+imMXNusM2+lXWgTdl0vTxTDMFopS/XRRCzPPH6
 9JIPfbHWzLIVvx0TTm1Wln2pewlImE/HQGRmYnZbDlN5XyL3T3OexN6narMWebtm4V
 AYbviH5v/hAT+rY4u8zZKcPQTX5hy7RAmOvJ/V4dZ8BVefrrWlGdDfCEor5ofh33Wz
 X3XQPIFReEAR60OfXrEWwWxpsFst7ytYxxMh64PtqqGEx2Ea39P0cTuQQS0jo0Jj+/
 BcB+m6yb2ULlQ==
Message-ID: <sashiko-outbox-254546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] drm/bridge: analogix_dp: Make the platform
 power_off callback return void
To: "Nikita Zhandarovich" <n.zhandarovich@fintech.ru>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207154227.574409-4-n.zhandarovich@fintech.ru>
References: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
 <20261207154227.574409-4-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:06:28 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/bridge: analogix_dp: power_off void change breaks exynos_dp
  build
--

commit 7fa6f7140e6e078c74e73ed2499ac3f0ae8fe5cf
Author: Nikita Zhandarovich <n.zhandarovich@fintech.ru>

drm/bridge: analogix_dp: Make the platform power_off callback return void

This commit changes struct analogix_dp_plat_data.power_off and
rockchip_dp_powerdown() to return void since the Analogix DP core ignores
the callback's return value.

Link: https://lore.kernel.org/all/ef8e2289-4118-4437-9822-d5d141021cc9@rock=
-chips.com/

[ ... ]

> diff --git a/include/drm/bridge/analogix_dp.h b/include/drm/bridge/analog=
ix_dp.h
> index 6033137b651e8..1ddc51d76b163 100644
> --- a/include/drm/bridge/analogix_dp.h
> +++ b/include/drm/bridge/analogix_dp.h
> @@ -41,7 +41,7 @@ struct analogix_dp_plat_data {
>  	const struct component_ops *ops;
> =20
>  	int (*power_on)(struct analogix_dp_plat_data *);
> -	int (*power_off)(struct analogix_dp_plat_data *);
> +	void (*power_off)(struct analogix_dp_plat_data *);
>  };

[Severity: High]
Does this break the build when CONFIG_DRM_EXYNOS_DP is enabled?

In drivers/gpu/drm/exynos/exynos_dp.c, exynos_dp_poweroff() still returns
int and exynos_dp_probe() assigns it to dp->plat_data.power_off, failing
with an incompatible function pointer type error.

Updating exynos_dp_poweroff() here as well would keep the build and git
bisect working without waiting on the external Exynos series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207154227.5744=
09-1-n.zhandarovich@fintech.ru?part=3D3
