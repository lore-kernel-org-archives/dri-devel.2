Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A4F606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6JPmOAp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D27BA10FC9D;
	Tue, 22 Dec 2026 21:31:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FDE210FCA2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:31:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0A8B141460;
 Tue, 22 Dec 2026 21:31:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13041F000D9;
 Tue, 22 Dec 2026 21:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797975083;
 bh=WqsEwCx5PCen+OxDiqtfV0VbNOlHxbefkdJV1X9tDbM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=O6JPmOApd1SgvoX5usY2PKc5AcFEhAFrd/GmRkSNkoPJz0HPZfyfCwf7eFd1jUxjX
 mAYDkIesppWoeEi/heO1TlXtkx3/rzWROX18oGIih3hNKchJssOoDbcN3MibdSLWHx
 XsbzuTZqoUPc3KM6yjvCg1qid7Us0Yy6JbQqI3GZvAyuNnPzC7/L+rtRe8wmS0CsYZ
 2rsy7Dor3sPgJ3Ej8ZE9bh505qZ4+C+H5vD/IfuSxQtxc4VDCg+2JNT4w7IpKasMJk
 sZe33jOpSE2fJH24OZsxOFWDy5k4UCEMTCI7xhvs1EPM3t7yy02xF7KPld9IMWrUE1
 NPP82ybZqqMQw==
Message-ID: <sashiko-outbox-285046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/gma500: read the display power island port on
 Oak Trail
To: "Alexander Kamanin" <alex@kmn.io>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222212100.3012608-2-alex@kmn.io>
References: <20261222212100.3012608-1-alex@kmn.io>
 <20261222212100.3012608-2-alex@kmn.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:31:22 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/gma500: oaktrail_power_down() overwrites PSB_PM_SSC
  without RMW
--

commit 76f2ba1c76f0199b03e55358abeabdfa03dae3ba
Author: Alexander Kamanin <alex@kmn.io>

drm/gma500: read the display power island port on Oak Trail

This commit adds oaktrail_init_pm() to read dev_priv->ospm_base from the
PUnit on Oak Trail and skips power-island I/O when no port base is present.

> diff --git a/drivers/gpu/drm/gma500/oaktrail_device.c b/drivers/gpu/drm/g=
ma500/oaktrail_device.c
> index 2531959d3d770..5e224a23c736f 100644
> --- a/drivers/gpu/drm/gma500/oaktrail_device.c
> +++ b/drivers/gpu/drm/gma500/oaktrail_device.c

[ ... ]

> @@ -353,6 +377,9 @@ static int oaktrail_power_down(struct drm_device *dev)
>  	u32 pwr_mask ;
>  	u32 pwr_sts;
> =20
> +	if (!dev_priv->ospm_base)
> +		return 0;
> +
>  	pwr_mask =3D PSB_PWRGT_DISPLAY_MASK;
>  	outl(pwr_mask, dev_priv->ospm_base + PSB_PM_SSC);

[Severity: Medium]
Now that dev_priv->ospm_base points at the real PUnit register block, does
this outl() clobber the other power-island bits in PSB_PM_SSC?

PSB_PM_SSC holds 2-bit power-gating controls for multiple North Complex
islands, with 00 meaning powered on (D0) and PSB_PWRGT_DISPLAY_MASK only
covering bits [3:2].  Writing bare pwr_mask clears the remaining 30 bits
on every suspend, powering on any other power-gated islands.

oaktrail_power_up() already does a read-modify-write on PSB_PM_SSC;
oaktrail_power_down() should likewise read PSB_PM_SSC with inl(), set
pwr_mask, and write the updated value back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222212100.3012=
608-1-alex@kmn.io?part=3D1
