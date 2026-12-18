Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055F6606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNjmDPmi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56B7D10E7FE;
	Fri, 18 Dec 2026 19:38:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 089EA10E7FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:38:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B263C40A9D;
 Fri, 18 Dec 2026 19:38:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F6F1F000D9;
 Fri, 18 Dec 2026 19:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622732;
 bh=zvvXBsTW3KZfNfko35Wg7PneLY3wiHvfkc6NnGxqkqU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cNjmDPmiLL3U0++oDMK8bFGUhrEA5IE8K6IZ8GKBmGIkVAuFIiosn14Kn8myIsBVz
 nocLylLGYnhweWmJgqbtdC1A+c+k3kxuB8nU/175+UEzOy3iXhST8b6GRJQuGxeu9s
 9Bp90vhogn6JnENIDwcX/7/Des9V/ysMAldeBjh8NqNqvvuLTlpiV3W03L0EV3IqOs
 U52zNfSJirY8JaQZnOI+Jdl4hIh+cxkh+G55dNsN8JV2mESCLhuCSzl1nPa7yrNoZW
 zLdbxeH9Lrz5D3UFz9iHC1VBoChvrxpJrlsHk/djpvKZYsLcL3xay+XIJ+bEuyGNsh
 /2Cj5cpyyFqUw==
Message-ID: <sashiko-outbox-278542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 41/42] drm/vkms: Add connector parent configuration
 in vkms_config
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:38:52 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/vkms: vkms_config_get() mismatch leaks vkms_config and
  blocks release
- [High] drm/vkms: NULL colorspace property dereference in
  vkms_connector_init()
- [High] drm/vkms: use-after-free on stale connector_cfg->connector
  after destroy
- [Medium] drm/vkms: parent connector destruction creates 3-way kref
  cycle leak
- [Medium] drm/vkms: missing or stale MST PATH property on active child
  connectors
- [Medium] drm/vkms: deadlock and double put in
  vkms_connector_init_static()
- [Medium] drm/vkms: race and clobber on root_cfg->connector in PATH
  property setup
- [Medium] drm/vkms: UAF on plane supported_formats during device
  disable
- [Medium] drm/vkms: static connector enabled check in
  vkms_output_init() mismatch
- [Medium] drm/vkms: lock order inversion in vkms_output_init()
- [Medium] drm/vkms: static connector release clobbers re-enabled
  connector pointer
- [Low] drm/vkms: depth limit mismatch and ignored error in
  build_path_property()
--

commit 6087922555c4a268f69b1bcb88ad20acd2fe9ade
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Add connector parent configuration in vkms_config

This commit adds parent connector and port_id configuration to
vkms_config_connector so VKMS can populate the DRM PATH property for
emulated MST topologies.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index bc9542b60932f..73c634c9da7d3 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -180,7 +180,17 @@ static void vkms_config_release(struct kref *ref)
>  			vkms_config_destroy_encoder(config, encoder_cfg);
> =20
>  		list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connec=
tors, link) {
> -			/* The config is dying: drop the list's reference on each connector */
> +			/*
> +			 * The config is dying: break the parent chain first so parent
> +			 * cycles are reclaimable, then drop the list's reference on
> +			 * each connector.
> +			 */
> +			if (connector_cfg->parent) {
> +				struct vkms_config_connector *parent =3D connector_cfg->parent;
> +
> +				connector_cfg->parent =3D NULL;
> +				vkms_config_connector_put(parent);
> +			}
>  			vkms_config_connector_put(connector_cfg);
>  		}
>  	}

[Severity: Medium]
Can destroying a parent connector while a child still references it form an
unbreakable three-way kref cycle that leaks the entire vkms_config?

When vkms_config_destroy_connector() runs on the parent, it unlinks the par=
ent
and pins config via vkms_config_get(config), while the child in
config->connectors still holds a reference on the parent.  Because
child->parent is only cleared here in vkms_config_release(), calling
vkms_config_destroy(config) leaves config->refcnt nonzero (pinned by the
unlinked parent), so vkms_config_release() never runs and config, child, and
parent all leak.

