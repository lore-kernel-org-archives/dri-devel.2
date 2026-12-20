Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD5C606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZkEy0rc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C44810E245;
	Sun, 20 Dec 2026 13:48:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30DE510E245
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:48:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF0FF437EA;
 Sun, 20 Dec 2026 13:48:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAE21F000D9;
 Sun, 20 Dec 2026 13:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774497;
 bh=ol94yPX8ui84rOTN7qAK4S2WLpKmeTr0jHtvIhRdLFE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cZkEy0rcmy6C303nTriBImTGfT+06fa6DX5LmFI+b44XDc2ArnaeBWq9yP9ATTAjK
 BIGkoHJxNO2aPj64OsSrT9lwfRAepFm7ztaRHZsAGJzgo4Ziu8HAj2e56aVGY+VDUK
 nm7w4q3qJg3xCC0jlwgCJQLkKDeBFBNqu2dwzwMd9rB1o6Im/Ny0w38zNfY+LQpxIy
 XupZHAmWCNbP+1fZuKXCQeH2B3RumSrGy2xVfgfSDBWlM0Utjtsml9FaLYC4NLgvpM
 2hmSDa/LXMPsUi/RN1/r2PixSrzm2fXMUAsQznP0kEl/4AOKhIiDT2iQlYigsFs7yp
 v9W0bziNiQ+Ig==
Message-ID: <sashiko-outbox-280386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/15] drm/msm/dp: cache the sink DSC capability block
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-3-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-3-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:48:17 +0000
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
- [Low] drm/msm/dp: drm_dp_dpcd_read() skips AUX fallback in
  msm_dp_panel_read_dpcd()
--

commit 80bac843e90c9e8dc0f2f4375d52fa8226850046
Author: Kuogee Hsieh <quic_khsieh@quicinc.com>

drm/msm/dp: cache the sink DSC capability block

This commit adds a dsc_dpcd buffer to struct msm_dp_panel and reads the
DP_DSC_SUPPORT DPCD capability block into it on DP 1.4+ sinks during
msm_dp_panel_read_dpcd().

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/d=
p_panel.c
> index 9205a5a59ee98..bc8f12f8fb090 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.c
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.c
> @@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_pane=
l *msm_dp_panel)
> =20
>  	link =3D panel->link;
>  	link->vsc_sdp_supported =3D drm_dp_vsc_sdp_supported(panel->aux, dpcd);
> +	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
> +	if (dpcd[DP_DPCD_REV] >=3D DP_DPCD_REV_14) {
> +		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
> +
> +		if (drm_dp_dpcd_read(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
> +				     sizeof(dsc_dpcd)) =3D=3D sizeof(dsc_dpcd))
> +			memcpy(msm_dp_panel->dsc_dpcd, dsc_dpcd, sizeof(dsc_dpcd));
> +		else
> +			drm_dbg_dp(panel->drm_dev, "Failed to read DSC capabilities\n");
> +	}

[Severity: Low]
Should this use drm_dp_dpcd_read_data() instead of raw drm_dp_dpcd_read()?

drm_dp_dpcd_read_data() checks for short reads and falls back to
byte-by-byte reads when multi-byte AUX transfers fail.  On sinks or USB-C
adapters with buggy AUX firmware, raw drm_dp_dpcd_read() fails and leaves
msm_dp_panel->dsc_dpcd zeroed, preventing DSC mode selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D3
