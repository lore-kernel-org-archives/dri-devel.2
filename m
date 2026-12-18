Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FAF606EFE5
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cg2Kc7zd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BF86113A2A;
	Fri, 18 Dec 2026 19:20:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91E1B113A2A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:20:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4C95144330;
 Fri, 18 Dec 2026 19:20:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EDD51F000DB;
 Fri, 18 Dec 2026 19:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621646;
 bh=0RaPNfA8Yh3qdcUmIMxQpzuwI4GHLu2WtopsMTCxkes=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cg2Kc7zddqpXTj2tPhVL1Z36QpXTNubzJjZ8gY2nNPZC7B6MIpPpbAtDlYw1azNTM
 TUiEtmRVLOV3qx5YuxSO0XqZNHz3ddjepaja6cWPHi2cYyZ1vxeNnunLotqUHG3qLM
 pSoKGFao4MKw8xaGNLi7weZPaY31CJE+eSgTBY/wp41ebgR1mSJ9qGAGP2WMQSpNqd
 jttaniUtnWc0p87LPmLWwQOShPlf41V19lW4m2xRjz6LzoT+VEJbbbW0HpU2S3tjZ3
 b4BpfwBdze4pcxHNkwTlWBJ+ETN1Wa8hkCO/+4uLyW34TANvMW2u3c1RTz7JF49X4F
 0UvwexRPeDKDQ==
Message-ID: <sashiko-outbox-278500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 34/42] drm/vkms: Introduce configfs for connector
 supported colorspace
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:20:45 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/vkms: vkms_config kref cycle and leak in connector
  create/destroy
- [High] drm/vkms: NULL deref in vkms_connector_init() before colorspace
  property init
- [Medium] drm/vkms: leak vkms_config ref on error after no_free_ptr()
  in __vkms_create()
- [Low] drm/vkms: commit message and docs contradict read-only
  supported_colorspaces
- [Low] drm/vkms: signed int used for u32 colorspaces and %u format in
  show()
- [Low] drm/vkms: data race between vkms_config_show() and
  connector_type_store()
--

commit 9c1868aba61b38a323111c00fb8908a29c3fe98b
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for connector supported colorspace

This commit adds a read-only supported_colorspaces configfs attribute for
VKMS connectors and documents it in Documentation/ABI/testing/configfs-vkms
and Documentation/gpu/vkms.rst.

> Add the attribute supported_colorspaces to configure the supported
> colorspace of a connector.

[Severity: Low]
Does this commit message (and Documentation/gpu/vkms.rst) contradict the
actual implementation?

The attribute is registered with CONFIGFS_ATTR_RO(), and
Documentation/ABI/testing/configfs-vkms documents it as read-only and
derived from the connector type, with writes failing with -EACCES.
Documentation/gpu/vkms.rst also lists it under "Connectors have 3
configurable attribute:" without stating it is read-only.  Commit
"drm/vkms: Add ConfigFS interface for connector parent and port_id" later
updates the bullet in Documentation/gpu/vkms.rst to describe it as
read-only, but still counts it as a configurable attribute and leaves this
commit message unchanged.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 26dbb9301b1f2..5b14096656920 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -1153,12 +1153,27 @@ static ssize_t connector_type_store(struct config=
_item *item,
>  	return count;
>  }
> =20
> +static ssize_t connector_supported_colorspaces_show(struct config_item *=
item, char *page)
> +{
> +	struct vkms_configfs_connector *connector;
> +	int colorspaces;
> +
> +	connector =3D connector_item_to_vkms_configfs_connector(item);
> +
> +	scoped_guard(mutex, &connector->dev->config->lock)
> +	colorspaces =3D vkms_config_connector_get_supported_colorspaces(connect=
or->config);
> +
> +	return sprintf(page, "%u\n", colorspaces);
> +}

[Severity: Low]
Should colorspaces be u32 (or unsigned int) instead of signed int?

vkms_config_connector_get_supported_colorspaces() returns u32, and
sprintf() formats it with %u.  Using u32 or unsigned int would match both
the getter and the other bitmask show helpers in this file.

