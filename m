Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE98606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xz45ibdY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DE3110E369;
	Sun, 20 Dec 2026 13:49:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2813810E369
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:49:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B37661246;
 Sun, 20 Dec 2026 13:49:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64FC1F000D9;
 Sun, 20 Dec 2026 13:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774558;
 bh=MMLs4jPKsQsI0hNSdXjDkOuXkNdv8VVYiwV7WX7DRUk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xz45ibdYxyJXgx2jz1a/IDIJ5mvUZ+Q3Nw9pMOEEVK6Cel9b5QpMZwuXb/4KfgUqw
 pUPp+obX976cu44Nc8lN473DUmAbrwWF1Y8ry43MTpIFlGt+t1mYTX0NU+lLkfcGqr
 /EcCgf0xZNceUHvZoMzqi4+JkgHULcyyU45VwBi8RAuguduEvZaprjOHg/vG/lSm1A
 kZSvUl2UbLm1N76/xMWJNt6OyUXJ8C0mXSLb/qS2ydFmVQPrlFxzcmWvuTjCbl8HyR
 KTmLvXGaOOo0kWEjEpkZWi0cfVde8ET2QJ2bFKEZvJYkeShklsoIZWWPeix0RoLz+/
 S55KnkkGDkJ5g==
Message-ID: <sashiko-outbox-280388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/15] drm/msm: pass DP DSC capabilities from DPU to DP
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-7-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-7-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:49:18 +0000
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
- [High] drm/msm: _dpu_kms_initialize_displayport() publishes DSC caps
  on DPU < 7.0
--

commit 9fdf2119fea6ce704c5cec35f34212b1f45e5d23
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm: pass DP DSC capabilities from DPU to DP

This commit adds msm_dp_set_dsc_caps() and calls it from
_dpu_kms_initialize_displayport() so DPU can publish its DSC encoder count
and input-width limit to DP.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index f8175319c2db2..6a4e6fa0b1b16 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> @@ -686,6 +686,9 @@ static int _dpu_kms_initialize_displayport(struct drm=
_device *dev,
>  		}
> =20
>  		yuv_supported =3D !!dpu_kms->catalog->cdm;
> +		if (dpu_kms->catalog->dsc_count)
> +			msm_dp_set_dsc_caps(priv->kms->dp[i], dpu_kms->catalog->dsc_count,
> +					    DPU_MAX_DSC_ENCODER_WIDTH);

[Severity: High]
Should msm_dp_set_dsc_caps() also be gated on
dpu_kms->catalog->mdss_ver->core_major_ver >=3D 7?

In dpu_rm_init(), only DPU >=3D 7.0 initializes DSC 1.2 / DCE hardware via
dpu_hw_dsc_init_1_2(), while DPU < 7.0 uses the legacy DSC 1.1 driver via
dpu_hw_dsc_init().  Likewise, dpu_hw_intf_setup_timing_engine() only sets
INTF_CFG2_DCE_DATA_COMPRESS when core_major_ver >=3D 7.

Platforms such as SC8180X, SM8150, SM8250, and SM6350 have DPU < 7.0 with
non-zero dsc_count and wide-bus DP controllers.  Publishing DSC caps there
lets DP negotiate DSC 1.2 and two soft slices per hard encoder on a DP 1.4
DSC sink, which legacy DSC 1.1 hardware cannot configure.

Because msm_dp_display_build_mode() attempts DSC before falling back to a
lower uncompressed bpc, this causes blank or corrupted DP output on those
platforms, including modes that previously worked uncompressed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D7
