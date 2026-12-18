Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A027E606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfPMdBU+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14EA510E9E7;
	Fri, 18 Dec 2026 04:42:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE17810E9E7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:42:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF9A360102;
 Fri, 18 Dec 2026 04:42:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CAC1F000D9;
 Fri, 18 Dec 2026 04:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797568942;
 bh=26Wr0J/gtBi1I1rtcWtjA4AZ2yV5rYc9PrBtmoQRTYI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CfPMdBU+KWH4FKFv4nMSy9YzcXIEg2g3VQ41rngp2FLqBH8ScstGuVLFI8C7H7JL8
 UsauFTFmaieh3mqC4RF9mkKdPRVkwBKzxMTo2xb7dC1gdYy77pbdsHULnYtPsGPJFG
 TBmfyuEBHguTk2LZXotsIa43zb2A1Dlu0jk4o4IRDmY6FEnpaLRyZ3d1OXKZYeosVY
 nyU/T0Bjl8nY7uP04redhfNahj0CQwILDhcKYNbzkz/+eQso0Wqtjmch7iOfI6/+7P
 2wB2+5M/q/eIW2QMe784M3Fdoknkx/7pHHWD6GHZ/5lYzpxri6zCsaa3Z1pHx0dUob
 Fm9OQk3Lo+BTw==
Message-ID: <sashiko-outbox-276707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] drm/msm/mdss: reset all block resets described
 in DT
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>,
 dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218043240.1908744-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261218043240.1908744-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:42:21 +0000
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
- [Low] drm/msm/mdss: devm_reset_control_array_get() pins one-shot
  resets until unbind
--

commit 97d5613861f16980844b01f186c82c19826a36bc
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

drm/msm/mdss: reset all block resets described in DT

This commit switches msm_mdss_reset() from acquiring a single reset
control to devm_reset_control_array_get() so that all MDSS block resets
described in DT are asserted and deasserted together.

> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mds=
s.c
> index 8097e8f9144e4..99a0e5d17f41a 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -325,7 +325,7 @@ static int msm_mdss_reset(struct device *dev)
>  {
>  	struct reset_control *reset;
> =20
> -	reset =3D reset_control_get_optional_exclusive(dev, NULL);
> +	reset =3D devm_reset_control_array_get(dev, RESET_CONTROL_OPTIONAL_EXCL=
USIVE);
>  	if (!reset) {
>  		/* Optional reset not specified */
>  		return 0;
> @@ -342,8 +342,6 @@ static int msm_mdss_reset(struct device *dev)
>  	msleep(20);
>  	reset_control_deassert(reset);
> =20
> -	reset_control_put(reset);
> -
>  	return 0;
>  }

[Severity: Low]
Does switching to devm_reset_control_array_get() pin the one-shot reset
controls until device unbind?

msm_mdss_reset() only runs once during probe and never stores the reset
handle, so keeping it on devres retains the reset_control_array, per-reset
struct reset_control (including per-CPU SRCU state), controller references,
and exclusive reset ownership for the lifetime of the MDSS device.

Since reset_control_put() handles arrays directly, using
fwnode_reset_control_array_get(dev_fwnode(dev),
RESET_CONTROL_OPTIONAL_EXCLUSIVE) paired with reset_control_put(reset)
would keep the immediate-release behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218043240.1908=
744-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2
