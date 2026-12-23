Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C7C606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPK099Cd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7588C10E5A4;
	Wed, 23 Dec 2026 13:02:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A788D10E5A4
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 13:02:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80BDC44536;
 Wed, 23 Dec 2026 13:02:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524821F000D9;
 Wed, 23 Dec 2026 13:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030920;
 bh=eHkiII46nrFFyJ/tg/o5PXaOVrarqlWwhKUbM253n0o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cPK099Cdvv8Eg9y69hUOjy9tAOi46p8b+46V7CS6cMPOFisWG6HHZgrtMmAT1cldO
 KneaVzOB4JWim4X8hlrvbCGbwJ3rtYF7sSNeadnlD1C1TZ1/AFTzWXOkMB1/LH3wvn
 NjSVx7HJejfYBZ3OWakrFUUiFcONwIEVuYS/MDE9dpJw+7JogfHgnCn41UTvr4OgNA
 BYxRuUStNZ04o/38lG9/XN6xz/GM7Wnn38zNIgsostTSLE4BojMYfdkq1nR9pA2ZKs
 WuRFuPDEalnuk1rlpRT23mqWvk2TlGUgLGI3bQq28GE2K0qd9VsORchWKCir7IdydJ
 DrafKIV6uA7ug==
Message-ID: <sashiko-outbox-286198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/27] drm/display: hdmi: Add TxFFE level control to FRL
 helper
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-20-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-20-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 13:01:59 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/hdmi: drm_connector_hdmi_frl_lts3() breaks per-lane TxFFE
- [High] drm/hdmi: drm_connector_hdmi_frl_lts3() skips frl_set_ltp() on
  mixed 0xe
- [High] drm/hdmi: LTS:P/MON clear SCDC_FLT_UPDATE before entering LTS:3
- [Medium] drm/hdmi: drm_connector_hdmi_frl_lts3() aborts instead of
  wrapping TxFFE
--

commit 7883cbfd13af6155d7796d3832b00a2fa1022637
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/display: hdmi: Add TxFFE level control to FRL helper

This commit extends the HDMI 2.1 FRL link training state machine to
advertise supported_ffe_level in LTS:2 and LTS:4, reset TxFFE to 0 when
starting training at a given rate, and increment the TxFFE level in
LTS:3 when the sink requests 0xe.

> diff --git a/drivers/gpu/drm/display/drm_hdmi_helper.c b/drivers/gpu/drm/=
display/drm_hdmi_helper.c
> index 2b8230fabe4c1..f796dea8841dd 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_helper.c

[ ... ]

