Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ACA606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnMnB2ZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3699D113A35;
	Fri, 18 Dec 2026 19:40:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40A58113A5B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:40:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0FF3241A12;
 Fri, 18 Dec 2026 19:40:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3011F000D9;
 Fri, 18 Dec 2026 19:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622821;
 bh=G3u7p4cLX7VjGN6T0EwTUM58i4jcP7+uTXNcH1qEV3Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bnMnB2ZTuQtBeTng460hUcVLODgPw5KjVCK+7R/T0TzqcBnsFA7UVwhk3002McxU1
 T3qgUW5qDY7fDRyudAHyTo2S1CRl6Ki23JksD1VQWGcAsJrnFtsTWaSTSUea3RJ7pn
 vcoBXaYKvlmhfBz1ZioPI7s6qScilBNJZZZlh78ku3ZQqWEo8I4nYhoAaHQqjr/AWq
 E+/4XnvhekUbIIdHSAGj8MbBdTxMwO8h3PUDqxjqJlweiKopqtuQLp7wCnitLQA0gs
 OphKaMXexpwXz/IKETO8PN0d8CPMdiryClfFJOy/7Fczpxn4glssjFUCfPVT4zUUxR
 sfhmhpJ4euKmg==
Message-ID: <sashiko-outbox-278548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 40/42] drm/vkms: Introduce configfs for dynamic
 connector creation
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:40:21 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/vkms: unbalanced vkms_config_get() leaks vkms_config on
  connector teardown
- [High] drm/vkms: circular lock order in vkms_connector_hot_add()
- [High] drm/vkms: NULL colorspace_property dereference in
  __vkms_create()
- [High] drm/vkms: vkms_connector_dynamic_destroy() leaves dangling
  cfg->connector
- [Medium] drm/vkms: static connectors with enabled=3D0 bypass validation
  and link guards
- [Medium] drm/vkms: missing connector_is_enabled() in
  connector_edid_enabled_store()
- [Medium] drm/vkms: missing hotplug event when hot-removing active
  dynamic connector
- [Medium] drm/vkms: race on connector->possible_encoders overflows
  userspace buffer
- [Medium] drm/vkms: connector_enabled_store() validation blocks dynamic
  hot-remove
- [Medium] drm/vkms: make_connector_group() misses dev_lock and races
  device enable
- [Medium] drm/vkms: race in hot encoder attach/detach vs atomic commit
  and getconnector
- [Medium] drm/vkms: leaked vkms_config reference on __vkms_create()
  error paths
- [Medium] drm/vkms: lock order inversion in vkms_output_init() on
  dynamic connectors
- [Low] drm/vkms: unresolvable Fixes trailer SHA referencing same-series
  commit
--

commit f038ee3c7f2013fb1343cb4e6d34c96b4467381c
Author: Louis Chauvet <louis.chauvet@bootlin.com>

> drm/vkms: Introduce configfs for dynamic connector creation
>
> DRM allows the connector to be created after the device. To allow
> emulating this, add two configfs attributes to the connector.
>
> Using the dynamic attribute you can set if a connector will be dynamic or
> not.
> Using the enabled attribute, you can set at runtime if a dynamic connector
> is present or not.
>
> Co-developed-by: Jos=C3=A9 Exp=C3=B3sito <jose.exposito89@gmail.com>
> Signed-off-by: Jos=C3=A9 Exp=C3=B3sito <jose.exposito89@gmail.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
>
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock =
to protect creation/deletion of vkms devices")

[Severity: Low]
Should this Fixes trailer be removed?  The 40-character SHA
e822da2d6a205b79429509e111415a0a04864c05 cannot be resolved in the
repository and points to a pre-rebase version of commit "drm/vkms: Add
dev_lock to protect creation/deletion of vkms devices" from this same
series, while this patch introduces a new feature rather than fixing an
upstream regression.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index a238405a7c9cd..bc9542b60932f 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -462,9 +462,10 @@ static bool valid_connector_possible_encoders(const =
struct vkms_config *config)
>  	struct vkms_config_connector *connector_cfg;
> =20
>  	vkms_config_for_each_connector(config, connector_cfg) {
> -		if (xa_empty(&connector_cfg->possible_encoders)) {
> +		if (vkms_config_connector_is_enabled(connector_cfg) &&
> +			xa_empty(&connector_cfg->possible_encoders)) {
>  			drm_info(dev,
> -				 "All connectors must have at least one possible encoder\n");
> +				 "Enabled connectors must have at least one possible encoder\n");
>  			return false;
>  		}
>  	}

