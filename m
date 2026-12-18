Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF1C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvXBnYDe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D01110E4D6;
	Fri, 18 Dec 2026 19:35:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2876510E7FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:35:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43309625C8;
 Fri, 18 Dec 2026 19:35:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8A61F000D9;
 Fri, 18 Dec 2026 19:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622552;
 bh=mMGMLKmNAqTWlGSmwvjYpH7FksVJnSeqpN3AYmXr8MU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NvXBnYDe1ePhi21yo+uhhq0aP3PDxEePTVkkUKOaTd/G/w6w2IgUbyKC2HsDJ9/Zd
 kb7tsLo4WzVN1dfdU5BZhTBS/9/Kxt0JlJZy6I+ZvpZk3PWfkjjATlW7pZDjxupBGn
 bo2vSsdzONm45jssIl4+Hc2zts02IRwheYeD4/fR7IbLVplS13tkWO5I6wmFUvppfS
 tJVWRojtqhEltPUSEFiAS3HlCqUfjrIsJrLoLrYFG2T3bAcnm5oZv8m8PGp4IrJ3d8
 A9FMDUlZE6+8S7vdWS6AxclS/AYVP9hMexRfsIu+3EtvgGig5ZcUzpOIej6v3Zngmy
 NEbjbKj9ZP8tQ==
Message-ID: <sashiko-outbox-278534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 39/42] drm/vkms: Allow to hot-add connectors
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:35:51 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/vkms: vkms_connector_dynamic_destroy() leaves dangling
  cfg->connector
- [High] drm/vkms: NULL deref attaching colorspace property before
  allocation
- [Medium] drm/vkms: vkms_connector_hot_detach_encoder() detaches active
  encoder
- [Medium] drm/vkms: dynamic connector hot-remove leaks
  connector->edid_blob_ptr
- [Medium] drm/vkms: circular lock order in vkms_connector_hot_add()
  registration
- [Medium] drm/vkms: mode_config.mutex fails to serialize hot encoder
  attach/detach
- [Medium] drm/vkms: possible_encoders mutation races with
  drm_mode_getconnector()
- [Medium] drm/vkms: lockdep AB-BA inversion in vkms_output_init()
  hot-add path
- [Medium] drm/vkms: vkms_config refcount leak on __vkms_create()
  out_devres path
- [Low] drm/vkms: stray extra tab indentation in vkms_connector_init()
--

commit ccc20fcc7ffed167b5063431e4f4a4cbfc4acd4d
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Allow to hot-add connectors

This commit adds dynamic connector hot-add, hot-remove, and runtime
encoder attach/detach helpers in vkms_connector, and initializes enabled
dynamic connectors during vkms_output_init().

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index 1b006dae87f2e..ccc76efd80479 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c

[ ... ]

> @@ -147,12 +150,11 @@ static int __must_check vkms_connector_init(struct =
vkms_connector *connector,
>  			vkmsdev->hdmi_colorspace_property :
>  			vkmsdev->dp_colorspace_property;
> =20
> -		ret =3D drm_connector_attach_colorspace_property(&connector->base);
> -		if (ret) {
> -			connector->base.colorspace_property =3D NULL;
> -
> -			return ret;
> -		}
> +			ret =3D drm_connector_attach_colorspace_property(&connector->base);
> +			if (ret) {
> +				connector->base.colorspace_property =3D NULL;
> +				return ret;
> +			}
>  	}
>  	drm_connector_attach_hdr_output_metadata_property(&connector->base);

[Severity: Low]
This isn't a bug, but these lines gained a stray extra tab of indentation
relative to the rest of the enclosing if block.

[ ... ]

> @@ -198,9 +200,143 @@ struct vkms_connector *vkms_connector_init_static(s=
truct vkms_device *vkmsdev,
>  	return connector;
>  }
> =20
> +static void vkms_connector_dynamic_destroy(struct drm_connector *connect=
or)
> +{
> +	struct vkms_connector *vkms_connector =3D drm_connector_to_vkms_connect=
or(connector);
> +
> +	/*
> +	 * The colorspace property is shared between all connectors of the
> +	 * device and owned by it (freed by drm_mode_config_cleanup()), so
> +	 * only drop this connector's reference instead of destroying it.
> +	 */
> +	connector->colorspace_property =3D NULL;
> +
> +	drm_connector_cleanup(connector);

[Severity: Medium]
Does this leak connector->edid_blob_ptr when a probed dynamic connector is
hot-removed?

vkms_conn_get_modes() allocates a global drm_property_blob via
drm_edid_connector_update() and stores it in connector->edid_blob_ptr.
drm_connector_cleanup() zeroes the connector struct without dropping that
reference, pinning the blob and its mode object IDR entry until the entire
DRM device is torn down.  Calling drm_edid_connector_update(connector, NULL)
before drm_connector_cleanup() would release it.

> +
> +	if (vkms_connector->cfg)
> +		vkms_config_connector_put(vkms_connector->cfg);
> +	kfree(vkms_connector);
> +}

