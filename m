Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B669606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L51lCftp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0361112472;
	Wed, 16 Dec 2026 07:35:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A67E112472
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:35:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B893F41AF3;
 Wed, 16 Dec 2026 07:34:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878AD1F00936;
 Wed, 16 Dec 2026 07:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406499;
 bh=eLC585+n5XrULQaVNCtZIKkzooC0B56N77Xfy7RTyFY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=L51lCftpxdnxjxKU8DaQzEN3RmINNDyziKWrpIasxra2JQh61q4y/Hs4DgFHRlZYO
 tCo0BFPlwT9L+ef/u9KswNk9MCOfwnfmoRvY8SqYbVQ2GNuXGNqilzZikL5Sx6T5wp
 nfV8cM4KcDg/VvGvXzO1Gx9uN1vpqp/sVSMvqkjS5KCHzweMZVRu2w9kv525UI+nCa
 wY65RAOqQgwjsjTsSifhXtS+QEta5Pjc55nb8M+wzIAKYYIJgKuB4Pk4bf9AYM4baO
 UIA0d7sxP9OdFWUu4y/MzwPsFZuFb1UIDWeKkZ6vYq7zzpq0qZ5abYIMKQ6OTmU4qS
 2edfxGyxEctoA==
Message-ID: <sashiko-outbox-272386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/10] drm/bridge: sii902x: Restore audio
 configuration on system resume
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-9-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-9-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:34:59 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/bridge: sii902x: audio infoframe not cleared in
  hdmi_audio_shutdown()
- [Medium] drm/bridge: sii902x: unbalanced mclk disable after
  sii902x_resume() failure
- [Medium] drm/bridge: sii902x: audio mclk left enabled across suspend
  before prepare
- [Medium] drm/bridge: sii902x: audio.active cleared on failed repeated
  hw_params()
- [Low] drm/bridge: sii902x: duplicate audio setup in
  sii902x_hdmi_audio_startup()
- [Low] drm/bridge: sii902x: sii902x_audio_write_config() unmutes before
  setup
--

commit e6a358cc0307e30ed9694290aa4c89388e778cb5
Author: Sen Wang <sen@ti.com>

drm/bridge: sii902x: Restore audio configuration on system resume

This commit caches the HDMI audio stream configuration in struct sii902x,
centralizes register programming in sii902x_audio_write_config(), gates the
audio mclk across system suspend/resume for active streams, and restores
the audio registers on resume.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index f9a9ff82761c3..832d78f9c447a 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -786,15 +797,60 @@ static int sii902x_audio_get_config(struct device *=
dev,
>  	return 0;
>  }
> =20
> +static int sii902x_audio_write_config(struct sii902x *sii902x)
> +{
> +	struct sii902x_audio *audio =3D &sii902x->audio;
> +	int i, ret;
> +
> +	ret =3D regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_RE=
G,
> +			   audio->config_byte2);
> +	if (ret)
> +		return ret;

[Severity: Low]
Can sii902x_audio_write_config() unmute audio before the remaining registers
are programmed on resume?

sii902x_mute() clears SII902X_TPI_AUDIO_MUTE_ENABLE in audio->config_byte2.
If the DAI is not muted during suspend (for example on an ignore_suspend
link), sii902x_resume() calls sii902x_audio_write_config() right after
sii902x_reset() and writes audio->config_byte2 first, enabling and unmuting
I2S before the input format, FIFO mapping, sample parameters, channel statu=
s,
infoframe, and decode L0 registers are written.  If a later write fails, I2S
is also left unmuted with reset-default registers.

Writing audio->config_byte2 with SII902X_TPI_AUDIO_MUTE_ENABLE set first and
unmuting at the end when needed would keep audio muted during setup.

[ ... ]

