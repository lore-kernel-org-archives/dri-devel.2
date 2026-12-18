Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE6606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvtKACq2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57C2710E829;
	Fri, 18 Dec 2026 19:39:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4664F10F20B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:39:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7DAC8612B7;
 Fri, 18 Dec 2026 19:39:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255261F000DA;
 Fri, 18 Dec 2026 19:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622753;
 bh=D1GsMvxmEGbmL8DjJLODUXWXf66khZvh0zXAMid+WXE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SvtKACq2YLpEVve/X9jfEbFw7NijFIrNmbq8iaISEcye2Nw1SOQPsS2aMW0wl7IE9
 RHHJpwCPaV2tLI9O7V2GUl2mA+e1XLUuaUF3kYglmtrcTNSbdT5ox1GW1VMdxAOmV9
 Jjg4XoG/0DwdHi1nZFNNOaZWlm6Zwk6zNGEi8Hr0DWwSw3hK/qYLe8GfYS6NGucyJu
 szrq9DW5F7GHurIgP3hfELnmVheev4Py3qvOuWaQbl39AsouXt/mp1Cki23Ilg0N3L
 zA3qytNZ+M2anuvhSuXtY/dZYHvErysMpIh5MjFCx4zMnShH3fKG4byDueaEiTPXdi
 HIbj5jtQh9IOQ==
Message-ID: <sashiko-outbox-278543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 42/42] drm/vkms: Add ConfigFS interface for connector
 parent and port_id
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:39:12 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/vkms: vkms_config kref leak in connector create and destroy
  paths
- [High] drm/vkms: NULL dereference from late colorspace init in
  __vkms_create()
- [High] drm/vkms: dangling connector pointer in
  vkms_connector_dynamic_destroy()
- [Medium] drm/vkms: parent drop_link leaves stale DRM PATH on enabled
  connectors
- [Medium] drm/vkms: missing 16-level parent depth check breaks MST PATH
  property
- [Medium] drm/vkms: disabled static connector breaks parent validation
  and PATH property
- [Medium] drm/vkms: double put and deadlock on error in
  vkms_connector_init_static()
- [Low] drm/vkms: ABI docs contradict allow_link() parent cycle
  rejection
- [Low] drm/vkms: vkms.rst teardown omits removing connector parent
  symlinks
- [Low] drm/vkms: invalid Fixes trailer with unknown same-series commit
  SHA
- [Low] drm/vkms: use u32 for colorspaces in
  connector_supported_colorspaces_show()
--

commit ec8be3ada0bfa2ed1b907d4d476498cbaed4aee8
Author: Louis Chauvet <louis.chauvet@bootlin.com>