[Severity: High]
Can this leave a dangling connector_cfg->connector pointer and cause a
use-after-free?

When a device is torn down via __vkms_destroy() -> devres_release_group() ->
drm_mode_config_cleanup(), DRM calls vkms_connector_dynamic_destroy()
directly without going through vkms_connector_hot_remove().  Because
vkms_connector_dynamic_destroy() frees vkms_connector without clearing
vkms_connector->cfg->connector, disabling the dynamic connector while the
device is disabled and then re-enabling the device leaves
connector_cfg->connector pointing to freed memory.

[ ... ]

> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
> +		ret =3D drm_connector_dynamic_register(&connector->base);

[Severity: Medium]
Does holding mode_config.mutex across drm_connector_dynamic_register() crea=
te
a circular lock dependency?

When called on an already-registered device, drm_connector_dynamic_register=
()
-> drm_connector_register() acquires connector->mutex, establishing
mode_config.mutex -> connector->mutex.  On hot-remove,
drm_connector_unregister() holds connector->mutex across
drm_sysfs_connector_remove() -> device_unregister(), which drains sysfs
kn->active, while drm_sysfs modes_show() and status_store() acquire
mode_config.mutex under kn->active:

  mode_config.mutex -> connector->mutex -> kn->active -> mode_config.mutex

This triggers a lockdep circular locking dependency splat under
CONFIG_PROVE_LOCKING.  Dropping mode_config.mutex around
drm_connector_dynamic_register() avoids the cycle since the connector is
already initialized before drm_connector_add() publishes it.

[ ... ]

> +int vkms_connector_hot_attach_encoder(struct vkms_connector *connector,
> +				      struct drm_encoder *encoder)
> +{
> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex) {
> +		if (connector->base.encoder)
> +			return -EBUSY;
> +
> +		return drm_connector_attach_encoder(&connector->base, encoder);
> +	}
> +}
> +
> +int vkms_connector_hot_detach_encoder(struct vkms_connector *connector,
> +				      struct drm_encoder *encoder)
> +{
> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
> +		return drm_connector_detach_encoder(&connector->base, encoder);
> +}

[Severity: Medium]
Does mode_config.mutex actually serialize hot encoder attach and detach
against atomic commits?

vkms_atomic_commit_tail() runs drm_atomic_helper_update_legacy_modeset_stat=
e()
without holding mode_config.mutex (and asynchronously for nonblocking
commits):

CPU0                                     CPU1
drm_atomic_helper_update_legacy_modeset_state()
  if (connector->encoder)
                                         vkms_connector_hot_detach_encoder()
                                           drm_connector_detach_encoder()
                                             connector->encoder =3D NULL
    connector->encoder->crtc =3D NULL  <-- NULL pointer dereference

For the same reason, vkms_connector_hot_attach_encoder() can observe a NULL
connector->base.encoder while an atomic commit sets it, then hit
WARN_ON(connector->encoder) in drm_connector_attach_encoder().

[Severity: Medium]
Can mutating connector->possible_encoders at runtime race with
drm_mode_getconnector() and write past the userspace encoders buffer?

drm_mode_getconnector() reads connector->possible_encoders twice and copies
encoder IDs with put_user() before acquiring dev->mode_config.mutex:

CPU0                                     CPU1
drm_mode_getconnector()
  encoders_count =3D hweight32(possible_encoders)
  if (count_encoders >=3D encoders_count)
                                         vkms_connector_hot_attach_encoder()
                                           possible_encoders |=3D mask
    drm_connector_for_each_possible_encoder()
      put_user(..., encoder_ptr + copied)  <-- OOB write to userspace

