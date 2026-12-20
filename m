Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A375606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKqur8qC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0536F10E845;
	Sun, 20 Dec 2026 13:51:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ED9E10E845
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:51:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 875CA60CBF;
 Sun, 20 Dec 2026 13:51:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2A21F000D9;
 Sun, 20 Dec 2026 13:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774668;
 bh=deJi+0SMDETS7ml63k7XmZQYJoUIMWa6PfRA3pI0slg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PKqur8qCu6Yp3ToWVq8F34FP/U5MJqT6hF1Qx1KfflDw0Nty+bEMtN/CuZUBM/3kX
 8sHRrRfQ3yd9pu/Dvp6Bgs1OVkj7+BgEiuh/ccyIEWX7nzfUezuMtgUbLyJkUbH+I1
 NF1RqvrIb52G9m3HYFQ1TtKg6tiq5GEn0FUAt5V5Oh5VyETiI/PWPqXJhhANBJKMaZ
 uSVcd15ExcMOCpNUNHQkeUezhYJKw/aVKKA56SImDsnjCN18WVTW+sswBs+rE/d5L6
 P/Tdx+2zRePA8xqLYlHFL0CP4tc9vML7d8fgGA3p+tEmAI1ydb9761i7IQ64GYycPR
 Z+sPF29zyWKHQ==
Message-ID: <sashiko-outbox-280392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/15] drm/msm/dp: program the DSC PPS and data
 transfer offset
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-5-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-5-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:51:07 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dp: build failure from removing
  msm_dp_panel_clear_dsc_dto()
- [High] drm/msm/dp: OOB MMIO access on DP_STREAM_2/3 in
  msm_dp_panel_config_dsc()
--

commit ddae8abc70215c054153af5590b2afbd1d885e2e
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: program the DSC PPS and data transfer offset

This commit adds helpers to pack and program the DSC PPS, configure the DSC
DTO and compression control registers, and clear DSC state when disabled.
It also updates msm_dp_stream_reg() to route the DSC and flush registers
for stream 1.

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/d=
p_panel.c
> index 883521229e767..56ceb09077f96 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.c
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.c

[ ... ]

> @@ -37,8 +47,14 @@ u32 msm_dp_stream_reg(enum msm_dp_stream_id id, u32 re=
g)
> =20
>  	if (id =3D=3D DP_STREAM_0)
>  		return reg;
> +	if (is_s1 && reg >=3D REG_DP_COMPRESSION_MODE_CTRL &&
> +	    reg < DP_PPS_PPS_0_3 + DP_DSC_PPS_PAYLOAD_BYTES)
> +		return reg + REG_DP1_COMPRESSION_MODE_CTRL -
> +			REG_DP_COMPRESSION_MODE_CTRL;
> =20
>  	switch (reg) {
> +	case MMSS_DP_FLUSH:
> +		return is_s1 ? MMSS_DP1_FLUSH : reg;
>  	case REG_DP_STATE_CTRL:
>  		return is_s1 ? REG_DP_STATE_CTRL : REG_DP_MSTLINK_STATE_CTRL;
>  	case REG_DP_CONFIGURATION_CTRL:

[ ... ]

> +static void msm_dp_panel_disable_dsc(struct msm_dp_panel_private *panel)
> +{
> +	u32 flush =3D msm_dp_read_link(panel, MMSS_DP_FLUSH);
> +
> +	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0);
> +	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, 0);
> +	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, 0);
> +	msm_dp_write_link(panel, MMSS_DP_FLUSH, flush & ~DP_FLUSH_PPS);
> +}
> +
> +void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool ena=
ble, bool mst)
>  {
>  	struct msm_dp_panel_private *panel =3D
>  		container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
> +	const struct msm_dp_display_mode *mode =3D &msm_dp_panel->msm_dp_mode;
> +	u32 compression, dto, flush;
> +
> +	if (!enable) {
> +		msm_dp_panel_disable_dsc(panel);
> +		return;
> +	}
> +	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
> +		return;

[Severity: High]
Can msm_dp_panel_disable_dsc() perform out-of-bounds MMIO accesses when
called for DP_STREAM_2 or DP_STREAM_3?

The if (!enable) branch runs before the stream_id > DP_STREAM_1 check, so
enabling a 3rd or 4th MST stream (with DSC off) calls
msm_dp_panel_disable_dsc().  For those streams, msm_dp_stream_reg() leaves
REG_DP_COMPRESSION_MODE_CTRL (0x180) and MMSS_DP_FLUSH (0x2f8) untranslated.

msm_dp_read_link() and msm_dp_write_link() add those offsets to
mst2link_base or mst3link_base, whose MMIO windows are only 0x23c bytes on
QCS8300 (monaco.dtsi) and SA8775P (lemans.dtsi).  Accessing 0x2f8 goes past
the hardware region and risks a bus fault or MMIO corruption.

Guarding the link register accesses in msm_dp_panel_disable_dsc() with
stream_id <=3D DP_STREAM_1 would prevent the out-of-bounds access.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/d=
p_panel.h
> index f26e989ced3ab..b397fc26af80f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.h
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.h
> @@ -84,7 +84,7 @@ void msm_dp_panel_handle_sink_request(struct msm_dp_pan=
el *msm_dp_panel,
>  				      const struct drm_edid *drm_edid);
>  void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool ena=
ble);
> =20
> -void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
> +void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool ena=
ble, bool mst);
> =20
>  void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, stru=
ct dp_sdp *vsc_sdp);
>  void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);

[Severity: High]
Does removing msm_dp_panel_clear_dsc_dto() here break the build when
CONFIG_DRM_MSM_DP is enabled?

msm_dp_ctrl_on_stream() in drivers/gpu/drm/msm/dp/dp_ctrl.c still calls
msm_dp_panel_clear_dsc_dto() until later in the series in commit
"drm/msm/dp: sequence FEC and DSC with stream startup and teardown".  That
breaks compilation and git bisect across the intermediate patches.

Updating dp_ctrl.c here or keeping msm_dp_panel_clear_dsc_dto() until that
commit migrates the caller would preserve bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D5
