Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AAD606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqT3aznf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA4D510E334;
	Sun,  6 Dec 2026 08:29:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B517E10E334
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:28:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A8A9A6011D;
 Sun,  6 Dec 2026 08:28:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0CA1F0092B;
 Sun,  6 Dec 2026 08:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796545738;
 bh=AWqEyGTcYutQExdoIASgPRM9IWKASjK0ef2IBD46uTY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RqT3aznfrC2jxWEN62UMjY/7gDvsZBbuklor+OFRMVvU0yCugi7+ZUdK9ER+nRKyf
 lrZBkkzVIK8yTEzvsmmyFuVOlvjHxGvMdC47lRjcfw8hD0tZ7mrclhh092euY8NPg9
 NYYpfjzLOF0SRLFgig9kWKIb/CgtVT9u/y41z7s2NtfGPGta9ftizQbFmxeXAAajmX
 KwxRQkq/eXU8l2VCjAO0Wv9z/QtUqEx215x3iJyq6ifrK7vjuGj6e+IKITKnV/4rEc
 SShZxFM+AtxNhoCDuHRmBYziq/y9+vXZJWj5MInET66eNmee4UBg46qMYSw9FpjvA2
 D13JMlAiossTQ==
Message-ID: <sashiko-outbox-252278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] drm/ms91xx: Add register access and connector
 support
To: "Ho Jie Feng" <hjf3108@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261206081017.109737-3-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
 <20261206081017.109737-3-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:28:57 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/ms91xx: unbounded EDID block offset and u16 wrap in
  ms91xx_read_edid()
- [Medium] drm/ms91xx: multiple preferred modes set in
  ms91xx_connector_get_modes()
- [Medium] drm/ms91xx: ms91xx_detect() and get_modes() mishandle
  hot-unplug -ENODEV
- [Low] drm/ms91xx: unknown port forced to CVBS modes in
  ms91xx_connector_get_modes()
--

commit 74ab82cfff653568856d8c1875b9d2fabc003897
Author: Ho Jie Feng <hjf3108@gmail.com>

drm/ms91xx: Add register access and connector support

This commit adds HID register and flash access, custom firmware timing
decoding, and DRM connector/encoder mode enumeration for MacroSilicon
MS912x/MS913x USB display adapters.

> diff --git a/drivers/gpu/drm/ms91xx/ms91xx_connector.c b/drivers/gpu/drm/=
ms91xx/ms91xx_connector.c
> new file mode 100644
> index 0000000000000..8e0d50c813be7
> --- /dev/null
> +++ b/drivers/gpu/drm/ms91xx/ms91xx_connector.c
> @@ -0,0 +1,253 @@

[ ... ]

> +static int ms91xx_read_edid(void *data, u8 *buf, unsigned int block, siz=
e_t len)
> +{
> +	struct ms91xx_device *ms91xx =3D data;
> +	int offset =3D block * EDID_LENGTH;
> +	unsigned int i;
> +	int ret;
> +
> +	for (i =3D 0; i < len; i++) {
> +		u16 address =3D MS91XX_REG_EDID_BASE + offset + i;
> +
> +		ret =3D ms91xx_read_byte(ms91xx, address);
> +		if (ret < 0)
> +			return ret;
> +		buf[i] =3D ret;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can address overflow the EDID register window or wrap around u16 here?

_drm_do_get_edid() can pass block indices up to 255 from a display's EDID
extension count.  With MS91XX_REG_EDID_BASE at 0xc000, higher blocks read
past the EDID window into unrelated registers such as
MS91XX_REG_MODE_SEQUENCE_2 (0xc620), and at block >=3D 128 the u16 address
wraps into low registers 0x0000..0x3fff.

Because ms91xx_read_edid() still returns 0, edid_block_read() retries each
invalid block four times, causing a long KMS stall while
drm_helper_probe_single_connector_modes() holds mode_config.mutex and
connection_mutex.  Bounds-checking block or offset + len and returning an
error like -ERANGE would prevent this.

[ ... ]

> +static int ms91xx_connector_get_modes(struct drm_connector *connector)
> +{
> +	struct ms91xx_device *ms91xx =3D to_ms91xx(connector->dev);
> +	const struct drm_edid *edid;
> +	int ret =3D ms91xx_add_custom_mode(connector);
> +
> +	if (ms91xx->port_type =3D=3D MS91XX_VIDEO_PORT_CVBS ||
> +	    ms91xx->port_type =3D=3D MS91XX_VIDEO_PORT_CVBS_SVIDEO ||
> +	    ms91xx->port_type =3D=3D MS91XX_VIDEO_PORT_UNKNOWN)
> +		return ret + ms91xx_add_cvbs_svideo_modes(connector);

[Severity: Low]
Should MS91XX_VIDEO_PORT_UNKNOWN fall through to EDID probing instead of
being grouped with CVBS?

If reading MS91XX_REG_VIDEO_PORT fails or returns an unrecognized value,
hardcoding CVBS modes here skips drm_edid_read_custom(), which prevents
EDID reads, EDID overrides, and DRM core's no-EDID fallback modes.

> +
> +	if (ms91xx->port_type =3D=3D MS91XX_VIDEO_PORT_YPBPR)
> +		return ret + ms91xx_add_ypbpr_modes(connector);
> +
> +	edid =3D drm_edid_read_custom(connector, ms91xx_read_edid, ms91xx);
> +	if (!edid) {
> +		drm_edid_connector_update(connector, NULL);
> +		return ret;
> +	}
> +
> +	if (drm_edid_connector_update(connector, edid) >=3D 0)
> +		ret +=3D drm_edid_connector_add_modes(connector);
> +	drm_edid_free(edid);
> +	return ret;
> +}

[Severity: Medium]
Can this leave multiple DRM_MODE_TYPE_PREFERRED modes on the connector?

ms91xx_read_custom_timing() marks custom_modes[0] as preferred, and
ms91xx_connector_get_modes() adds it before calling either
ms91xx_add_cea_modes() (which marks its first mode preferred using a local
count) or drm_edid_connector_add_modes().  With two preferred modes,
drm_mode_compare() breaks ties by pixel area, so a larger CEA or EDID mode
can sort ahead of the firmware custom mode; EDID preferred-mode quirks can
also strip DRM_MODE_TYPE_PREFERRED from the custom mode.

> +
> +static enum drm_connector_status ms91xx_detect(struct drm_connector *con=
nector,
> +					       bool force)
> +{
> +	struct ms91xx_device *ms91xx =3D to_ms91xx(connector->dev);
> +	int status =3D ms91xx_read_byte(ms91xx, MS91XX_REG_DISPLAY_STATUS);
> +
> +	if (status < 0)
> +		return connector_status_unknown;
> +
> +	return status =3D=3D 1 ? connector_status_connected :
> +			     connector_status_disconnected;
> +}

[Severity: Medium]
Should ms91xx_detect() return connector_status_disconnected when the device
is unplugged (-ENODEV)?

Mapping -ENODEV to connector_status_unknown causes output_poll_execute() to
revert the status back to old_status and suppress disconnect hotplug events.
It also causes drm_helper_probe_single_connector_modes() to skip mode
pruning and call ms91xx_connector_get_modes(), which lacks a
drm_dev_enter() check and continues adding custom or CEA modes (or lets DRM
core synthesize 1024x768 fallback modes) for a removed device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206081017.1097=
37-1-hjf3108@gmail.com?part=3D2
