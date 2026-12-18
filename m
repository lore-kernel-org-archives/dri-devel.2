Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4796C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFUAqwuS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 129A011387A;
	Fri, 18 Dec 2026 19:01:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11DA210EB5F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:01:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1218361859;
 Fri, 18 Dec 2026 19:01:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1361F000DC;
 Fri, 18 Dec 2026 19:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620494;
 bh=kyqrrRbLZmlcAAajSHvVNAGWUHfchmDV1Ae/8ypB/e0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dFUAqwuS6r0nYQyNGafFk9xtDjLGuLW9270h7gmdu1SHVTB34ICU4lkbEMiWslvde
 ypf0x4i0tJXklaSXToBD0CA/BiYa5OI2zfOxqZmfGKmV1CQyzutsmNb9wUAlJmpxvZ
 n47IFYq1dvv0cGCJu6GLe3tLTsGnxzcM4hMp4Jhg2K28VDzC8grLJgFv3YgGmclr9K
 QYaWaNxUT5NNpkLy0BzeTvA5KDA889AzKBeNMKxZ5FOiiQVaiSrNXrSeRbBTi5XcuY
 +jsDMiYfdYEGVumeSi5Dcq54A7O1zoQtgOakTaYzBYg3w0giW6CQUWAthimM1ebeFx
 kr/nJNr3nfWiA==
Message-ID: <sashiko-outbox-278467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 20/42] drm/vkms: Introduce configfs for plane color
 encoding
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:01:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/vkms: vkms.rst misstates COLOR_ENCODING property values as
  bitmasks
- [Low] drm/vkms: commit message misnames supported_color_encodings
  attribute
- [Low] drm/vkms: data race between color encoding stores and
  vkms_config_show()
--

commit 77778c8f230ea3827dfb560aca22d9818808542c
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for plane color encoding

This commit adds configfs attributes to configure the supported and
default YCbCr color encodings for VKMS planes, along with their ABI and
driver documentation.

> The supported color encoding are configured by writing a color encoding
> bitmask to the file `supported_color_encoding` and the default color
> encoding is chosen by writing a color encoding bitmask to
> `default_color_encoding`.

[Severity: Low]
The commit message names the attribute supported_color_encoding
(singular), while the code and documentation register it as
supported_color_encodings (plural).

> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 6103054837168..7206cd2b231a0 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst

[ ... ]

> @@ -96,6 +96,12 @@ Planes have 3 configurable attributes:
>    (same values as those exposed by the "rotation" property of a plane)
>  - default_rotation: Default rotation presented to the userspace, same va=
lues as
>    supported_rotations.
> +- supported_color_encodings: Available encodings for a plane, as a bitma=
sk:
> +  0x01 YCBCR_BT601, 0x02 YCBCR_BT709, 0x04 YCBCR_BT2020 (same values as =
those exposed
> +  by the COLOR_ENCODING property of a plane). If set, supported_color_ra=
nge
> +  must be set too.

[Severity: Low]
Are 0x01, 0x02, and 0x04 actually the same values exposed by the
COLOR_ENCODING plane property?

drm_plane_create_color_properties() registers COLOR_ENCODING as a DRM
enum property with 0-based values from enum drm_color_encoding (0, 1,
and 2), not a bitmask.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 0844084cd5848..b4ff1b62f6396 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c

[ ... ]

> +static ssize_t plane_supported_color_encodings_store(struct config_item =
*item,
> +						     const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane =3D plane_item_to_vkms_configfs_plane=
(item);
> +	int ret;
> +	unsigned int val =3D 0;
> +
> +	ret =3D kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(VKMS_SUPPORTED_COLOR_ENCODINGS))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_supported_color_encodings(plane->config, val);
> +	}
> +
> +	return count;
> +}

[ ... ]

> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_default_color_encoding(plane->config, val);
> +	}

[Severity: Low]
Can plane_supported_color_encodings_store() and
plane_default_color_encoding_store() race with vkms_config_show() during
device teardown?

When disabling a device, device_enabled_store() clears dev->enabled and
releases config->lock before vkms_destroy_locked() unregisters debugfs
via drm_dev_unregister().  In that window, vkms_config_show() reads
plane_cfg->supported_color_encodings and
plane_cfg->default_color_encoding with plain loads under rcu_read_lock()
only, while these stores perform plain writes under config->lock:

CPU0                                CPU1
                                    vkms_config_show()
                                      rcu_read_lock()
plane_supported_color_encodings_store()
  lock(&config->lock)
  /* plane->dev->enabled =3D=3D false */
  supported_color_encodings =3D val     read supported_color_encodings
                                        <-- data race
  unlock(&config->lock)               rcu_read_unlock()

This is a KCSAN data race and can print an inconsistent plane
configuration in debugfs.  Using READ_ONCE()/WRITE_ONCE() or keeping
dev->enabled set until debugfs is unregistered would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D20
