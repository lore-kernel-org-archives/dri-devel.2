Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3BA606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V46H9NXQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11F701139E5;
	Fri, 18 Dec 2026 18:45:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B33AB1139E5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:45:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96CEF44746;
 Fri, 18 Dec 2026 18:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666F61F000D9;
 Fri, 18 Dec 2026 18:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619509;
 bh=E+VAbP9WZsy/SI7+HIjs7Pg3yWzbbnhZxmX2tL10fvY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=V46H9NXQkxso0iN4aGrELi/MZcZl7JPJDOACTxHaNngM3AfTvg2DqmoVX1H9HnnxC
 QpucozDDm6DuLOzKXLuQ0apjJG8VBV8tKWgUwmRwT/fHIlbeSiLsB4BIz9t+AvmXHv
 z9uMDM9LF+a+2lyUIXrlzUX55wMAFOUSjs2s5EAh+Ij56rwDxpMqIPn/CSLtZCwO39
 WMP3SoxavexCzW8knl2vg0bJ6O6HHqcyZCxw42yf/bbHK3IVPCNSTmPFnOUeNoj2JM
 vOlTo0qncV9C2vD25wwv5j4tKClo/QlkS2TIUS+HYyVmCyWJ5G2OIRCoLYE/rxjpHL
 IEdXrnDmD6Lvw==
Message-ID: <sashiko-outbox-278438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/42] drm/vkms: Add dev_lock to protect
 creation/deletion of vkms devices
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:45:09 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/vkms: connector_status_store() lacks dev_lock and races
  with create
- [Medium] drm/vkms: device_enabled_store() clears dev->enabled before
  teardown
- [Medium] drm/vkms: TOCTOU in __vkms_create() can under-allocate
  dev->vblank
- [Medium] drm/vkms: __vkms_create() discards const calling
  vkms_config_get_num_crtcs()
- [Low] drm/vkms: Fixes trailer references unknown commit SHA
--

commit afc900822fedd3c1eada9348a29c2707e7424f65
Author: Louis Chauvet <louis.chauvet@bootlin.com>