>  CONFIGFS_ATTR(connector_, status);
>  CONFIGFS_ATTR(connector_, type);
> +CONFIGFS_ATTR_RO(connector_, supported_colorspaces);
> =20
>  static struct configfs_attribute *connector_item_attrs[] =3D {
>  	&connector_attr_status,
>  	&connector_attr_type,
> +	&connector_attr_supported_colorspaces,
>  	NULL,
>  };

[Severity: High]
Does enabling a VKMS device with an HDMI-A, HDMI-B, DisplayPort, or eDP
connector hit a NULL pointer dereference in __vkms_create()?

In drivers/gpu/drm/vkms/vkms_drv.c, __vkms_create() calls
vkms_modeset_init() before creating hdmi_colorspace_property and
dp_colorspace_property:

drivers/gpu/drm/vkms/vkms_drv.c:__vkms_create() {
    ...
	ret =3D vkms_modeset_init(vkms_device);
	if (ret)
		goto out_devres;
    ...
	vkms_device->hdmi_colorspace_property =3D vkms_create_colorspace_property(=
&vkms_device->drm,
						DRM_MODE_HDMI_COLORSPACES);
	vkms_device->dp_colorspace_property =3D vkms_create_colorspace_property(&v=
kms_device->drm,
					      DRM_MODE_DP_COLORSPACES);
    ...
}

vkms_modeset_init() -> vkms_output_init() -> vkms_connector_init_static()
-> vkms_connector_init() copies the still-NULL property pointer into
connector->base.colorspace_property and calls
drm_connector_attach_colorspace_property() ->
drm_object_attach_property(), which unconditionally dereferences
property->dev.

Creating both colorspace properties inside vkms_modeset_init() after
drmm_mode_config_init() and before vkms_output_init() would avoid this.

[Severity: High]
Does connector creation and teardown leak struct vkms_config via an
unbalanced vkms_config_get() and a reference cycle?

In drivers/gpu/drm/vkms/vkms_config.c (introduced earlier in this series
by commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector"), vkms_config_create_connector() calls
vkms_config_get(config), and vkms_config_destroy_connector() calls it a
second time without a matching vkms_config_put():

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_destroy_connector() {
	vkms_config_get(connector_cfg->config);
	list_del_rcu(&connector_cfg->link);
	connector_cfg->unlinked =3D true;
	vkms_config_connector_put(connector_cfg);
}

vkms_config_connector_release() only drops one reference on
connector_cfg->config, so every configfs connector removal via
connector_release() leaks a reference and struct vkms_config (and its
attached objects) is never freed.

Separately, because vkms_config_create_connector() takes a reference on
config while config->connectors holds the initial reference on
connector_cfg, calling vkms_config_destroy() directly without first
destroying connectors (for example on module unload) forms a reference
cycle and leaks both objects.

[Severity: Medium]
Does __vkms_create() leak its vkms_config reference if initialization fails
after vkms_device->config =3D no_free_ptr(cfg)?

In drivers/gpu/drm/vkms/vkms_drv.c, __vkms_create() takes a reference on
cfg with __free(vkms_config_put), then immediately disarms it with
no_free_ptr(cfg) before fallible calls such as vkms_modeset_init(),
drm_vblank_init(), and drm_dev_register().  On failure, the out_devres
unwind path releases devres and clears config->dev, but nothing calls
vkms_config_put(config) since there is no devm or drmm release callback
for it.

Keeping cfg armed until after drm_dev_register() succeeds (or dropping the
reference on the error path) would prevent the leak.

[Severity: Low]
Can vkms_config_show() race with connector_type_store() on
connector_cfg->type and connector_cfg->supported_colorspaces?

In device_enabled_store(), dev->enabled is set to false and
dev->config->lock is released before vkms_destroy_locked() removes the
debugfs file.  Until debugfs readers drain, vkms_config_show() reads both
fields under rcu_read_lock() without config->lock while
connector_type_store() writes them under config->lock:

CPU0                                  CPU1
vkms_config_show()                    connector_type_store()
  rcu_read_lock()                       lock(&config->lock)
  reads connector_cfg->type             vkms_config_connector_set_type()
                                          connector_cfg->type =3D ...
                                          connector_cfg->
                                            supported_colorspaces =3D ...
  reads connector_cfg->                 unlock(&config->lock)
    supported_colorspaces  <-- data race

This causes a KCSAN data race and can produce torn debugfs output showing
a mismatched connector type and supported_colorspaces bitmask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D34