Conversely, a concurrent vkms_connector_hot_detach_encoder() can clear a bit
in that window and leave out_resp->count_encoders larger than the number of
entries copied.

[Severity: Medium]
Can vkms_connector_hot_detach_encoder() corrupt modeset state when detaching
an actively bound encoder?

Unlike vkms_connector_hot_attach_encoder(), this unconditionally calls
drm_connector_detach_encoder() even while a modeset owns the connector.
drm_connector_detach_encoder() clears connector->encoder to NULL without
clearing encoder->crtc or updating atomic state, so when the CRTC is later
disabled, drm_atomic_helper_update_legacy_modeset_state() skips clearing
encoder->crtc and leaves it stale; clearing connector->encoder also bypasses
the connector->base.encoder -EBUSY guard in
vkms_connector_hot_attach_encoder().

> diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vk=
ms_output.c
> index 11c3d8f6103cb..bd490ff81eab2 100644
> --- a/drivers/gpu/drm/vkms/vkms_output.c
> +++ b/drivers/gpu/drm/vkms/vkms_output.c

[ ... ]

> @@ -118,6 +118,42 @@ int vkms_output_init(struct vkms_device *vkmsdev)
>  			}
>  		}
> =20
> -		return drm_mode_config_create_initial_state(dev);
> +		ret =3D drm_mode_config_create_initial_state(dev);
> +		if (ret)
> +			return ret;
> +
> +		vkms_config_for_each_connector_dynamic(vkmsdev->config, connector_cfg)=
 {
> +			if (connector_cfg->enabled) {
> +				struct vkms_connector *conn;
> +				struct vkms_config_encoder **encoder_cfgs;
> +				unsigned int num_encoders;
> +
> +				/*
> +				 * config->lock is held here: snapshot the possible
> +				 * encoders so that vkms_connector_hot_add() does
> +				 * not walk the possible_encoders xarray without
> +				 * the lock.
> +				 */
> +				encoder_cfgs =3D vkms_connector_snapshot_possible_encoders(connector=
_cfg,
> +										  &num_encoders);
> +				if (IS_ERR(encoder_cfgs)) {
> +					DRM_ERROR("Failed to snapshot connector encoders\n");
> +					return PTR_ERR(encoder_cfgs);
> +				}
> +
> +				conn =3D vkms_connector_hot_add(vkmsdev, connector_cfg,
> +							      encoder_cfgs, num_encoders);

[Severity: High]
Does this cause a NULL pointer dereference when initializing an enabled
dynamic HDMI-A, HDMI-B, DisplayPort, or eDP connector?

In __vkms_create(), vkms_modeset_init() -> vkms_output_init() runs before
vkms_device->hdmi_colorspace_property and vkms_device->dp_colorspace_proper=
ty
are created.  vkms_connector_hot_add() -> vkms_connector_init() copies that
NULL pointer into connector->base.colorspace_property and calls
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which unconditionally dereferences property->dev.  Creating the shared
colorspace properties before vkms_modeset_init() would prevent this.

[Severity: Medium]
Does calling vkms_connector_hot_add() while holding config->lock trigger a
lockdep AB-BA inversion with mode_config.mutex?

CPU0                                     CPU1
----                                     ----
lock(&config->lock)
                                         lock(&dev->mode_config.mutex)
lock(&dev->mode_config.mutex)
                                         lock(&config->lock)

 *** DEADLOCK ***

CPU0: vkms_output_init() -> vkms_connector_hot_add()
CPU1: drm_mode_getconnector() -> vkms_connector_detect()

Because lockdep validates lock classes globally, creating a device with an
enabled dynamic connector and then probing it (or hot-removing it via
vkms_connector_hot_remove()) triggers a circular locking dependency warning
under CONFIG_PROVE_LOCKING.

> +				kfree(encoder_cfgs);
> +
> +				if (IS_ERR(conn)) {
> +					DRM_ERROR("Failed to init connector\n");
> +					return PTR_ERR(conn);
> +				}

[Severity: Medium]
Does returning an error here leak a vkms_config reference in
__vkms_create()?

__vkms_create() takes a reference with vkms_config_get() and then disarms
__free(vkms_config_put) via no_free_ptr(cfg) before calling
vkms_modeset_init().  When vkms_output_init() fails, __vkms_create() unwinds
through out_devres without calling vkms_config_put(config), and
__vkms_destroy() is never called, permanently leaking the vkms_config
reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D39
