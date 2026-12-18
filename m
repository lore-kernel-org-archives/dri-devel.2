Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB166606A680
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIUSIq75
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D33C10EE02;
	Fri, 18 Dec 2026 18:56:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A49610EE02
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:56:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3F0D5434DE;
 Fri, 18 Dec 2026 18:56:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DBD1F000D9;
 Fri, 18 Dec 2026 18:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620176;
 bh=pMcMRhVR/9XQaPGPc5vUUSscGirPSNWpgLf3Z3A1VfY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PIUSIq75sRSLP+MSW6ayNbORUfQ/u+O4yN3TvPVRzybSUiRntpYluJjZjMi9VbCFt
 ul2U+RrAz/zaRu09ocNNJhzNE9BnOQZvpqSn+Bh/+XmU1gSqPswHgPjot4Pq5+FCvp
 phyqu83kC9ZWNaS0m5eJN2oRjT2dQej/bhzZgMB813u6agN+kG11nYzN6+JwX1PUkI
 fXiIWvwz6KKXTliU4h9ox+UkyIP2q1x1GTDYqD1BEdnK3EcScvTdmgYy7Pv/rMYPge
 oW5hDMz4mdmxiDoZhvNZBaotmvnSSsuE12pQwDYcaiyseplHA7cgWCC/iB9yJWK0p7
 4g76TJSmwdgkQ==
Message-ID: <sashiko-outbox-278460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 18/42] drm/vkms: Introduce configfs for plane rotation
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:56:11 +0000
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
- [Low] drm/vkms: stale Nov 2025 ABI creation date for plane rotation
  configfs entries
- [Low] drm/vkms: undocumented octal parsing in plane rotation configfs
  store handlers
- [Low] drm/vkms: data race between plane rotation stores and
  vkms_config_show()
--

commit 2996a160f1c40524ebbf83423c405963521998d5
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for plane rotation

This commit adds supported_rotations and default_rotation configfs
attributes for VKMS planes, along with their ABI and user documentation.

> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/=
testing/configfs-vkms
> index 55e4183046ec7..07ebb797617da 100644
> --- a/Documentation/ABI/testing/configfs-vkms
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -108,6 +108,25 @@ Description:
>  	Plane type. Possible values: 0 - overlay, 1 - primary,
>  	2 - cursor.
> =20
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/supported_rotatio=
ns
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Available rotations for the plane, as a bitmask:
> +	0x01 - no rotation, 0x02 - rotate 90=C2=B0, 0x04 - rotate 180=C2=B0,
> +	0x08 - rotate 270=C2=B0, 0x10 - reflect x, 0x20 - reflect y.
> +	The value may be written in decimal or hexadecimal (with
> +	a 0x prefix) and is read back as a decimal number.

[Severity: Low]
Does this description match the actual input parsing in
plane_supported_rotations_store() and plane_default_rotation_store()?

Both store callbacks call kstrtouint(page, 0, &val), where base 0 parses
leading-zero strings as octal (for example, "010" is parsed as 8 instead
of 10, and "08" fails with -EINVAL).  The ABI documentation should either
mention octal input or the store callbacks should restrict parsing to
decimal and 0x-prefixed hexadecimal.

> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/default_rotation
> +Date:		Nov 2025

[Severity: Low]
Should the Date field for both supported_rotations and default_rotation
be Dec 2026 rather than Nov 2025, since these are newly introduced ABI
attributes?

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 8580387688302..0844084cd5848 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -322,10 +322,94 @@ static ssize_t plane_type_store(struct config_item =
*item, const char *page,

[ ... ]

> +static ssize_t plane_supported_rotations_store(struct config_item *item,
> +					       const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane =3D plane_item_to_vkms_configfs_plane=
(item);

[ ... ]

> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_supported_rotations(plane->config, val);
> +	}
> +
> +	return count;
> +}

[Severity: Low]
Can plane_supported_rotations_store() and plane_default_rotation_store()
race with vkms_config_show() during device teardown?

device_enabled_store() clears dev->enabled and drops config->lock before
vkms_destroy_locked() unregisters the DRM device and waits for active
debugfs readers in drm_debugfs_dev_fini().  During that window, a store
callback sees dev->enabled =3D=3D false and updates the rotation field with=
 a
plain store while vkms_config_show() reads it under RCU without
config->lock:

CPU0                   CPU1                      CPU2
device_enabled_store()                           vkms_config_show()
  lock(dev_lock)                                   rcu_read_lock()
  lock(config->lock)
  dev->enabled =3D false
  unlock(config->lock)
                       plane_supported_rotations_store()
                         lock(config->lock)
                         !dev->enabled
                         set_supported_rotations()
                         unlock(config->lock)
                                                   DRM_ROTATION_FMT_ARGS(..=
.)
                                                     <-- data race
  vkms_destroy_locked()
    ...
    drm_debugfs_dev_fini()

Because DRM_ROTATION_FMT_ARGS() evaluates its argument seven times, a
concurrent write is a KCSAN data race and can produce torn, inconsistent
output in the vkms_config debugfs file.  Keeping dev->enabled true until
vkms_destroy_locked() completes (or using WRITE_ONCE()/READ_ONCE() and
latching the value into a local variable before DRM_ROTATION_FMT_ARGS())
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D18