[Severity: Medium]
Can a static connector with enabled=3D0 bypass this validation and the
runtime link guards?

While the device is disabled, connector_enabled_store() allows setting
enabled=3D0 on a static connector (and connector_dynamic_store() allows
clearing dynamic to 0 while enabled is 0).  In vkms_configfs.c,
connector_is_enabled() treats static connectors as always enabled
(!dynamic || enabled), matching vkms_output_init(), whereas
vkms_config_connector_is_enabled() returns raw connector_cfg->enabled.

A static connector with enabled=3D0 therefore skips the empty
possible_encoders check here and gets created live in vkms_output_init()
with zero encoders, and connector_possible_encoders_allow_link() (which
checks raw connector_cfg->enabled) bypasses its -EBUSY check for it.  A
later patch in this series guards static connector creation in
vkms_output_init() on connector_cfg->enabled, but the split between
connector_is_enabled() and vkms_config_connector_is_enabled() remains.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 1d55930a9f94a..fd818345a927d 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c

[ ... ]

> @@ -1145,7 +1163,7 @@ static ssize_t connector_type_store(struct config_i=
tem *item,
>  	}
> =20
>  	scoped_guard(mutex, &connector->dev->config->lock) {
> -		if (connector->dev->enabled)
> +		if (connector->dev->enabled && connector_is_enabled(connector->config))
>  			return -EBUSY;
> =20
>  		vkms_config_connector_set_type(connector->config, val);

[Severity: High]
Does enabling a device with an HDMI-A, HDMI-B, DisplayPort, or eDP
connector cause a NULL pointer dereference in __vkms_create()?

In __vkms_create(), vkms_modeset_init() initializes static and
initially-enabled dynamic connectors before the colorspace properties are
created:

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

For those connector types, vkms_connector_init() copies the still-NULL
property pointer into connector->base.colorspace_property and calls
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which unconditionally dereferences property->dev.

[ ... ]

> @@ -1263,6 +1281,7 @@ static ssize_t connector_edid_store(struct config_i=
tem *item,
>  				return ret;
> =20
>  			trigger_hotplug =3D connector->dev->enabled &&
> +					  connector_is_enabled(connector->config) &&
>  					  vkms_config_connector_get_status(connector->config) !=3D
>  					  connector_status_disconnected;
>  			vkmsdev =3D connector->dev->config->dev;

[Severity: Medium]
Should connector_edid_enabled_store() also check
connector_is_enabled(connector_cfg) before setting trigger_hotplug?

A newly created dynamic connector on an enabled device starts with
status=3Dconnected and enabled=3Dfalse, so writing edid_enabled before
enabling the connector fires a spurious DRM hotplug event when no DRM
connector exists yet.

Also, Documentation/ABI/testing/configfs-vkms for edid and edid_enabled
still states that hotplug triggers whenever the device is enabled and
status is not disconnected, omitting the connector-enabled requirement.

> @@ -1279,11 +1298,161 @@ static ssize_t connector_edid_store(struct confi=
g_item *item,
>  	return count;
>  }
> =20
> +static ssize_t connector_enabled_show(struct config_item *item, char *pa=
ge)
> +{

[ ... ]

> +	scoped_guard(mutex, &connector->dev->config->dev_lock) {
> +		scoped_guard(mutex, &connector->dev->config->lock) {
> +			if (!connector->dev->enabled) {
> +				vkms_config_connector_set_enabled(connector_cfg, enabled);
> +				return count;
> +			}

[Severity: High]
Can disabling a dynamic connector while the device is disabled leave a
dangling connector_cfg->connector pointer that triggers a use-after-free?

When a device with an enabled dynamic connector is disabled,
drm_mode_config_cleanup() runs vkms_connector_dynamic_destroy(), which
frees the struct vkms_connector without clearing
vkms_connector->cfg->connector.  Writing enabled=3D0 here while the device
is disabled preserves that stale pointer, and vkms_output_init() skips
recreating disabled dynamic connectors when the device is re-enabled.

Once commit "drm/vkms: Add connector parent configuration in vkms_config"
and commit "drm/vkms: Add ConfigFS interface for connector parent and
port_id" add vkms_connector_update_path_properties() at the end of
vkms_output_init(), re-enabling the device dereferences that freed
vkms_connector (and its freed drm_device) whenever
connector_cfg->connector is non-NULL.  Clearing connector->cfg->connector
in vkms_connector_dynamic_destroy() would need to account for the error
path in vkms_connector_hot_add() when called from vkms_output_init() with
config->lock already held.

[ ... ]

> +			vkms_config_connector_set_enabled(connector_cfg, enabled);
> +
> +			if (!vkms_config_is_valid(connector->dev->config)) {
> +				vkms_config_connector_set_enabled(connector_cfg,
> +								  was_enabled);
> +				return -EINVAL;
> +			}

[Severity: Medium]
Can validating the whole config unconditionally here block hot-removing an
enabled dynamic connector?

Documentation/ABI/testing/configfs-vkms states that enabling validates the
device configuration, yet this check runs when disabling too.  Because
make_connector_group() now allows creating unlimited disabled dynamic
connector directories while valid_connector_number() still counts all
nodes in config->connectors against the 31-connector limit, having 32
connector directories (or unlinking the last encoder from another enabled
dynamic connector) causes writing 0 to enabled to fail with -EINVAL.

[ ... ]

> +		if (to_remove) {
> +			if (!vkmsdev)
> +				return -ENODEV;
> +
> +			vkms_connector_hot_remove(to_remove);

[Severity: Medium]
Should hot-removing a dynamic connector emit a DRM hotplug event?

Neither vkms_connector_hot_remove() nor its callers in
connector_enabled_store() and connector_release() call
drm_kms_helper_hotplug_event().  When a dynamic connector is active on a
CRTC or DRM client, that extra reference prevents drm_connector_put() from
reaching zero and running drm_connector_cleanup(), so userspace
compositors and DRM clients are never notified to release the removed
connector.

[ ... ]

> +			conn =3D vkms_connector_hot_add(vkmsdev, connector_cfg,
> +						      encoder_cfgs, num_encoders);

[Severity: High]
Does calling vkms_connector_hot_add() on a registered DRM device create a
circular locking dependency involving mode_config.mutex and
connector->mutex?

vkms_connector_hot_add() holds mode_config.mutex across
drm_connector_dynamic_register(), which now takes connector->mutex on a
registered device and exposes sysfs attributes, while
drm_connector_unregister() holds connector->mutex across sysfs removal and
sysfs callbacks take mode_config.mutex:

CPU0                              CPU1
----                              ----
lock(&dev->mode_config.mutex)
lock(&connector->mutex)
                                  kernfs_active_ref (modes_show)
                                  lock(&dev->mode_config.mutex)

(and on hot-remove / error unwind: lock(&connector->mutex) ->
kernfs_remove() waits for kernfs_active_ref)

 *** DEADLOCK ***

CPU0: connector_enabled_store() -> vkms_connector_hot_add()
      -> drm_connector_dynamic_register() -> drm_connector_register()
CPU1: modes_show() -> mutex_lock(&connector->dev->mode_config.mutex)

This triggers lockdep circular-dependency splats during normal hot-add /
sysfs read / hot-remove lifecycles, and deadlocks directly if
drm_connector_register() hits its error unwind while a sysfs reader runs.
Dropping mode_config.mutex around drm_connector_dynamic_register(), as DRM
core does, avoids the inversion.

[ ... ]

> +static ssize_t connector_dynamic_store(struct config_item *item,
> +				       const char *page, size_t count)
> +{
> +	struct vkms_configfs_connector *connector;
> +	struct vkms_config_connector *connector_cfg;
> +	bool dynamic;
> +
> +	connector =3D connector_item_to_vkms_configfs_connector(item);
> +	connector_cfg =3D connector->config;
> +
> +	if (kstrtobool(page, &dynamic))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &connector->dev->config->lock) {
> +		// Can't change the dynamic status when the device is activated
> +		if (connector->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_connector_set_dynamic(connector_cfg, dynamic);
> +	}
> +
> +	return count;
> +}

[Severity: Medium]
When a dynamic connector is configured before enabling the device, does
vkms_output_init() invert the lock order between config->lock and
mode_config.mutex?

vkms_output_init() holds config->lock across its entire body and calls
vkms_connector_hot_add(), which acquires mode_config.mutex, whereas
connector probing and hot-remove take mode_config.mutex before
config->lock:

CPU0                              CPU1
----                              ----
lock(&config->lock)
                                  lock(&dev->mode_config.mutex)
lock(&dev->mode_config.mutex)
                                  lock(&config->lock)

 *** DEADLOCK ***

CPU0: vkms_output_init() -> vkms_connector_hot_add()
CPU1: drm_helper_probe_single_connector_modes() -> vkms_connector_detect()

Enabling a device with an enabled dynamic connector followed by connector
probing or hot-remove will trigger a lockdep circular-dependency warning.

[Severity: Medium]
Does __vkms_create() leak a reference on struct vkms_config if
vkms_modeset_init() (or any later step) fails when enabling the device?

__vkms_create() acquires a vkms_config reference via __free(vkms_config_put)
but disarms it early with vkms_device->config =3D no_free_ptr(cfg) before
calling vkms_modeset_init() and drm_dev_register().  If any of those fail
and jump to out_devres, neither devres_release_group() nor out_devres
calls vkms_config_put(config), permanently leaking the config reference.

[ ... ]

> @@ -1291,20 +1460,43 @@ static struct configfs_attribute *connector_item_=
attrs[] =3D {
>  static void connector_release(struct config_item *item)
>  {

[ ... ]

> +	scoped_guard(mutex, dev_lock) {
> +		scoped_guard(mutex, lock) {
> +			if (connector->dev->enabled && connector_cfg->dynamic && connector_cf=
g->enabled)
> +				to_remove =3D connector_cfg->connector;
> +
> +			vkms_config_destroy_connector(connector->config);
> =20
> -	scoped_guard(mutex, lock) {
> -		vkms_config_destroy_connector(connector->config);
> -		kfree(connector);
> +			kfree(connector);
> +		}
> +
> +		if (to_remove)
> +			vkms_connector_hot_remove(to_remove);
>  	}
>  }

[Severity: High]
Does every connector mkdir/rmdir cycle leak a reference on struct
vkms_config?

vkms_config_create_connector() calls vkms_config_get(config) (forming a
kref cycle with config->connectors), and vkms_config_destroy_connector()
calls vkms_config_get(connector_cfg->config) a second time before
vkms_config_connector_put(), while vkms_config_connector_release() only
calls vkms_config_put() once.  Each connector teardown therefore leaves an
extra reference on vkms_config, preventing vkms_config_release() from ever
freeing the configuration.

Removing vkms_config_get(config) from vkms_config_create_connector() and
calling vkms_config_put() in vkms_config_connector_release() only when
connector_cfg->unlinked is true would balance the reference count.

> @@ -1322,24 +1514,82 @@ static int connector_possible_encoders_allow_link=
(struct config_item *src,
>  						  struct config_item *target)
>  {

[ ... ]

> +		if (vkms_conn) {
> +			ret =3D vkms_connector_hot_attach_encoder(vkms_conn, drm_encoder);
> +			if (ret) {
> +				scoped_guard(mutex, &connector->dev->config->lock)
> +					vkms_config_connector_detach_encoder(connector->config,
> +									     encoder->config);
> +				return ret;
> +			}
> +		}
>  	}

[Severity: Medium]
Can calling vkms_connector_hot_attach_encoder() at runtime race with
drm_mode_getconnector() and overflow the userspace encoder_ptr buffer?

drm_mode_getconnector() reads connector->possible_encoders before
acquiring mode_config.mutex:

CPU0                              CPU1
drm_mode_getconnector()
  encoders_count =3D
    hweight32(possible_encoders)
  check count_encoders >=3D count
                                  connector_possible_encoders_allow_link()
                                    vkms_connector_hot_attach_encoder()
                                      possible_encoders |=3D mask
  drm_connector_for_each_possible_encoder()
    put_user(..., encoder_ptr + copied)  <-- writes past count_encoders

Because the loop re-reads connector->possible_encoders without checking
copied against out_resp->count_encoders, setting a new bit concurrently
writes more uint32_t entries than userspace allocated.

> @@ -1347,18 +1597,40 @@ static void connector_possible_encoders_drop_link=
(struct config_item *src,
>  {

[ ... ]

> +		if (vkms_conn)
> +			vkms_connector_hot_detach_encoder(vkms_conn, drm_encoder);
>  	}
>  }

[Severity: Medium]
Can vkms_connector_hot_detach_encoder() race with an atomic commit and
cause a NULL pointer dereference on connector->encoder?

vkms_connector_hot_detach_encoder() holds only mode_config.mutex, which is
not held by drm_atomic_helper_update_legacy_modeset_state() (run from
vkms_atomic_commit_tail(), and asynchronously on nonblocking commits):

CPU0                              CPU1
vkms_atomic_commit_tail()
  ...
  drm_atomic_helper_update_legacy_modeset_state()
    if (connector->encoder)
                                  connector_possible_encoders_drop_link()
                                    vkms_connector_hot_detach_encoder()
                                      drm_connector_detach_encoder()
                                        connector->encoder =3D NULL
      connector->encoder->crtc =3D NULL  <-- NULL pointer dereference

Concurrently, vkms_connector_hot_attach_encoder() checking
connector->base.encoder under mode_config.mutex can also race the same
function to hit WARN_ON(connector->encoder) in
drm_connector_attach_encoder(), and races drm_mode_getconnector() on
connector->possible_encoders.

> @@ -1382,9 +1654,6 @@ static struct config_group *make_connector_group(st=
ruct config_group *group,
>  	dev =3D child_group_to_vkms_configfs_device(group);
> =20
>  	scoped_guard(mutex, &dev->config->lock) {
> -		if (dev->enabled)
> -			return ERR_PTR(-EBUSY);
> -
>  		connector =3D kzalloc_obj(*connector);
>  		if (!connector)
>  			return ERR_PTR(-ENOMEM);
> @@ -1398,6 +1667,9 @@ static struct config_group *make_connector_group(st=
ruct config_group *group,
>  			return ERR_PTR(ret);
>  		}
> =20
> +		vkms_config_connector_set_dynamic(connector->config, connector->dev->e=
nabled);
> +		vkms_config_connector_set_enabled(connector->config, !connector->dev->=
enabled);
> +
>  		config_group_init_type_name(&connector->group, name,
>  					    &connector_item_type);

[Severity: Medium]
Should make_connector_group() also take dev->config->dev_lock to avoid
racing with device_enabled_store()?

device_enabled_store() sets dev->enabled =3D true and drops config->lock
while keeping only dev_lock across vkms_create_locked():

CPU0                              CPU1
device_enabled_store(1)
  lock(dev_lock)
  lock(config->lock)
  vkms_config_is_valid()
  dev->enabled =3D true
  unlock(config->lock)
                                  make_connector_group()
                                    lock(config->lock)
                                    adds connector (dynamic=3D1, enabled=3D=
0)
                                    unlock(config->lock)
  vkms_create_locked() fails
  lock(config->lock)
  dev->enabled =3D false            <-- connector stays dynamic=3D1, enable=
d=3D0

If 31 connectors already exist, CPU1 adding a 32nd connector in that
window also causes vkms_output_init()'s vkms_config_is_valid() check to
fail with -EINVAL.  Acquiring dev->config->dev_lock before
dev->config->lock closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D40