> @@ -1123,8 +1135,27 @@ drm_connector_hdmi_frl_lts3(struct drm_connector *=
connector)
>  			}
> =20
>  			if (drm_hdmi_frl_ltp_any(ltp, lanes, 0xe)) {
> -				drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
> -				return DRM_HDMI_FRL_LTSL;
> +				u8 ffe_level =3D hdmi->scdc_work_data.ffe_level + 1;
> +
> +				if (!hdmi->funcs->supported_ffe_level) {
> +					drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
> +					return DRM_HDMI_FRL_LTSL;
> +				}
> +
> +				if (ffe_level > hdmi->funcs->supported_ffe_level) {
> +					drm_err(dev, "FRL LTS:3 FFE level limit (%u) reached\n",
> +						hdmi->funcs->supported_ffe_level);
> +					return DRM_HDMI_FRL_LTSL;
> +				}

[Severity: Medium]
Should stepping past supported_ffe_level wrap ffe_level back to 0 instead of
returning DRM_HDMI_FRL_LTSL?

SCDC LTP_req only provides an incremental 0xe request with no decrement or
absolute selector.  Sinks that sweep all advertised TxFFE levels to pick the
best equalization rely on 0xe wrapping back to TxFFE0; aborting to LTS:L
drops FRL-only modes to legacy TMDS.

> +				ret =3D hdmi->funcs->frl_set_ffe_level(connector, ffe_level);
> +				if (ret) {
> +					drm_err(dev, "FRL LTS:3 set_ffe_level failed: %d\n", ret);
> +					return DRM_HDMI_FRL_LTSL;
> +				}
> +
> +				hdmi->scdc_work_data.ffe_level =3D ffe_level;
> +				drm_dbg_kms(dev, "FRL LTS:3 FFE level up to %u\n", ffe_level);

[Severity: High]
Should scdc_work_data.ffe_level and frl_set_ffe_level() track and configure
TxFFE per lane rather than as a single link-wide level?

HDMI 2.1 reports independent Lnx_LTP_req values per lane where 0xe advances
TxFFE for that lane only.  If a sink tunes lanes sequentially across separa=
te
SCDC_FLT_UPDATE cycles, incrementing one shared counter over-equalizes other
lanes and exceeds supported_ffe_level, dropping the link to DRM_HDMI_FRL_LT=
SL.

Target PHY hardware such as rk_hdptx_frl_ffe_config() in
drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c already exposes per-lane
FFE registers, which this global callback interface cannot utilize per lane.

>  			} else if (drm_hdmi_frl_ltp_any(ltp, lanes, 0x3) &&
>  				   !hdmi->scdc_work_data.flt_no_timeout) {
>  				drm_dbg_kms(dev, "FRL LTS:3 ignore Nyquist clock pattern\n");

[Severity: High]
Can this if/else chain silently drop LTP updates when a sink sends a mixed
SCDC_FLT_UPDATE with 0xe on one lane and new LTP values on other lanes?

Because the 0xe branch skips the else branch calling frl_set_ltp() and then
unconditionally clears SCDC_FLT_UPDATE, the sink assumes all requested lane
updates were applied while non-0xe lanes remain unprogrammed.  Training then
falls out of sync and times out to DRM_HDMI_FRL_LTSL.

Handling mixed requests also requires keeping each lane's previous active L=
TP
when calling frl_set_ltp(), since drivers like dw_hdmi_qp_bridge_frl_set_lt=
p()
write the ln0..ln3 nibbles directly into FLT_CONFIG1 without filtering 0xe.

[ ... ]

> @@ -1182,10 +1213,22 @@ drm_connector_hdmi_frl_lts4(struct drm_connector =
*connector)

[ ... ]

> -	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, 0))
> +	if (drm_scdc_set_frl(connector, try_rate_per_lane, try_lanes, max_ffe))
>  		ret =3D drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0, SCDC_FLT_UPDATE=
);

[Severity: High]
Unlike drm_connector_hdmi_frl_lts4(), which clears SCDC_FLT_UPDATE after
handling the rate change, do drm_connector_hdmi_frl_ltsp() and
drm_connector_hdmi_frl_mon() drop sink-initiated retraining requests by
clearing SCDC_FLT_UPDATE before returning DRM_HDMI_FRL_LTS3?

drivers/gpu/drm/display/drm_hdmi_helper.c:drm_connector_hdmi_frl_ltsp() {
    ...
		if (val & SCDC_FLT_UPDATE) {
			ret =3D connector->hdmi.funcs->frl_tx_stop(connector);
			if (ret) {
				drm_err(dev, "FRL LTS:P tx_stop failed: %d\n", ret);
				return DRM_HDMI_FRL_LTSL;
			}

			ret =3D drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
					      SCDC_FLT_UPDATE);
    ...
			return DRM_HDMI_FRL_LTS3;
		}
}

drm_connector_hdmi_frl_mon() does the same when it sees SCDC_FLT_UPDATE.
Because neither function reads Lnx_LTP_req and drm_connector_hdmi_frl_lts3()
only checks Lnx_LTP_req while SCDC_FLT_UPDATE is set, LTS:3 misses the
request and times out to DRM_HDMI_FRL_LTSL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D20
