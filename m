Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D9A606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lliZR9K0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81D4110E768;
	Wed,  9 Dec 2026 11:16:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E81E10E768
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 11:16:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D436605DE;
 Wed,  9 Dec 2026 11:16:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336391F0092B;
 Wed,  9 Dec 2026 11:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796814998;
 bh=l94BcunR0OBAjSeb37RIW6VZQ3v0fEMiaXTJBW0o6KA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lliZR9K08yI5bmgxj3zsxYapXaqqcu8RTXFpyW2HbGorMbYJjlcdqhKRpI05FPium
 y+ezVxaeJQ0a9qqYUvbkq9Y972aQSjMXf32DNnH92sX22E+EzwfPvaF7gdI3yr2mZn
 pVOzo6B61t2B0+K8GwB3ctENYWEZGtfV8QhszNOvfxeeFnc5mLCD9HDj60vE+jArOx
 Cv230GmgcQAU6exizk4jXdJZKTryjdpmTowKIBTdWhUi9eLpvy8vKoYiYeojS4GXiU
 jLEBpeVSp5XOvkmqXGC6IasHaV6Q1BAyUYrdKuzXQzMA2yoF+/K1/i99GKrEp1k0Sd
 FGYFlSKhzgHZw==
Message-ID: <sashiko-outbox-258570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when
 off
To: "Daniel Golle" <daniel@makrotopia.org>, dri-devel@lists.freedesktop.org
In-Reply-To: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
References: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:16:37 +0000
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
- [High] drm/bridge: dw-hdmi-qp: tmds_char_rate check races with
  atomic_enable/disable
- [Medium] drm/bridge: dw-hdmi-qp: stale PKTSCHED_PKT_EN audio bits
  persist after wake
--

commit 1ce3f75bd983651dfe254e3c9f91670de092cc72
Author: Daniel Golle <daniel@makrotopia.org>

drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when off

This commit adds an early return in
dw_hdmi_qp_bridge_clear_audio_infoframe() when hdmi->tmds_char_rate is
zero, avoiding register access to PKTSCHED_PKT_EN while the PHY is
powered off.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/d=
rm/bridge/synopsys/dw-hdmi-qp.c
> index b268c93760877..d6d08c09df03d 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -693,6 +693,9 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(st=
ruct drm_bridge *bridge)
>  {
>  	struct dw_hdmi_qp *hdmi =3D bridge->driver_private;
> =20
> +	if (!hdmi->tmds_char_rate)
> +		return 0;
> +
>  	dw_hdmi_qp_mod(hdmi, 0,
>  		       PKTSCHED_ACR_TX_EN |
>  		       PKTSCHED_AUDS_TX_EN |

[Severity: High]
Can this unlocked check on hdmi->tmds_char_rate race with PHY power-off
in dw_hdmi_qp_bridge_atomic_disable() or PHY power-on in
dw_hdmi_qp_bridge_atomic_enable()?

dw_hdmi_qp_bridge_clear_audio_infoframe() runs from ALSA PCM close under
connector->hdmi.infoframes.lock, while dw_hdmi_qp_bridge_atomic_disable()
clears hdmi->tmds_char_rate and calls hdmi->phy.ops->disable() without
holding that lock or hdmi->mutex:

CPU0                                CPU1
dw_hdmi_qp_audio_disable()
  ...
  dw_hdmi_qp_bridge_clear_audio_infoframe()
    if (!hdmi->tmds_char_rate)
      /* sees non-zero */
                                    dw_hdmi_qp_bridge_atomic_disable()
                                      hdmi->tmds_char_rate =3D 0;
                                      ...
                                      hdmi->phy.ops->disable(...)
    dw_hdmi_qp_mod(...,
      PKTSCHED_PKT_EN)  <-- abort with PHY off

Because dw_hdmi_qp uses regmap_mmio, the synchronous external abort hits
while regmap holds its spinlock with interrupts disabled, killing the
closing task and leaking the spinlock.

There is also a wider window in dw_hdmi_qp_bridge_atomic_enable(), which
sets hdmi->tmds_char_rate before the SCDC I2C transfers in
drm_connector_hdmi_enable_scrambling() and before hdmi->phy.ops->init()
powers on the PHY (whose error return is also unchecked).

Publishing hdmi->tmds_char_rate only after a successful
hdmi->phy.ops->init() and serializing it with PHY power transitions under
a lock ordered consistently with connector->hdmi.infoframes.lock would
close both windows.

[Severity: Medium]
Does returning early here leave stale audio packet enable bits in
PKTSCHED_PKT_EN active after the next DPMS wake?

On Rockchip, dw_hdmi_qp_bridge_atomic_disable() only powers off the HDPTX
PHY while the DW HDMI QP controller stays clocked and is not reset, so
PKTSCHED_PKT_EN retains its prior bits across DPMS off and on.  On wake,
dw_hdmi_qp_bridge_atomic_enable() calls
drm_atomic_helper_connector_hdmi_update_infoframes():

drivers/gpu/drm/display/drm_hdmi_state_helper.c:
drm_atomic_helper_connector_hdmi_update_infoframes() {
    ...
	if (connector->hdmi.infoframes.audio.set) {
		ret =3D write_infoframe(connector,
				      &funcs->audio, "Audio",
				      &connector->hdmi.infoframes.audio);
		if (ret)
			goto out;
	}
    ...
}

When audio.set is false after PCM close, the helper skips audio
completely instead of calling clear_infoframe(), so PKTSCHED_ACR_TX_EN,
PKTSCHED_AUDS_TX_EN, and PKTSCHED_AUDI_TX_EN remain enabled in hardware
on wake even though the audio stream was closed.

Clearing those bits in dw_hdmi_qp_bridge_atomic_disable() before powering
off the PHY (or in dw_hdmi_qp_bridge_atomic_enable() before updating
infoframes) would keep hardware state in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0a97c0848f480651ae1=
cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org?part=3D1
