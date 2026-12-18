Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E2B60A2628
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGwdD7pe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6052B113A25;
	Fri, 18 Dec 2026 19:19:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14D2B113A25
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:19:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EEA4340A7C;
 Fri, 18 Dec 2026 19:19:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1111F000DC;
 Fri, 18 Dec 2026 19:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621590;
 bh=K07Qg1rL8pQzOJOlg2zjbPEqUO7uj+e6RkgwBeyI5z4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OGwdD7pegUCCaQefwiV+B2CYrX4a5LvdXVHgAvY03Y3MyvQ9JnH8YPe5NUgiUNWFo
 BNZIuROopSFs11Z+NpP3Wv/WPWIXrt8sclCwLlMnzRpJajxGX0v4n0/cueDSYsbLSO
 s7oHdk6y1vcCCl8lzfpU5XDAD998u8FsAZctFSCJNz/9BnjsEFhzECE6WF0X2AnkbP
 dXZ2XMzxMeDdDAu0SQyFyr+WdhqiC3rz5s8Zr7pj8mA9ZkqZ4JaohncJiwJZYbx4mr
 c9Xrk1O4Vf6diMBWWZm/QUgUqxvFHRs9CF2skjTiE4rrEBt5lvxNhXTdUd/LNFZbZd
 iQKbLxzFIqS5Q==
Message-ID: <sashiko-outbox-278498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 33/42] drm/vkms: Introduce config for connector
 supported colorspace
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:19:50 +0000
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
- [High] drm/vkms: NULL dereference attaching colorspace property before
  creation
- [Medium] drm/vkms: vkms_connector_init() ignores configured colorspace
  subset
- [Medium] drm/vkms: HDR_OUTPUT_METADATA attached unconditionally to all
  connectors
- [Medium] drm/vkms: leaked vkms_config refcount on __vkms_create()
  error paths
- [Low] drm/vkms: data race on connector type and colorspaces in
  vkms_config_show()
- [Low] drm/vkms: supported_colorspaces kernel-doc contradicts
  validation semantics
--

commit fd98444d9b0cadf177ea3031149af7381b8a4127
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for connector supported colorspace

This commit adds a supported_colorspaces bitmask to vkms_config_connector
with validation and debugfs output, derives it from connector type, and
attaches shared HDMI/DP Colorspace and HDR_OUTPUT_METADATA properties to
VKMS connectors.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 41e69d6502b12..67e0792c21784 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -647,6 +686,10 @@ static int vkms_config_show(struct seq_file *m, void=
 *data)
>  				   drm_get_connector_status_name(vkms_config_connector_get_status(co=
nnector_cfg)));
>  			seq_printf(m, "\ttype=3D%s\n",
>  				   drm_get_connector_type_name(vkms_config_connector_get_type(connec=
tor_cfg)));
> +			seq_puts(m, "\tsupported colorspaces=3D");
> +			show_bitfield(m, vkms_config_connector_get_supported_colorspaces(conn=
ector_cfg),
> +				      drm_get_colorspace_name);
> +			seq_puts(m, "\n");
>  		}
>  	}

[Severity: Low]
Can vkms_config_show() race with vkms_config_connector_set_type() on
connector_cfg->type and connector_cfg->supported_colorspaces?

vkms_config_show() reads both fields with plain loads under RCU read lock
without taking config->lock.  During teardown, device_enabled_store() sets
dev->enabled =3D false and drops config->lock before vkms_destroy_locked()
removes debugfs, allowing connector_type_store() to update both fields
concurrently:

CPU0                            CPU1
                                device_enabled_store()
                                  dev->enabled =3D false
                                  mutex_unlock(&config->lock)
                                  vkms_destroy_locked()
vkms_config_show()
  rcu_read_lock()
  read cfg->type
                                connector_type_store()
                                  mutex_lock(&config->lock)
                                  vkms_config_connector_set_type()
                                    cfg->type =3D ...
                                    cfg->supported_colorspaces =3D ...
  read cfg->supported_colorspaces  <-- data race

