Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653D7606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qgx9jZlF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFEA510F4EC;
	Mon,  7 Dec 2026 17:22:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F86810F4F3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:22:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 53D6E605F4;
 Mon,  7 Dec 2026 17:22:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3371F00936;
 Mon,  7 Dec 2026 17:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796664125;
 bh=jNSZ2iS1Pgn1V+57372NQolDGesku9iPUfuAPkJ7NJU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Qgx9jZlF0KPgKDAWXNIxHk578fy9gi8dtbmvleBg4165sUU3haHVKiHWVeqrK9N78
 fuuJ9zOXKaw1eNv70vfVlT4vzDy4TJoq99hO7fjInCinwXapkz6TB5pla7CbOZTwGz
 GGwTgbV4+Cw3LPGuo7kBtCLwoWCNC8gFVNsuoTnuALmOnylNxoXKx3ivjqo7wZElte
 WiMsUiEjOh8ux5x1YKgh0peLdoDqBzdi2QYy2FHGOpIIdxF7nG8EpsftjRJ2q0Z0+Z
 qZL0giBYKYDRIWo/fHHbl+TLoDT7+RV6cPVgvgpLtPaEai6EBhOjFaGOm4b+6zwbzp
 /YUAzgF96T6DQ==
Message-ID: <sashiko-outbox-254593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] drm/bridge: analogix_dp: Propagate errors from
 runtime resume
To: "Nikita Zhandarovich" <n.zhandarovich@fintech.ru>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207154227.574409-5-n.zhandarovich@fintech.ru>
References: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
 <20261207154227.574409-5-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:22:04 +0000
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
- [High] drm/bridge: analogix_dp: power_on() error check breaks Exynos
  DP AUX
--

commit 944b5b26b483aedf3bfcd8023548c832dd676090
Author: Nikita Zhandarovich <n.zhandarovich@fintech.ru>

drm/bridge: analogix_dp: Propagate errors from runtime resume

This commit checks the return values of dp->plat_data->power_on(),
phy_set_mode(), and phy_power_on() in analogix_dp_resume(), unwinding the
platform power callback and controller clock on failure before returning
the error.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 9d77c1d54a6d2..3326b51aaeb51 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -1538,15 +1538,30 @@ int analogix_dp_resume(struct analogix_dp_device =
*dp)
>  		return ret;
>  	}
> =20
> -	if (dp->plat_data->power_on)
> -		dp->plat_data->power_on(dp->plat_data);
> +	if (dp->plat_data->power_on) {
> +		ret =3D dp->plat_data->power_on(dp->plat_data);
> +		if (ret)
> +			goto err_disable_clk;
> +	}

[Severity: High]
Does propagating errors from dp->plat_data->power_on() break Exynos DP
AUX operations in this tree?

In drivers/gpu/drm/exynos/exynos_dp.c, exynos_dp_poweron() calls
exynos_dp_crtc_clock_enable(), which returns -EPERM when encoder->crtc
is NULL.  That is the normal state during exynos_dp_probe() ->
analogix_dp_finish_probe() -> devm_of_dp_aux_populate_bus().

Aborting analogix_dp_resume() skips PHY and controller initialization.
With commit "drm/bridge: analogix_dp: Check runtime resume before
accessing hardware", analogix_dpaux_transfer() then propagates -EPERM
and breaks AUX bus population and pre-modeset EDID reads.

Because the dependency on the external Exynos pipe-clock conversion is
only noted below the "---" separator, keeping the Fixes: tags in the
commit message also creates a silent regression trap for stable
backports that lack that prerequisite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207154227.5744=
09-1-n.zhandarovich@fintech.ru?part=3D4
