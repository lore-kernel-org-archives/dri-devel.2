Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E903606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOWqE/tk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF37D10EF2B;
	Thu, 31 Dec 2026 05:06:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18B6110EF2B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:06:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 20C8160239;
 Thu, 31 Dec 2026 05:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C3911F000DA;
 Thu, 31 Dec 2026 05:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798693601;
 bh=Nag+5QDkvs2IUj/f1kmCJWLZ4UH7+FROH4jMB4juqFo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iOWqE/tkV9F/zQzgDmZWuVTz05hpuiOzdLDtYi5M3c7xcV7zIz3JZCusAt3fQ6U3Q
 pusOJobw2PZ/IkxOisLmOqAjtWJd0s6ih9Q6UPy/Oxq8yodsrlKYnfc93+helqwKut
 fs84paJKPSOAQnKFjYkWYBh/F0bJzqczDPFlPjYnrV6/GhLdEpKv1iU+rSeTLwpPgO
 UHHyf8Wzlj0Ypjp6sGSc5uNW7BTAzfBVw0PAbx896uH9JKKWwamnbTk686979DeKv1
 zTtv81oS285hu3NBu3JbLY+eCd7m+wDhOJ56h/J9LFejvskitJTCJpdXgN6LBlj/EZ
 2UPMNiFLH9jvg==
Message-ID: <sashiko-outbox-293600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] arm64: dts: qcom: nord: Add Adreno a735 GPU and
 GMU nodes
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu-2-v1-7-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
 <20261231-nord-gpu-2-v1-7-e21650131973@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 05:06:41 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: nord: gpu_1 opp-peak-kBps never triggers
  a735 ACV perfmode
--

commit 97391758ad66eb8663684afae86675647c2c36b3
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU nodes

This commit adds the Adreno a735 GPU and GMU device tree nodes for Nord's
second GPU in nord.dtsi, along with its clocks, power domains, interconnect=
s,
and OPP tables in nord-embedded.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/nord-embedded.dtsi
> index e364af8780f7c..52a06594fed53 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -155,6 +155,109 @@ opp-1000000000 {
>  	};
>  };
[ ... ]
> +&gpu_1 {
> +	operating-points-v2 =3D <&gpu_opp_table_1>;
[ ... ]
> +		opp-849000000 {
> +			opp-hz =3D /bits/ 64 <849000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_NOM_L1>;
> +			opp-peak-kBps =3D <12450000>;
> +		};
> +
> +		opp-923000000 {
> +			opp-hz =3D /bits/ 64 <923000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_TURBO>;
> +			opp-peak-kBps =3D <12450000>;
> +		};
> +
> +		opp-1107000000 {
> +			opp-hz =3D /bits/ 64 <1107000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_TURBO_L1>;
> +			opp-peak-kBps =3D <12450000>;
> +		};
> +	};
> +};

[Severity: Medium]
Can gpu_opp_table_1 ever trigger ACV perfmode on Adreno a735?

In commit "drm/msm/adreno: Add support for Adreno a735 GPU", the a735
entry in a7xx_catalog.c sets ACV perfmode_bw to 16500000 (perfmode =3D
BIT(3)).  a6xx_gmu_rpmh_bw_votes_init() only enables perfmode on A7xx
when bw >=3D bcm->perfmode_bw, so ACV perfmode stays 0 for all corners.

Nord's primary GPU (a753) has the same 12450000 kBps cap in
gpu_opp_table_0 and sets ACV perfmode =3D BIT(2) and perfmode_bw =3D
10687500.  Should the a735 catalog entry match Nord's ACV settings, or
is gpu_opp_table_1 missing a 16500000 kBps tier?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu-2=
-v1-0-e21650131973@oss.qualcomm.com?part=3D7