[ ... ]

> @@ -1186,7 +1238,8 @@ int vkms_config_connector_set_edid(struct vkms_conf=
ig_connector *connector_cfg,
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_set_edid);
> =20
> -void vkms_config_destroy_connector(struct vkms_config_connector *connect=
or_cfg)
> +void vkms_config_destroy_connector(struct vkms_config *config,
> +				   struct vkms_config_connector *connector_cfg)
>  {
>  	/*
>  	 * Pin the config, then unlink and drop the list's reference. If this
> @@ -1195,13 +1248,79 @@ void vkms_config_destroy_connector(struct vkms_co=
nfig_connector *connector_cfg)
>  	 * nor free the config (pinned). list_del_rcu() because a concurrent
>  	 * dump may still be walking this connector.
>  	 */
> -	vkms_config_get(connector_cfg->config);
> +	vkms_config_get(config);
>  	list_del_rcu(&connector_cfg->link);
>  	connector_cfg->unlinked =3D true;

[Severity: High]
Does this vkms_config_get(config) leak a reference on config on every
destroyed connector and prevent vkms_config_release() from ever running?

vkms_config_create_connector() already takes a reference on config while
config->connectors holds the initial reference on connector_cfg, which form=
s a
config <-> connector_cfg cycle whenever vkms_config_destroy() is called with
connectors still attached (making the new parent-chain cleanup loop in
vkms_config_release() unreachable).

Even when connectors are explicitly destroyed first via
vkms_config_destroy_connector(), this second vkms_config_get(config) has no
matching put because vkms_config_connector_release() calls
vkms_config_put(connector_cfg->config) only once, leaking one config
reference per destroyed connector.  If vkms_config_get(config) is dropped f=
rom
vkms_config_create_connector(), vkms_config_connector_release() should also
guard vkms_config_put() with connector_cfg->unlinked so linked connectors
released from vkms_config_release() do not decrement an already-zero refcou=
nt.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index fd818345a927d..363dc662e07ed 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -1490,7 +1490,7 @@ static void connector_release(struct config_item *i=
tem)
>  			if (connector->dev->enabled && connector_cfg->dynamic && connector_cf=
g->enabled)
>  				to_remove =3D connector_cfg->connector;
> =20
> -			vkms_config_destroy_connector(connector->config);
> +			vkms_config_destroy_connector(connector->dev->config, connector->conf=
ig);
> =20
>  			kfree(connector);
>  		}

[Severity: Medium]
In vkms_configfs.c, can clearing dev->enabled before vkms_destroy_locked() =
in
device_enabled_store() cause a use-after-free on plane_cfg->supported_forma=
ts
in vkms_config_show()?

device_enabled_store() sets dev->enabled =3D false and drops config->lock b=
efore
calling vkms_destroy_locked(), which blocks in drm_dev_unregister() waiting
for active debugfs readers in vkms_config_show().  While that reader runs
under rcu_read_lock() without config->lock or dev_lock, a concurrent
plane_supported_formats_store() sees dev->enabled =3D=3D false and frees
plane_cfg->supported_formats immediately without an RCU grace period:

CPU0                              CPU1
device_enabled_store(0)
  lock(&config->lock)
  dev->enabled =3D false
  unlock(&config->lock)
  vkms_destroy_locked()
    drm_dev_unregister()
      /* waits for debugfs */
                                  vkms_config_show()
                                    rcu_read_lock()
                                  plane_supported_formats_store()
                                    lock(&config->lock)
                                    vkms_config_plane_remove_all_formats()
                                      kfree(plane_cfg->supported_formats)
                                  show_formats()
                                    formats[i]  <-- use-after-free