> drm/vkms: Add ConfigFS interface for connector parent and port_id
>
> Add the parent and port_id configuration for a connector.
>
> - port_id can contain any u8 value
> - parent can contain at most one symlink to an other connector.
>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
>
> Fixes: bc4d0b3bfa75d35d1588cce1378e32ed416a0211 ("drm/vkms: Introduce con=
figfs for dynamic connector creation")

[Severity: Low]
The Fixes: tag references a 40-character SHA that cannot be resolved in the
repository, and commit "drm/vkms: Introduce configfs for dynamic connector
creation" is an earlier unmerged patch in this series.  Since this commit
adds a new ConfigFS feature rather than fixing a mainline regression, should
the Fixes: trailer be removed?

> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/=
testing/configfs-vkms
> index eb0f7369186ce..3593760b0dfe2 100644
> --- a/Documentation/ABI/testing/configfs-vkms
> +++ b/Documentation/ABI/testing/configfs-vkms

[ ... ]

> +	Creating a link that forms a parent cycle (A becoming the
> +	parent of B while B is already the parent of A) is accepted,
> +	but such a cycle is rejected when the device is enabled,
> +	during configuration validation (-EINVAL).

[Severity: Low]
Does this contradict connector_parent_connector_allow_link()?  That callback
calls vkms_config_connector_parent_cycle() and rejects self-links and parent
cycles with -EINVAL immediately at symlink creation time rather than
deferring to device enable.

> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 31569421d8f57..381aa9d81644e 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst

[ ... ]

> +To emulate DP MST, link a connector to a parent connector (the parent/ch=
ild
> +relationship is exposed through the PATH property)::
> +
> +  sudo ln -s /config/vkms/my-vkms/connectors/connector0 /config/vkms/my-=
vkms/connectors/connector1/parent/connector0

[Severity: Low]
Should the teardown example below also remove
/config/vkms/my-vkms/connectors/*/parent/* before rmdir?  Because
configfs_detach_prep() fails rmdir with -EBUSY while a target item still has
active symlinks, following the documented setup and teardown steps fails on
rmdir /config/vkms/my-vkms/connectors/*.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 363dc662e07ed..a89da9e0e443c 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c

[ ... ]

> +	scoped_guard(mutex, &connector->dev->config->lock) {
> +		if (connector->dev->enabled && connector_is_enabled(connector->config))
> +			return -EBUSY;
> +
> +		vkms_config_connector_set_port_id(connector->config, port_id);
> +	}

[Severity: Medium]
Does connector_is_enabled() mishandle static connectors that were disabled
before device enable?  connector_enabled_store() allows setting enabled to
false on a static connector while the device is disabled, but
connector_is_enabled() returns true whenever !connector_cfg->dynamic, so
port_id writes and parent links fail with -EBUSY even though
vkms_output_init() never created a DRM connector for it.

The same check in valid_connector_parents() lets an enabled child pass
validation with a disabled static parent, after which
vkms_connector_build_path_property() returns early on !root_cfg->connector
and leaves the child with an empty PATH property (blob ID 0).

>  CONFIGFS_ATTR(connector_, status);
>  CONFIGFS_ATTR(connector_, type);
>  CONFIGFS_ATTR_RO(connector_, supported_colorspaces);

[Severity: Low]
Should colorspaces in connector_supported_colorspaces_show() be u32 instead
of int?  vkms_config_connector_get_supported_colorspaces() returns a u32
bitmask and sprintf() formats it with %u.

[Severity: High]
Will enabling a device with an HDMI-A, HDMI-B, DisplayPort, or eDP connector
trigger a NULL pointer dereference in drm_object_attach_property()?  In
__vkms_create(), vkms_modeset_init() runs before the shared colorspace
properties are created:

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

When vkms_connector_init() attaches the colorspace property for those
connector types, connector->base.colorspace_property is still NULL, and
drm_object_attach_property() unconditionally dereferences property->dev.
Creating the shared colorspace properties before vkms_modeset_init() would
avoid the crash.

[ ... ]

> +			/*
> +			 * Reject self-links and parent chains that would form a
> +			 * loop: vkms_connector_build_path_property() walks the
> +			 * parent chain and would spin forever on a cycle.
> +			 */
> +			if (vkms_config_connector_parent_cycle(connector_cfg, parent_cfg))
> +				return -EINVAL;
> +
> +			vkms_config_connector_attach_parent(connector_cfg,
> +							    parent_cfg);

[Severity: Medium]
Should parent chain depth be capped at 16 levels here or in
valid_connector_parents()?  valid_connector_number() allows up to 31
connectors per device, and neither connector_parent_connector_allow_link()
nor valid_connector_parents() enforces the documented 16-level nesting limi=
t.

When a chain deeper than 16 levels is enabled,
vkms_connector_build_path_property() hits the 16-entry port_ids array limit,
logs a misleading loop DRM_ERROR, and returns without setting the PATH blob,
leaving the attached PATH property unset (0).

[ ... ]

> +	scoped_guard(mutex, &connector->dev->config->dev_lock)
> +		scoped_guard(mutex, &connector->dev->config->lock)
> +			vkms_config_connector_attach_parent(connector_cfg, NULL);

[Severity: Medium]
Can unlinking a parent symlink while the device and connector are enabled
leave stale DRM PATH properties?  Unlike
connector_possible_encoders_drop_link(), this callback does not update live
DRM state on the connector or its descendants, and
vkms_connector_build_path_property() returns early without clearing an
existing PATH property when no parent is set.

Once parent is cleared, valid_connector_parents() no longer prevents
disabling the former parent, so live descendants can keep exposing PATH
values referencing a destroyed parent DRM ID while newly hot-added
descendants compute PATH values rooted at the detached connector instead.

[ ... ]

> @@ -1676,6 +1793,10 @@ static struct config_group *make_connector_group(s=
truct config_group *group,
>  		config_group_init_type_name(&connector->possible_encoders_group,
>  					    "possible_encoders",
>  					    &connector_possible_encoders_group_type);
> +		config_group_init_type_name(&connector->parent_group,
> +					    "parent",
> +					    &connector_parent_group_type);
> +		configfs_add_default_group(&connector->parent_group, &connector->group=
);
>  		configfs_add_default_group(&connector->possible_encoders_group,
>  					   &connector->group);
>  	}

[Severity: High]
Does the connector create/destroy lifecycle permanently leak struct
vkms_config?  vkms_config_create_connector() calls vkms_config_get(config)
when adding connector_cfg to config->connectors (forming a kref cycle if
vkms_config_destroy() runs first), and vkms_config_destroy_connector() calls
vkms_config_get(config) a second time without a matching vkms_config_put():

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_destroy_connector() {
    ...
	vkms_config_get(config);
	list_del_rcu(&connector_cfg->link);
    ...
	vkms_config_connector_put(connector_cfg);
}

Since vkms_config_connector_release() only drops one reference on config,
every destroyed connector leaks a reference on config->refcnt, so
vkms_config_release() never runs and the entire vkms_config and its child
objects are leaked.

[Severity: Medium]
Does the error path in vkms_connector_init_static() self-deadlock on
config->lock and double-put connector_cfg?  vkms_output_init() holds
config->lock across the call to vkms_connector_init_static(), so if
drmm_add_action_or_reset() fails, __drmm_add_action_or_reset() immediately
runs vkms_connector_static_cfg_release(), which tries to re-acquire
config->lock and already drops the connector_cfg kref before the error
branch calls vkms_config_connector_put(connector_cfg) a second time.

[Severity: High]
Can vkms_connector_dynamic_destroy() leave a dangling
connector_cfg->connector pointer that causes a use-after-free on device
re-enable?  Unlike vkms_connector_hot_remove(),
vkms_connector_dynamic_destroy() frees vkms_connector without clearing
vkms_connector->cfg->connector.

If a device with an enabled dynamic child connector linked to a parent is
disabled, the child is set to enabled=3D0 while the device is off, and the
device is re-enabled, vkms_output_init() skips creating the child and
vkms_connector_update_path_properties() calls
vkms_connector_build_path_property() on the freed vkms_connector.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D42