> @@ -818,56 +874,28 @@ static int sii902x_audio_hw_params(struct device *d=
ev, void *data,

[ ... ]

> -	ret =3D sii902x_audio_decode_l0(sii902x);
> +	ret =3D sii902x_audio_write_config(sii902x);
>  	if (ret)
>  		goto out;
> =20
>  	dev_dbg(dev, "%s: hdmi audio enabled\n", __func__);
>  out:
> +	sii902x->audio.active =3D !ret;
>  	mutex_unlock(&sii902x->mutex);
> =20
>  	if (ret) {

[Severity: Medium]
Should a failed repeated hw_params() call clear sii902x->audio.active?

If an earlier hw_params() call on the open stream already enabled audio.mclk
and set audio.active, and a second hw_params() fails after locking
sii902x->mutex, this clears audio.active to false while the error path only
undoes the second clk_prepare_enable().  On suspend, sii902x_suspend() then
skips disabling audio.mclk and leaves it running during sleep, and
sii902x_resume() skips restoring the audio setup.

Repeated successful hw_params() calls also raise the mclk enable count above
1, while the boolean audio.active only gates a single clk_disable_unprepare=
()
on suspend.

[ ... ]

> @@ -1166,19 +1195,22 @@ static int sii902x_hdmi_audio_prepare(struct drm_=
bridge *bridge,
> =20
>  	mutex_lock(&sii902x->mutex);
> =20
> -	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
> -		     config_byte2_reg);
> -	regmap_write(sii902x->regmap, SII902X_TPI_I2S_INPUT_CONFIG_REG,
> -		     i2s_config_reg);
> -	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE3_REG,
> -		     config_byte3_reg);
> -	regmap_bulk_write(sii902x->regmap, SII902X_TPI_I2S_STRM_HDR_BASE,
> -			  hparms->iec.status,
> -			  min((size_t)SII902X_TPI_I2S_STRM_HDR_SIZE,
> -			      sizeof(hparms->iec.status)));
> +	sii902x->audio.config_byte2 =3D config_byte2_reg;
> +	sii902x->audio.i2s_config =3D i2s_config_reg;
> +	sii902x->audio.config_byte3 =3D config_byte3_reg;
> +	memcpy(sii902x->audio.strm_hdr, hparms->iec.status,
> +	       sizeof(sii902x->audio.strm_hdr));
> +	/* The HDMI connector helpers write the audio infoframe */
> +	sii902x->audio.infoframe_len =3D 0;
> +
> +	ret =3D sii902x_audio_write_config(sii902x);
> +	sii902x->audio.active =3D !ret;

[Severity: Low]
Are the register writes in sii902x_hdmi_audio_startup() now redundant?

sii902x_audio_write_config() already runs the i2s_fifo_sequence loop and
calls sii902x_audio_decode_l0() with error checking, so
sii902x_hdmi_audio_startup() duplicates the same I2C writes on every PCM op=
en
while ignoring regmap errors.

[ ... ]

> @@ -1189,6 +1221,7 @@ static void sii902x_hdmi_audio_shutdown(struct drm_=
bridge *bridge,
>  	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> =20
>  	mutex_lock(&sii902x->mutex);
> +	sii902x->audio.active =3D false;
>  	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
>  		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
>  	mutex_unlock(&sii902x->mutex);

[Severity: Medium]
Does sii902x_hdmi_audio_shutdown() need to call
drm_atomic_helper_connector_hdmi_clear_audio_infoframe(connector)?

sii902x_hdmi_audio_prepare() delegates the audio infoframe to
drm_atomic_helper_connector_hdmi_update_audio_infoframe(), which sets
connector->hdmi.infoframes.audio.set, and the DRM HDMI audio helpers do not
clear it on shutdown.  Without clearing it here,
sii902x_bridge_atomic_enable() replays the stale audio infoframe on every
subsequent modeset and system resume while audio is inactive.

[ ... ]

> @@ -1582,6 +1615,11 @@ static int sii902x_suspend(struct device *dev)
>  	if (sii902x->i2c->irq > 0)
>  		disable_irq(sii902x->i2c->irq);
> =20
> +	mutex_lock(&sii902x->mutex);
> +	if (sii902x->audio.active)
> +		clk_disable_unprepare(sii902x->audio.mclk);
> +	mutex_unlock(&sii902x->mutex);
> +
>  	return 0;
>  }

[Severity: Medium]
Can audio.mclk stay enabled across suspend in the DRM_BRIDGE_OP_HDMI_AUDIO
path?

sii902x_hdmi_audio_startup() enables audio.mclk when the PCM device is
opened, whereas audio.active is only set in sii902x_hdmi_audio_prepare() (a=
nd
cleared if a re-prepare fails).  If the system suspends while the PCM device
is open before prepare succeeds, sii902x_suspend() skips
clk_disable_unprepare(sii902x->audio.mclk) and leaves mclk running during
sleep.

> @@ -1594,8 +1632,25 @@ static int sii902x_resume(struct device *dev)
>  	mutex_lock(&sii902x->mutex);
>  	sii902x_reset(sii902x);
>  	ret =3D sii902x_enable_tpi(sii902x);
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "failed to restore TPI mode: %d\n", ret);
> +		goto out;
> +	}
> +
> +	if (sii902x->audio.active) {
> +		ret =3D clk_prepare_enable(sii902x->audio.mclk);
> +		if (ret) {
> +			sii902x->audio.active =3D false;
> +			dev_err(dev, "failed to enable mclk: %d\n", ret);
> +			goto out;
> +		}

[Severity: Medium]
Can an error in sii902x_resume() cause an unbalanced
clk_disable_unprepare(sii902x->audio.mclk)?

After sii902x_suspend() disables audio.mclk, if sii902x_enable_tpi() or
clk_prepare_enable() fails on resume, the PM core logs the error and
continues resuming without closing the open PCM stream.  Closing the stream
later unconditionally calls clk_disable_unprepare() in sii902x_audio_shutdo=
wn()
or sii902x_hdmi_audio_shutdown() with enable count 0, triggering WARN splats
in clk_core_disable() and clk_core_unprepare().

If sii902x_enable_tpi() fails, audio.active also remains true, so the next
sii902x_suspend() calls clk_disable_unprepare() a second time.  Tracking
whether mclk is enabled separately from audio.active and gating all
clk_disable_unprepare() calls on it would avoid the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D8
