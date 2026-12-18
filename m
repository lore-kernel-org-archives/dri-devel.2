Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D67606A680
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifn4b17l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBAB210E11C;
	Fri, 18 Dec 2026 19:27:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3053E10E11C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:27:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F3CDC44959;
 Fri, 18 Dec 2026 19:27:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B711F000DA;
 Fri, 18 Dec 2026 19:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622025;
 bh=jRRiKzQd1HOpodO4kfpET9xTKFvBM7kmfd2k6WhBOk8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ifn4b17lFmwwSwcZO8eaKdgCAg/aFON/iBvfULy3LwJEMk/j7VcfkBASLMHd61cd2
 WPgLeVw+NUujY0VtmFU+vTGDo6Ww2OC6Nix/GIATSAXoo8+RoS9lt0Nzuf5bWNTcOi
 7fF2rdHdgOnpKpX1m/oHFhlV3UEIoK3IwRp3eFOidfisnbh6aPKXyq1lfsk67prgYx
 aB13hBcLAFD1e8RTz8232f8PDfkHcxd5CovdegN3JFNNuqRgqFXRDzxVIV97pSuXb0
 jlAY5fQ/ResB5AE9f3qKHdylPOFC1xkBRLsU83GhbeMFfW+vIbivCws+/OqtJrVDK4
 Z4xG64RlBpaOQ==
Message-ID: <sashiko-outbox-278509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 37/42] drm/vkms: Store the enabled/disabled status
 for connector
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:27:05 +0000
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
- [High] drm/vkms: NULL colorspace property dereference in
  vkms_output_init()
- [High] drm/vkms: vkms_config refcount cycle and leak in connector
  lifecycle
- [Medium] drm/vkms: vkms_config refcount leak on __vkms_create() error
  paths
--

commit d3e1b5845202612ff0a5f898310596b45e2a8cfd
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Store the enabled/disabled status for connector

This commit adds dynamic and enabled flags to struct vkms_config_connector
with accessors, debugfs output, and static/dynamic iterator macros, and
updates vkms_output_init() to iterate only over static connectors.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 753c7179a1a5a..a238405a7c9cd 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -1056,6 +1060,8 @@ struct vkms_config_connector *vkms_config_create_co=
nnector(struct vkms_config *c
>  	connector_cfg->config =3D config;
>  	connector_cfg->status =3D connector_status_connected;
>  	vkms_config_connector_set_type(connector_cfg, DRM_MODE_CONNECTOR_VIRTUA=
L);
> +	vkms_config_connector_set_dynamic(connector_cfg, false);
> +	vkms_config_connector_set_enabled(connector_cfg, true);
>  	xa_init_flags(&connector_cfg->possible_encoders, XA_FLAGS_ALLOC);
>  	/* refcnt starts at 1: this reference is owned by config->connectors */
>  	kref_init(&connector_cfg->refcnt);

[Severity: High]
Does vkms_config_create_connector() leak struct vkms_config by taking an
extra reference on config?

In commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector", vkms_config_create_connector() calls
vkms_config_get(config) right below this hunk while config->connectors
owns the connector's initial reference.

On vkms_config_destroy() (for example in vkms_exit()), config and
connector_cfg form a reference cycle, so vkms_config_release() never runs
and the configuration leaks.

When vkms_config_destroy_connector() runs first, it calls
vkms_config_get() a second time while vkms_config_connector_release()
calls vkms_config_put() once, still leaking config.

Dropping vkms_config_get(config) from vkms_config_create_connector() also
needs vkms_config_put() in vkms_config_connector_release() guarded by
connector_cfg->unlinked so vkms_config_release() does not underflow it.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vk=
ms_output.c
> index 7dd06d8cb2ed2..11c3d8f6103cb 100644
> --- a/drivers/gpu/drm/vkms/vkms_output.c
> +++ b/drivers/gpu/drm/vkms/vkms_output.c
> @@ -96,7 +96,7 @@ int vkms_output_init(struct vkms_device *vkmsdev)
>  			}
>  		}
> =20
> -		vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> +		vkms_config_for_each_connector_static(vkmsdev->config, connector_cfg) {
>  			struct vkms_config_encoder *possible_encoder;
>  			unsigned long idx =3D 0;

[Severity: High]
Can vkms_output_init() dereference a NULL colorspace property when
initializing a static HDMI, DisplayPort, or eDP connector?

In commit "drm/vkms: Introduce config for connector supported colorspace",
__vkms_create() calls vkms_modeset_init() before creating the colorspace
properties:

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

When a static connector's type is set to HDMI, DisplayPort, or eDP via
configfs, vkms_connector_init() copies the still-NULL property pointer to
connector->base.colorspace_property and calls
drm_connector_attach_colorspace_property().

That reaches drm_object_attach_property(), which unconditionally
dereferences property->dev, causing a kernel NULL pointer dereference
during device creation.

[Severity: Medium]
Does __vkms_create() leak its vkms_config reference when vkms_output_init()
or a later setup step fails?

In commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector", __vkms_create() takes a reference on cfg with
__free(vkms_config_put) but disarms it early with
vkms_device->config =3D no_free_ptr(cfg) before calling vkms_modeset_init().

If vkms_output_init() returns -EINVAL for an incomplete configfs setup (or
any later step fails), the out_devres path cleans up without calling
vkms_config_put(), permanently pinning struct vkms_config in memory.

Moving no_free_ptr(cfg) to the end of __vkms_create() after
drm_dev_register() succeeds would avoid leaking the reference on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D37
