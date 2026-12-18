Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E609606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTrWoD0t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 058C710EB91;
	Fri, 18 Dec 2026 23:32:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69B0510EB91
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:32:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52F6741714;
 Fri, 18 Dec 2026 23:32:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C9B1F000DD;
 Fri, 18 Dec 2026 23:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636745;
 bh=UPBSAJWklMuNK5kX/ErOdxlfBb7Rj4IaQTKPaX3tinI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CTrWoD0tdpNJlU7tLbOCmRKCw93yH4fhiOI2oUS+QKqCf8BjgWnjfjXsJCFPTturk
 /M6no2Hgr8/JKSiok0d3Ljx9TMqi7Ge+wfUEf6QXFxaXeCSaRvqAIAWR8PqUbbov/b
 UR8cA02QfTzeXereLNBVHjbfdZQNDidCvwSJG6xnsVkgzfrjwPusvLoPP847bpb1YM
 urTZtrR6z9FIQzfk9M3kieiEdTXwhmvj1FZKReWL8L04iPugqPvtG4hT/51U5CupYx
 fG1p2ThjqMmiDdJxeHlgU9CcWUcMnsHQ0hEZZCCUsMVFsSmq3OZC55l0WdmyXwxGwk
 YMZ2/Xh6NGP7Q==
Message-ID: <sashiko-outbox-278797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 44/70] pmdomain: qcom: cpr3-cpu: add MSM8996Pro support
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-44-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-44-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:32:24 +0000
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
- [Medium] pmdomain: qcom: leaked bypass_count in cpr3_cpu_ldo_init()
  error paths
--

commit a452803fd0d0cea066c653d610a952d6d51000b0
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-cpu: add MSM8996Pro support

This commit adds MSM8996Pro support to the Qualcomm CPU CPR3 driver,
including the Pro corner and fuse adjustment tables, fused voltage
offsets for the CPU bus fabric, and hardware clock recalibration delay
programming.

> diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr=
3-cpu.c
> index af7799d58047f..f27b66e925e4e 100644
> --- a/drivers/pmdomain/qcom/cpr3-cpu.c
> +++ b/drivers/pmdomain/qcom/cpr3-cpu.c

[ ... ]

> @@ -1979,8 +2070,227 @@ static const struct cpr3_cpu_desc msm8996_cpu_des=
c =3D {

[ ... ]

> +static const struct cpr3_cpu_domain_desc msm8996pro_cpu_domains[] =3D {
> +	/* Power cluster */
> +	{
> +		.thread =3D 0,

[ ... ]

> +		.ldo_supply =3D "pwrcl-ldo",
> +		.ldo_min_headroom_uV =3D 80000,
> +		.cluster =3D 0,
> +		.mem_acc_mask =3D GENMASK(1, 0),
> +		.mem_acc_low =3D 2,
> +	},
> +	/* Performance cluster */
> +	{
> +		.thread =3D 1,

[ ... ]

> +		.ldo_supply =3D "perfcl-ldo",
> +		.ldo_min_headroom_uV =3D 130000,
> +		.cluster =3D 1,
> +		.mem_acc_mask =3D GENMASK(3, 2),
> +		.mem_acc_low =3D 2 << 2,
> +	},

[Severity: Medium]
Can cpr3_cpu_ldo_init() (added in commit "pmdomain: qcom: cpr3-cpu: run the
CPU clusters from their LDOs") leak rdev->bypass_count on the cluster LDO
regulators when probe fails or defers?

If devm_regulator_get_optional() returns -EPROBE_DEFER for perfcl-ldo after
pwrcl-ldo has already called regulator_allow_bypass(ldo, true), neither
cpr3_cpu_ldo_init() nor cpr3_cpu_ldo_remove() calls
regulator_allow_bypass(ldo, false) before devres releases the regulator.

destroy_regulator() in drivers/regulator/core.c decrements rdev->open_count
without decrementing rdev->bypass_count when regulator->bypass is still set,
so on a later successful probe rdev->bypass_count becomes 2 while
rdev->open_count is 1.

When cpr3_cpu_ldo_enter() later calls regulator_allow_bypass(dom->ldo, fals=
e),
rdev->bypass_count drops to 1 (matching rdev->open_count), so
kryo_ldo_set_bypass() is skipped while returning 0.  The driver then sets
dom->ldo_on =3D true and updates APCC_MEM_ACC while the cluster stays in BH=
S.

Calling regulator_allow_bypass(ldo, false) on the error paths in
cpr3_cpu_ldo_init() and in cpr3_cpu_ldo_remove() (or via a devm action)
would keep rdev->bypass_count balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D44
