Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07F2606A682
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMDlomSQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5586610E230;
	Fri, 18 Dec 2026 12:49:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B707E10E230
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:49:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81035406FD;
 Fri, 18 Dec 2026 12:49:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076471F000D9;
 Fri, 18 Dec 2026 12:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797598170;
 bh=YL76mkGWThdEeJyaAf3kz0zRpaqOJau/W6q4tC9MnGY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XMDlomSQLnpf0Tm3SnUA4mYZaZ/TcWVrXz5BTH6alaAW46ylW2qNfqhWMF9E3BPLG
 8mj6mti/euMEsvrA2vvzqJZlFC/ExvX8l07TmOIWbJzF3ciY80dLt1iwe5kXzN2T1Y
 Q5KalxFtHZBwvyf21VrTtqCJ3f/eOvs6YZvO6/4fxjJ80V721tUCWZGpm8dY6lIz42
 3YhIgfhZnKthlhopcZrTu0oStjWA7+WlTGMTscJafrBHHRFNckCs+r/qjYwrv+amUh
 OCgxEUScm4uUB5TECBLA2guRuaQ+9gbPEzR/SD1tSXVhp/5pUETouj1LcviZeO+6ra
 1vSqBZZTT5bTA==
Message-ID: <sashiko-outbox-277668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
 <20261218-nord-drv-dt-v6-6-ee40272a9c80@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:49:29 +0000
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
- [Medium] drm/msm/dpu: intf_9 and intf_10 intr_underrun use INTR2
  instead of INTR
--

commit 8e1c78f79fe8c524e5d42657a960a878bbfb69b6
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dpu: Add support for DPU 12.1 on Nord

This commit adds the DPU 12.1 hardware catalog entry for the Qualcomm Nord
SoC and registers the qcom,nord-dpu compatible string in dpu_kms.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h b/driv=
ers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h
> new file mode 100644
> index 0000000000000..17dc873e959d9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h

[ ... ]

> +	}, {
> +		.name =3D "intf_9", .id =3D INTF_9,
> +		.base =3D 0x3d000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 5),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 6),
> +	}, {
> +		.name =3D "intf_10", .id =3D INTF_10,
> +		.base =3D 0x3e000, .len =3D 0x4bc,
> +		.type =3D INTF_DP,
> +		.controller_id =3D MSM_DP_CONTROLLER_1,
> +		.prog_fetch_lines_worst_case =3D 24,
> +		.intr_underrun =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR2, 2),
> +		.intr_vsync =3D DPU_IRQ_IDX(MDP_SSPP_TOP0_INTR, 3),
> +	},
> +};

[Severity: Medium]
As reported by Konrad Dybcio on v5 [1], should intr_underrun for intf_9 and
intf_10 use MDP_SSPP_TOP0_INTR instead of MDP_SSPP_TOP0_INTR2?

All other interfaces in nord_intf[] pair intr_underrun and intr_vsync on
adjacent bits of MDP_SSPP_TOP0_INTR.  With MDP_SSPP_TOP0_INTR2, enabling
intf_9 or intf_10 registers the underrun IRQ on the wrong bank, missing real
underruns and risking spurious underrun callbacks.

[1] https://lore.kernel.org/r/dfc66bd7-8ff5-4275-a7f0-b18c216c2849@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v6-0-ee40272a9c80@oss.qualcomm.com?part=3D6