Clearing dev->enabled only after vkms_destroy_locked() completes, or
RCU-deferring supported_formats frees, would close this window.

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index ccc76efd80479..4282dfc797245 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c
> @@ -3,11 +3,94 @@
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_edid.h>
>  #include <drm/drm_managed.h>
> +#include <drm/drm_print.h>
>  #include <drm/drm_probe_helper.h>
> =20
>  #include "vkms_config.h"
>  #include "vkms_connector.h"
> =20
> +/**
> + * vkms_connector_build_path_property() - Build the PATH property string=
 for MST connectors
> + * @connector: The connector to build the PATH property for
> + * @connector_cfg: The connector configuration
> + *
> + * The PATH property format is:
> + *     mst:<drm object ID of root connector>-<dash-separated list of por=
t_id>
> + * For nested MST connectors, this builds the full path like mst:45-2-3-=
4-2
> + */
> +static void vkms_connector_build_path_property(struct vkms_connector *co=
nnector,
> +						       const struct vkms_config_connector *connector_cfg)
> +{
> +	const struct vkms_config_connector *current_cfg =3D connector_cfg;
> +	const struct vkms_config_connector *root_cfg =3D NULL;
> +	struct vkms_connector *root_connector =3D NULL;
> +	char path[128]; /* Increased size for nested MST paths */
> +	int len =3D 0;
> +	u8 port_ids[16]; /* Max 16 levels of nesting */
> +	int port_count =3D 0;
> +	int i;
> +
> +	if (!vkms_config_connector_get_parent(connector_cfg))
> +		return;

[Severity: Medium]
Can active child connectors end up with either an unpopulated PATH property
(blob ID 0) or a stale MST PATH blob pointing to a removed root connector?

First, when a static parent connector has enabled set to false before device
creation, valid_connector_parents() still accepts the configuration because=
 it
treats static connectors as enabled, while vkms_output_init() skips creating
the static parent and leaves root_cfg->connector NULL.  An enabled child
attached to it still gets path_property attached in vkms_connector_init(), =
and
vkms_connector_build_path_property() then returns early on
!root_cfg->connector, leaving PATH at 0.

Second, when a parent connector is destroyed via
vkms_config_destroy_connector() or unlinked from configfs while a child is
active, no active child has its DRM PATH property cleared or updated, and t=
his
early return on !vkms_config_connector_get_parent(connector_cfg) leaves any
existing connector->base.path_blob_ptr untouched.

> +	while (current_cfg) {
> +		if (!vkms_config_connector_get_parent(current_cfg)) {
> +			root_cfg =3D current_cfg;
> +			break;
> +		}
> +
> +		/*
> +		 * Hard cap on the chain depth: parent links are validated when
> +		 * the configuration is checked, but this walk can run while
> +		 * the parent links are being modified concurrently (hot-add runs
> +		 * outside config->lock), so a loop would spin forever here.
> +		 * 16 levels matches the MST nesting limit of port_ids[].
> +		 */
> +		if (port_count >=3D ARRAY_SIZE(port_ids)) {
> +			DRM_ERROR("vkms: connector parent chain deeper than %zu levels, possi=
ble loop\n",
> +				  ARRAY_SIZE(port_ids));
> +			return;
> +		}
> +
> +		port_ids[port_count++] =3D current_cfg->port_id;
> +
> +		current_cfg =3D vkms_config_connector_get_parent(current_cfg);
> +	}
> +
> +	if (!root_cfg || !root_cfg->connector)
> +		return;
> +
> +	root_connector =3D root_cfg->connector;
> +
> +	len =3D snprintf(path, sizeof(path), "mst:%d", root_connector->base.bas=
e.id);

[Severity: Medium]
Can reading root_cfg->connector twice here without config->lock or READ_ONC=
E()
race with vkms_connector_static_cfg_release() and dereference a NULL pointe=
r?

During runtime hot-add, connector_enabled_store() calls
vkms_connector_hot_add() -> vkms_connector_build_path_property() holding
dev_lock without config->lock.  Meanwhile, if a previous vkms_device instan=
ce
was disabled while userspace kept its DRM fd open and the device was
re-enabled, closing the old fd runs vkms_connector_static_cfg_release() und=
er
config->lock without dev_lock and clears connector->cfg->connector =3D NULL:

CPU0                              CPU1
connector_enabled_store(1)
  lock(&config->dev_lock)
  vkms_connector_hot_add()
    vkms_connector_build_path_property()
      if (!root_cfg->connector)
                                  drm_dev_release() /* old fd closed */
                                    vkms_connector_static_cfg_release()
                                      lock(&config->lock)
                                      connector->cfg->connector =3D NULL
                                      unlock(&config->lock)
      root_connector =3D root_cfg->connector
      root_connector->base.base.id  <-- NULL pointer dereference

> +	for (i =3D port_count - 1; i >=3D 0; i--) {
> +		int added =3D snprintf(path + len, sizeof(path) - len,
> +				     "-%u", port_ids[i]);
> +		if (added < 0 || len + added >=3D sizeof(path))
> +			return;
> +		len +=3D added;
> +	}
> +
> +	drm_connector_set_path_property(&connector->base, path);
> +}