This triggers a KCSAN data race and can print a mismatched connector type
and colorspace mask in debugfs.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vk=
ms_config.h
> index 9cf643875820b..057c13386a8ec 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h
> @@ -155,6 +155,10 @@ struct vkms_config_encoder {
>   * @type: Store the type of connector using DRM_MODE_CONNECTOR_* values
>   * @config: The vkms_config this connector belongs to
>   * @status: Status (connected, disconnected...) of the connector
> + * @supported_colorspaces: Bitmask of all the supported colorspaces. Val=
ues
> + *                         are the sames as ones accepted by
> + *                         drm_mode_create_hdmi_colorspace_property() and
> + *                         drm_mode_create_dp_colorspace_property()
>   * @possible_encoders: Array of encoders that can be used with this conn=
ector
>   * @unlinked: Set when the connector was unlinked from config->connectors
>   *            by vkms_config_destroy_connector()

[Severity: Low]
Does this kernel-doc match what valid_connector_colorspaces() and
vkms_connector_init() actually accept?

drm_mode_create_hdmi_colorspace_property() and
drm_mode_create_dp_colorspace_property() treat 0 as selecting all
colorspaces and mask out extra bits like BIT(DRM_MODE_COLORIMETRY_DEFAULT).
Here, 0 disables the Colorspace property and valid_connector_colorspaces()
rejects BIT(DRM_MODE_COLORIMETRY_DEFAULT) or any bit outside
DRM_MODE_HDMI_COLORSPACES / DRM_MODE_DP_COLORSPACES.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index 7264ca84f910f..4ee982f62471b 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c
> @@ -76,6 +76,43 @@ static void vkms_connector_static_cfg_release(struct d=
rm_device *dev, void *res)
>  	vkms_config_connector_put(connector->cfg);
>  }
> =20
> +/**
> + * vkms_connector_init - Common initialization for all vkms connectors
> + * @connector: Already allocated connector
> + * @connector_cfg: Configuration to apply
> + *
> + * Returns: 0 on success, errno on error
> + */
> +static int __must_check vkms_connector_init(struct vkms_connector *conne=
ctor,
> +					    struct vkms_config_connector *connector_cfg)
> +{
> +	int ret =3D 0;
> +
> +	if (vkms_config_connector_get_supported_colorspaces(connector_cfg) &&
> +	    (connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> +	     connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_HDMIB ||
> +	     connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_DisplayPort ||
> +	     connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_eDP)) {
> +		struct vkms_device *vkmsdev =3D drm_device_to_vkms_device(connector->b=
ase.dev);
> +
> +		bool hdmi =3D connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> +			    connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_HDMIB;
> +		connector->base.colorspace_property =3D hdmi ?
> +			vkmsdev->hdmi_colorspace_property :
> +			vkmsdev->dp_colorspace_property;
> +
> +		ret =3D drm_connector_attach_colorspace_property(&connector->base);
> +		if (ret) {
> +			connector->base.colorspace_property =3D NULL;
> +
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Should vkms_connector_init() honor the configured supported_colorspaces
bitmask instead of treating it as a boolean?

vkms_config_connector_set_supported_colorspaces() lets callers configure a
subset of colorspaces, which valid_connector_colorspaces() validates and
vkms_config_show() prints.  Because vkms_connector_init() always attaches
the full device-wide hdmi_colorspace_property or dp_colorspace_property,
any configured subset is silently ignored in the exposed DRM Colorspace
property.  If per-connector subsets are not intended, should
vkms_config_connector_set_supported_colorspaces() be dropped?

> +	drm_connector_attach_hdr_output_metadata_property(&connector->base);
> +
> +	return 0;
> +}

[Severity: Medium]
Is drm_connector_attach_hdr_output_metadata_property() meant to be inside
the if block above?

As written, HDR_OUTPUT_METADATA is attached unconditionally to every VKMS
connector, including virtual connectors and connectors with
supported_colorspaces =3D=3D 0.  That contradicts the commit message and ma=
kes
it impossible to emulate non-HDR displays.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index 816fcf7af24b6..b2daa27daa8dc 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c

[ ... ]

> @@ -212,6 +231,16 @@ static int __vkms_create(struct vkms_config *config)
> =20
>  	vkms_config_register_debugfs(vkms_device);
> =20
> +	vkms_device->hdmi_colorspace_property =3D vkms_create_colorspace_proper=
ty(&vkms_device->drm,
> +						DRM_MODE_HDMI_COLORSPACES);
> +	vkms_device->dp_colorspace_property =3D vkms_create_colorspace_property=
(&vkms_device->drm,
> +					      DRM_MODE_DP_COLORSPACES);

[Severity: High]
Are hdmi_colorspace_property and dp_colorspace_property created too late?

Earlier in __vkms_create(), vkms_modeset_init() -> vkms_output_init() ->
vkms_connector_init_static() -> vkms_connector_init() runs while both
pointers are still NULL.  For any HDMI, DisplayPort, or eDP connector,
vkms_connector_init() copies the NULL pointer into
connector->base.colorspace_property and calls
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which dereferences property->dev and crashes the kernel.

Creating these properties inside vkms_modeset_init() after
drmm_mode_config_init() and before vkms_output_init() would avoid this.

> +	if (!vkms_device->hdmi_colorspace_property ||
> +	    !vkms_device->dp_colorspace_property) {
> +		ret =3D -ENOMEM;
> +		goto out_devres;
> +	}

[Severity: Medium]
Does jumping to out_devres leak the vkms_config reference acquired at the
start of __vkms_create()?

Earlier in __vkms_create(), vkms_device->config =3D no_free_ptr(cfg) disarms
the __free(vkms_config_put) cleanup handler, and out_devres clears
config->dev =3D NULL without calling vkms_config_put().  Because callers do
not call vkms_destroy() when __vkms_create() fails, this error path (and
other post-no_free_ptr() failures) leaks the config reference and prevents
struct vkms_config from ever being freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D33
