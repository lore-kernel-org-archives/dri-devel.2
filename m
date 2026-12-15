Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F55C606A32F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DV5j+Q1J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00DAC10FF35;
	Tue, 15 Dec 2026 13:44:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E588F10FF33
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:44:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CF029430A3;
 Tue, 15 Dec 2026 13:44:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A7B1F00936;
 Tue, 15 Dec 2026 13:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342271;
 bh=gzxmu6Z1WOxmF3G4BcPSzuFO9CaQ1wBtvr5fgFgtsPE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DV5j+Q1JFTJoJk/bo8OZEj7exnK41pMLYvGH9s7r4wq3wfJ0t/9Lc1DS7TCxa7XJl
 z+0AXt+3uHa26ULVFIXixReqBUJN+/ns/RcsxQc3c+5NIFCdNLwo2irJ+J8Afhe0HX
 OD2b/phO0MdjIQ+INEDH6M0Isjmv7kf23KNTIqRkNIsg4gvy4HgdSWr8MuHxwyVqGi
 tBS0FHgb1aiHvvU8Y59OLcDTuUxJ18Tx5bMNiFUuwo2uY2PyqkyYUnYlV/DV98uTGD
 LOxHtnp1zPjx+oajrpgDnlo9GMqNA7ZfTGfBYILCMqXZVa6IK6lfSregdRXmkggF3p
 L0rNiUQ98XA4A==
Message-ID: <sashiko-outbox-270711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:44:31 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/a6xx: a6xx_gmu_pdev_bind() ignores
  a6xx_gmu_pwrlevels_probe() error
--

commit 8d6bc94cf419429128e55674c4cf4f5cc6109245
Author: Akhil P Oommen <akhilpo@oss.qualcomm.com>

drm/msm/a6xx: Reject malformed GBX RPMH tables

This commit changes a6xx_gmu_rpmh_dep_votes_init() to skip BX voting only
when reading gbx.lvl returns -ENODEV, logging and returning any other
error.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index 48f61b62b58a1..8680265581121 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -1846,8 +1846,11 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct dev=
ice *dev, u32 *votes,
>  	 * are needed as well.
>  	 */
>  	gbx =3D a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
> -	if (IS_ERR(gbx)) {
> +	if (gbx =3D=3D ERR_PTR(-ENODEV)) {
>  		gbx =3D NULL;
> +	} else if (IS_ERR(gbx)) {
> +		dev_err(dev, "Failed to read gbx.lvl: %pe\n", gbx);
> +		return PTR_ERR(gbx);

[Severity: Medium]
Does a6xx_gmu_pdev_bind() discard this error and leave gmu->dep_arc_votes[]
zeroed?

The error propagates through a6xx_gmu_rpmh_votes_init() ->
a6xx_gmu_pwrlevels_probe(), but a6xx_gmu_pdev_bind() ignores the return
value of a6xx_gmu_pwrlevels_probe() and continues GMU setup.

Because this returns before setting votes[0] and the MX dependency votes,
gmu->dep_arc_votes[] stays all-zero and a8xx_hfi_send_perf_table() sends
those zeroed entries to the GMU firmware, risking invalid MX/BX votes or
GPU hangs.

Checking the return value of a6xx_gmu_pwrlevels_probe() in
a6xx_gmu_pdev_bind() and jumping to detach_gxpd on failure would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D4