[Severity: Low]
Does the 16-level cap on port_ids[] disagree with valid_connector_parents(),
and should the return value of drm_connector_set_path_property() be checked?

valid_connector_number() allows up to 31 connectors and
valid_connector_parents() accepts acyclic chains up to 30 hops, so a valid
chain deeper than 16 hops passes validation, attaches path_property with va=
lue
0, and then fails here with a misleading possible-loop error.  In addition,
drm_connector_set_path_property() can fail with -ENOMEM when allocating the
property blob, which is silently ignored and leaves PATH unset.

> +/**
> + * vkms_connector_update_path_properties() - Update PATH properties for =
all connectors
> + * @vkmsdev: VKMS device
> + *
> + * This should be called after all connectors are created to ensure pare=
nt connectors
> + * have valid DRM object IDs.
> + */
> +void vkms_connector_update_path_properties(struct vkms_device *vkmsdev)
> +{
> +	struct vkms_config_connector *connector_cfg;
> +
> +	vkms_config_for_each_connector(vkmsdev->config, connector_cfg)
> +		if (connector_cfg->connector)
> +			vkms_connector_build_path_property(connector_cfg->connector, connecto=
r_cfg);
> +}

[Severity: High]
Can connector_cfg->connector be a dangling pointer here for dynamic connect=
ors
after a device teardown, causing a slab use-after-free?

vkms_connector_static_cfg_release() was updated to clear
connector->cfg->connector =3D NULL, but vkms_connector_dynamic_destroy() st=
ill
frees the dynamic vkms_connector without clearing it:

drivers/gpu/drm/vkms/vkms_connector.c:vkms_connector_dynamic_destroy() {
	...
	if (vkms_connector->cfg)
		vkms_config_connector_put(vkms_connector->cfg);
	kfree(vkms_connector);
}

When a device is destroyed via vkms_destroy(), vkms_connector_hot_remove() =
is
bypassed and connector_cfg->connector stays non-NULL pointing to freed memo=
ry.
If that dynamic child connector is then disabled before re-enabling the
device, vkms_output_init() skips recreating it and
vkms_connector_update_path_properties() passes the freed vkms_connector into
drm_connector_set_path_property().

[ ... ]

> @@ -165,9 +241,25 @@ static int __must_check vkms_connector_init(struct v=
kms_connector *connector,
>  	if (connector_cfg->type =3D=3D DRM_MODE_CONNECTOR_VIRTUAL)
>  		drm_connector_attach_edid_property(&connector->base);
> =20
> +	if (vkms_config_connector_get_parent(connector_cfg))
> +		drm_object_attach_property(&connector->base.base,
> +					   connector->base.dev->mode_config.path_property, 0);
> +
>  	return 0;
>  }

