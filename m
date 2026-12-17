Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A562606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3u6qcsM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E7710E40A;
	Thu, 17 Dec 2026 10:24:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A4210E40A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:24:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E9DE41349;
 Thu, 17 Dec 2026 10:24:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16FAF1F01564;
 Thu, 17 Dec 2026 10:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503067;
 bh=elzteahM05RE+lSUPNe7j50rmpWTH1iBPBEyh12IMPo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z3u6qcsMl6NiSbKKqs+KYxCqFmYf0daT/WlKGwsxJyGo3Wv4iLizUCuUacGg5XOyT
 OWXqRkugikEuAsH4nph79mLhz1p5YcW/jp2EjGmewHe2OIrfyr3XZ8H1k5pQboMqKP
 xlgpKeWR/g1YsItkybBtNwqaUmCdmXX+OZiIXJYM+oiH2kT2/zeXdPeBZpSq8obGmq
 PQJd+7qMCaNbUI5gnhJQkRzVIinQzv8KqxmpZk/fcOQieZKWdjWv3YkbsG0t9KTEy8
 piTAoYyUzXtV2mwlCAwmNaQa4Ab6o9cRgpQvewxXrB/CuNuir8vS3JbGsT/01t8Kpn
 UMILtl8mlcLyw==
Message-ID: <sashiko-outbox-275046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:24:26 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] backlight: qcom-wled: wled5_setup() runs detection before
  reading brightness
--

commit 76cd0292bca366180a8587d6dccbde8bd87760f3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

backlight: qcom-wled: fix string detection brightness on WLED5

This commit switches wled_auto_string_detection() to use the per-version
wled_set_brightness() callback, moves wled5_mod_sync_toggle() into
wled5_set_brightness(), and stops clamping zero brightness to the 0.1% lower
limit on WLED5.

> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backligh=
t/qcom-wled.c
> index 6643ecc965769..27fe5203abcc9 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c

[ ... ]

> @@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *w=
led)
>  	}
> =20
>  	/* Restore brightness */
> -	rc =3D wled4_set_brightness(wled, wled->brightness);
> +	rc =3D wled->wled_set_brightness(wled, wled->brightness);
>  	if (rc < 0) {
>  		dev_err(wled->dev, "Failed to set brightness after auto detection rc=
=3D%d\n",
>  			rc);

[Severity: Medium]
Can this blank a bootloader-lit display on WLED5 when auto string detection
triggers at probe?

wled_probe() calls wled5_setup() -> wled_auto_detection_at_init() while
wled->brightness is still 0, before wled_read_brightness() runs.  If the
bootloader handed off a lit backlight and detection triggers during setup,
this call now writes 0 and latches it via wled5_mod_sync_toggle().

wled_read_brightness() then reads back 0 instead of the bootloader brightne=
ss,
leaving the screen dark until a later brightness update.  Previously,
wled4_set_brightness() wrote WLED4 offsets and never toggled the WLED5 mod
sync bit, so the bootloader brightness was left intact.

Calling wled_read_brightness() before wled5_setup() (and re-reading after
setup in case detection disables the module) would preserve it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sm8150-dis=
play-card-v3-0-19c16f1f2afe@oss.qualcomm.com?part=3D1
