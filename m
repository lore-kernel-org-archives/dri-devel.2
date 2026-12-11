Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B89606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OI0XAHkr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43E6F113244;
	Fri, 11 Dec 2026 09:15:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2387113258
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:15:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C666F626A4;
 Fri, 11 Dec 2026 09:15:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F521F00A04;
 Fri, 11 Dec 2026 09:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796980519;
 bh=of9NS98grrs83tQ8FeZH+b0u5FqZlxN+sRINyoMmWeE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OI0XAHkr/ETSGlP9cWrRJQ/9cgXw3T3HLbQD1s8xvD54gngEUqqA1ZHJ37uXIF9NF
 hT34KZ4JOg/CY3VxniTCVbVXaT90vSG+AwLziwRyXZqUnCqWePBFdJQWvv+p3m1Aq2
 NacWfU9olt/G4XLDgkS1GmT3gKs+OuizlEAmj2juhYo/Hg6T4lheFqxB4pmUR1L/xe
 +tb8CFST1UUlQGg+6tefiO4ZjQMeoym1LgCaN65wC3s2JL3MPu+OxtuAoKW2ueEqnK
 lskvrh7VSSqycAlnhXutZU9L+cL3opGflTHzqvn0ELuSOuoYBx4EFZ/nC8OjsVnRmg
 KM2w3hw1bsrag==
Message-ID: <sashiko-outbox-262973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] drm/bridge: dw-hdmi-qp: serialize HDMI audio
 callbacks with PHY enable/disable
To: "Frank Zhang" <rmxpzlb@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211085751.123514-1-rmxpzlb@gmail.com>
References: <20261211085751.123514-1-rmxpzlb@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:15:18 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: dw-hdmi-qp: stale audio regs persist across PHY
  disable/enable
- [Low] drm/bridge: dw-hdmi-qp: hdmi->mutex destroyed before ALSA codec
  unbind
--

commit 80662ef1f4a60b1c47bc9e6a26f6d536b8fa17e1
Author: Frank Zhang <rmxpzlb@gmail.com>

drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks with PHY enable/disa=
ble

This commit guards HDMI audio and audio infoframe callbacks with
hdmi->mutex and uses hdmi->tmds_char_rate to avoid register accesses while
the PHY is disabled.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index 9842209288369..50fcbff7c4160 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c

[ ... ]

> @@ -262,6 +265,7 @@ static int dw_hdmi_qp_audio_enable(struct drm_bridge =
*bridge,
>  {
>  	struct dw_hdmi_qp *hdmi =3D dw_hdmi_qp_from_bridge(bridge);
> =20
> +	guard(mutex)(&hdmi->mutex);
>  	if (!hdmi->tmds_char_rate)
>  		return -EOPNOTSUPP;

[Severity: Low]
Can the newly guarded audio and audio-infoframe callbacks acquire
hdmi->mutex after it has already been destroyed?

dw_hdmi_qp_bind() uses devm_drm_bridge_alloc() for struct dw_hdmi_qp, but
devm_mutex_init() ties mutex_destroy(&hdmi->mutex) to component unbind.
In rockchip_drm_unbind(), component_unbind_all() destroys hdmi->mutex
before drm_connector_cleanup() unregisters codec_pdev.

If /dev/dri/card* stays open across driver unbind and userspace accesses
the ALSA HDMI PCM device, these callbacks can lock the destroyed mutex and
trigger DEBUG_LOCKS_WARN_ON splats under CONFIG_DEBUG_MUTEXES.

Initializing hdmi->mutex with mutex_init() and destroying it in a
drm_bridge_funcs.destroy callback would align its lifetime with the bridge.

[ ... ]

> @@ -699,10 +706,8 @@ static int dw_hdmi_qp_bridge_clear_spd_infoframe(str=
uct drm_bridge *bridge)
>  	return 0;
>  }
> =20
> -static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *br=
idge)
> +static int dw_hdmi_qp_clear_audio_infoframe_regs(struct dw_hdmi_qp *hdmi)
>  {
> -	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
> -
>  	dw_hdmi_qp_mod(hdmi, 0,
>  		       PKTSCHED_ACR_TX_EN |
>  		       PKTSCHED_AUDS_TX_EN |
> @@ -712,6 +717,17 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(s=
truct drm_bridge *bridge)
>  	return 0;
>  }
> =20
> +static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *br=
idge)
> +{
> +	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
> +
> +	guard(mutex)(&hdmi->mutex);
> +	if (!hdmi->tmds_char_rate)
> +		return 0;
> +
> +	return dw_hdmi_qp_clear_audio_infoframe_regs(hdmi);
> +}

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [1], will stale audio packet and
datapath bits remain enabled in hardware if audio stops while the PHY is
off and the display is later re-enabled without audio?

When !hdmi->tmds_char_rate, dw_hdmi_qp_bridge_clear_audio_infoframe() skips
clearing PKTSCHED_ACR_TX_EN, PKTSCHED_AUDS_TX_EN, and PKTSCHED_AUDI_TX_EN
in PKTSCHED_PKT_EN, and dw_hdmi_qp_audio_disable() skips setting
AVP_DATAPATH_PACKET_AUDIO_SWDISABLE in GLOBAL_SWDISABLE.

dw_hdmi_qp_bridge_atomic_disable() does not clear those controller
registers before calling hdmi->phy.ops->disable().  On Rockchip,
dw_hdmi_qp_rk3588_phy_disable() -> rk_hdptx_phy_disable() only resets the
external HDPTX PHY, leaving DW-HDMI-QP controller registers intact.

On the next dw_hdmi_qp_bridge_atomic_enable(),
drm_atomic_helper_connector_hdmi_update_infoframes() only writes the audio
infoframe when connector->hdmi.infoframes.audio.set is true and never
clears it when false, so the prior session's audio bits stay active.

Clearing the audio packet and datapath bits in
dw_hdmi_qp_bridge_atomic_disable() before disabling the PHY would avoid
leaving stale hardware state across disable/enable cycles.

[1] https://lore.kernel.org/r/hdl63shkqubkvczlg7ryjah5psiqzrhu5llelzaetw7sk=
bpujv@nyxgriryjxd5

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085751.1235=
14-1-rmxpzlb@gmail.com?part=3D1