[Severity: High]
Does vkms_connector_init() dereference a NULL colorspace property whenever a
device is created with an enabled HDMI-A, HDMI-B, DisplayPort, or eDP
connector?

In __vkms_create(), vkms_modeset_init() runs before the shared colorspace
properties are created:

drivers/gpu/drm/vkms/vkms_drv.c:__vkms_create() {
	...
	ret =3D vkms_modeset_init(vkms_device);
	...
	vkms_device->hdmi_colorspace_property =3D vkms_create_colorspace_property(=
&vkms_device->drm,
						DRM_MODE_HDMI_COLORSPACES);
	vkms_device->dp_colorspace_property =3D vkms_create_colorspace_property(&v=
kms_device->drm,
					      DRM_MODE_DP_COLORSPACES);
	...
}

Because vkms_config_connector_set_type() sets a non-zero supported_colorspa=
ces
mask for those connector types, vkms_connector_init() copies the still-NULL
property pointer into connector->base.colorspace_property and calls
drm_connector_attach_colorspace_property(), which crashes dereferencing
property->dev in drm_object_attach_property().  Creating the shared colorsp=
ace
properties inside vkms_modeset_init() before vkms_output_init() would avoid
this.

> +static void vkms_connector_static_cfg_release(struct drm_device *dev, vo=
id *res)
> +{
> +	struct vkms_connector *connector =3D res;
> +
> +	if (connector->cfg) {
> +		scoped_guard(mutex, &connector->cfg->config->lock)
> +			connector->cfg->connector =3D NULL;
> +		vkms_config_connector_put(connector->cfg);
> +		connector->cfg =3D NULL;
> +	}
> +}

[Severity: Medium]
Can a delayed vkms_connector_static_cfg_release() from a previous device
instance clobber the live connector->cfg->connector pointer of a re-enabled
device?

Because drmm release actions run when the last drm_device reference drops,
disabling and re-enabling a VKMS device while userspace still holds an open
DRM fd leaves the old static connector's release deferred.  When the old fd
closes, this callback unconditionally sets connector->cfg->connector =3D NU=
LL
without checking whether connector->cfg->connector =3D=3D connector, wiping=
 out
the newly re-enabled device's live connector pointer and breaking MST PATH
generation for later hot-added child connectors.