> drm/vkms: Add dev_lock to protect creation/deletion of vkms devices
>
> Add protection on creation/deletion to avoid concurrency issues between
> vkms_create() and vkms_destroy() racing via the configfs enabled attribut=
e.
>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
>
> Fixes: edec45ca409ae0ee990ad7e7fa2537597642c6e2 ("drm/vkms: Protect confi=
gurations lists under RCU")

[Severity: Low]
The Fixes: tag references a 40-character SHA that does not exist in
mainline or tracked trees, and its subject matches a later unmerged patch
in this series, commit "drm/vkms: Protect configurations lists under RCU".
Should this trailer be dropped or updated to a 12-character ancestor SHA?

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index a7ddcfd4e86e8..73b43acb3a5b4 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -705,19 +705,27 @@ static ssize_t device_enabled_store(struct config_i=
tem *item, const char *page,
>  	if (kstrtobool(page, &enabled))
>  		return -EINVAL;
> =20
> -	scoped_guard(mutex, &dev->config->lock) {
> -		if (!dev->enabled && enabled) {
> -			if (!vkms_config_is_valid(dev->config))
> +	scoped_guard(mutex, &dev->config->dev_lock) {
> +		scoped_guard(mutex, &dev->config->lock) {
> +			if (dev->enabled =3D=3D enabled)
> +				return (ssize_t)count;
> +
> +			if (!dev->enabled && !vkms_config_is_valid(dev->config))
>  				return -EINVAL;
> =20
> -			ret =3D vkms_create(dev->config);
> -			if (ret)
> -				return ret;
> -		} else if (dev->enabled && !enabled) {
> -			vkms_destroy(dev->config);
> +			dev->enabled =3D enabled;
>  		}
> =20
> -		dev->enabled =3D enabled;
> +		if (enabled) {
> +			ret =3D vkms_create_locked(dev->config);
> +			if (ret) {
> +				scoped_guard(mutex, &dev->config->lock)
> +					dev->enabled =3D false;
> +				return ret;
> +			}

[Severity: Medium]
Can connector_status_store() race with vkms_create_locked() and
dereference a NULL or freed config->dev?

device_enabled_store() now sets dev->enabled =3D true and drops config->lock
before vkms_create_locked() initializes and registers the DRM device, but
connector_status_store() still takes only config->lock, not config->dev_loc=
k:

CPU0                              CPU1
device_enabled_store(..., 1)
  lock(&config->dev_lock)
  lock(&config->lock)
  dev->enabled =3D true
  unlock(&config->lock)
  vkms_create_locked(config)
                                  connector_status_store()
                                    lock(&config->lock)
                                    if (connector->dev->enabled)
                                      vkms_trigger_connector_hotplug(
                                        config->dev)
                                        drm_sysfs_hotplug_event()
                                          &dev->primary->kdev->kobj
                                          <-- NULL pointer dereference

If __vkms_create() fails and runs devres_release_group() before clearing
config->dev and resetting dev->enabled, the same race becomes a
use-after-free.  This regression is fixed later in the series by commit
"drm/vkms: Introduce configfs for dynamic connector creation", but
intermediate commits remain broken.

> +		} else {
> +			vkms_destroy_locked(dev->config);
> +		}
>  	}

[Severity: Medium]
Can clearing dev->enabled before vkms_destroy_locked() allow concurrent
configfs mutations while the DRM device is still being torn down?

Configfs mutators such as make_crtc_group() and make_connector_group()
acquire only config->lock and rely on dev->enabled to return -EBUSY.
Because config->lock is dropped before vkms_destroy_locked() runs, they
can modify config lists and attributes while the DRM device and its
debugfs entries are still registered.

In addition, device_enabled_show() reads dev->enabled under config->lock
alone, so it reports 0 before teardown starts and transiently reports 1
before vkms_create_locked() completes or rolls back on failure.  Clearing
dev->enabled under config->lock only after vkms_destroy_locked() returns
keeps mutations blocked throughout teardown.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index f851cef4ffa68..e73f390d9c2ed 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c

[ ... ]

> @@ -192,8 +193,10 @@ int vkms_create(struct vkms_config *config)
>  	if (ret)
>  		goto out_devres;
> =20
> -	ret =3D drm_vblank_init(&vkms_device->drm,
> -			      vkms_config_get_num_crtcs(config));
> +	scoped_guard(mutex, &config->lock)
> +		num_crtcs =3D vkms_config_get_num_crtcs(vkms_device->config);

[Severity: Medium]
Does passing vkms_device->config here discard the const qualifier and
break builds with CONFIG_WERROR=3Dy or CONFIG_DRM_WERROR=3Dy?

vkms_device->config is const struct vkms_config *, while
vkms_config_get_num_crtcs() takes a non-const struct vkms_config * at this
commit.  This is fixed later in the series by commit "drm/vkms: Use const
pointer in vkms_config_get_num_crtcs", but breaks bisectability across the
intermediate patches; passing config directly avoids the warning.

> +
> +	ret =3D drm_vblank_init(&vkms_device->drm, num_crtcs);

[Severity: Medium]
Can a concurrent CRTC removal between vkms_modeset_init() and
drm_vblank_init() under-allocate dev->vblank?

vkms_output_init() releases config->lock after creating the CRTCs, and
crtc_release() removes a CRTC from config->crtcs under config->lock alone
without checking dev->enabled or holding config->dev_lock:

CPU0                              CPU1
__vkms_create()
  vkms_modeset_init()
    vkms_output_init()
      lock(&config->lock)
      create N CRTCs
      unlock(&config->lock)
                                  rmdir CRTC in configfs
                                    crtc_release()
                                      lock(&config->lock)
                                      vkms_config_destroy_crtc()
                                      unlock(&config->lock)
  lock(&config->lock)
  num_crtcs =3D ... (M < N)
  unlock(&config->lock)
  drm_vblank_init(..., M)         <-- dev->vblank has M < N entries

Later, DRM_IOCTL_CRTC_GET_SEQUENCE on a pipe >=3D M enters
drm_crtc_get_sequence_ioctl(), which indexes &dev->vblank[pipe] without
checking pipe >=3D dev->num_crtcs, causing a heap out-of-bounds read (and
drm_vblank_put() reads vblank->config.offdelay_ms before its bounds check,
which also oopses on ZERO_SIZE_PTR if M =3D=3D 0).  Passing
vkms_device->drm.mode_config.num_crtc directly to drm_vblank_init() avoids
re-reading config->crtcs and also avoids the const-discard warning above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D2