>  struct vkms_connector *vkms_connector_init_static(struct vkms_device *vk=
msdev,
>  						  struct vkms_config_connector *connector_cfg)
>  {
> @@ -194,8 +286,12 @@ struct vkms_connector *vkms_connector_init_static(st=
ruct vkms_device *vkmsdev,
>  	vkms_config_connector_get(connector_cfg);
>  	ret =3D drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
>  				       connector);
> -	if (ret)
> +	if (ret) {
> +		/* The release action was not registered: drop the kref here */
> +		connector->cfg =3D NULL;
> +		vkms_config_connector_put(connector_cfg);
>  		return ERR_PTR(ret);
> +	}

[Severity: Medium]
Does an allocation failure in drmm_add_action_or_reset() cause both a
recursive self-deadlock on config->lock and a double put on connector_cfg?

When __drmm_add_action() fails, drmm_add_action_or_reset() invokes
vkms_connector_static_cfg_release() synchronously on the same thread before
returning the error.  vkms_connector_init_static() is called from
vkms_output_init() with config->lock already held, so acquiring config->lock
inside vkms_connector_static_cfg_release() immediately deadlocks.

Even without the deadlock, vkms_connector_static_cfg_release() already calls
vkms_config_connector_put(connector->cfg), so the added
vkms_config_connector_put(connector_cfg) in the error branch drops the
reference a second time and can prematurely free connector_cfg while it is
still linked in config->connectors.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vk=
ms_output.c
> index bd490ff81eab2..a199b18f683f0 100644
> --- a/drivers/gpu/drm/vkms/vkms_output.c
> +++ b/drivers/gpu/drm/vkms/vkms_output.c
> @@ -100,20 +100,37 @@ int vkms_output_init(struct vkms_device *vkmsdev)
>  			struct vkms_config_encoder *possible_encoder;
>  			unsigned long idx =3D 0;
> =20
> -			connector_cfg->connector =3D vkms_connector_init_static(vkmsdev, conn=
ector_cfg);
> -			if (IS_ERR(connector_cfg->connector)) {
> -				DRM_ERROR("Failed to init connector\n");
> -				return PTR_ERR(connector_cfg->connector);
> -			}
> +			if (connector_cfg->enabled) {
> +				struct vkms_connector *conn;
> =20
> -			vkms_config_connector_for_each_possible_encoder(connector_cfg,
> -									idx,
> -									possible_encoder) {
> -				ret =3D drm_connector_attach_encoder(&connector_cfg->connector->base,
> -								   possible_encoder->encoder);
> -				if (ret) {
> -					DRM_ERROR("Failed to attach connector to encoder\n");
> -					return ret;
> +				conn =3D vkms_connector_init_static(vkmsdev, connector_cfg);
> +				if (IS_ERR(conn)) {
> +					DRM_ERROR("Failed to init connector\n");
> +					return PTR_ERR(conn);
> +				}
> +
> +				connector_cfg->connector =3D conn;

[Severity: Medium]
Should static connectors be skipped when connector_cfg->enabled is false?

struct vkms_config_connector documents @enabled as applying only when @dyna=
mic
is true, and both connector_is_enabled() in vkms_configfs.c and
valid_connector_parents() in this commit treat static connectors as always
enabled.  Skipping creation here (which is also not mentioned in the commit
message) lets a static connector with enabled set to 0 before device creati=
on
pass validation without being instantiated, leaving any attached child's PA=
TH
property at 0 while configfs still rejects edits to that static connector w=
ith
-EBUSY.

> +				vkms_config_connector_for_each_possible_encoder(connector_cfg,
> +										idx,
> +										possible_encoder) {
> +					/*
> +					 * Device creation time: the device is not registered
> +					 * yet, so no modeset can be in flight and no other
> +					 * thread can hold mode_config.mutex on this device
> +					 * (dev_lock serializes configfs against this path).
> +					 * Taking it here keeps the connector->encoder
> +					 * accesses under the same lock as the atomic path,
> +					 * uniformly with the runtime attach paths.
> +					 */
> +					scoped_guard(mutex, &dev->mode_config.mutex)
> +						ret =3D drm_connector_attach_encoder(
> +							&connector_cfg->connector->base,
> +							possible_encoder->encoder);
> +					if (ret) {
> +						DRM_ERROR("Failed to attach connector to encoder\n");
> +						return ret;
> +					}
>  				}

[Severity: Medium]
Does taking dev->mode_config.mutex here inside config->lock invert the lock
ordering with connector probing and hot-remove, triggering a lockdep warnin=
g?

vkms_output_init() holds config->lock across its entire body (including this
new scoped_guard and the later vkms_connector_hot_add() call), whereas
vkms_connector_detect() and vkms_connector_hot_remove() acquire config->lock
while already holding dev->mode_config.mutex:

CPU0                              CPU1
----                              ----
lock(&config->lock)
                                  lock(&dev->mode_config.mutex)
lock(&dev->mode_config.mutex)
                                  lock(&config->lock)

 *** DEADLOCK ***

CPU0: vkms_output_init()
CPU1: drm_helper_probe_single_connector_modes() -> vkms_connector_detect()

Because lockdep tracks ordering per lock class across devices, this trigger=
s a
circular locking dependency splat on CONFIG_PROVE_LOCKING kernels during
normal device initialization followed by the first connector probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D41
