Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4B9606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXeswMCB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D7E810E751;
	Fri, 18 Dec 2026 18:58:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2076510E751
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:58:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7551D60E34;
 Fri, 18 Dec 2026 18:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C301F000DA;
 Fri, 18 Dec 2026 18:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620326;
 bh=xrjr4r9L8VCS1ewqfxYpOo98mI+DgiUNMEu7Xx9uAJ4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MXeswMCBsAWGKS8cv3IlxKt58mhx2tCjvDx2MIH+G7b8S73LYE3wX4BH6GAwVfm0u
 D9Ii0Cu3nxxw1aGF6cbrTVkmhumFKD1Ye9fQ2mQE8eU0TmdMbIKSwDf5odmEIDd2Zo
 hygVaZgcfZRvH0DiRYwFN66evECG0fve7wzsbbneiw5288TTLGW9OO9AAADisa/5ig
 yF/Kr2t8Pmrwg3Uor8xsinDXjtQtAaDuaK5TPJPlHcrzlcU4c0arlLB2LGw7u+s3Rz
 pAaylJTc2m/YQJjdYQyPcdwcDRZCniE+mdTDSwiIPLx34n4kZ5QrzTvms51Yz8LceB
 bjHXQ48weKEnw==
Message-ID: <sashiko-outbox-278463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/42] drm/vkms: Reference-count vkms_config and
 vkms_config_connector
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:58:45 +0000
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
- [High] drm/vkms: refcount cycle and double get leak vkms_config
- [High] drm/vkms: refcount underflow, UAF, and non-RCU delete on
  connector release
- [Medium] drm/vkms: premature no_free_ptr() leaks config ref in
  __vkms_create()
- [Low] drm/vkms: Fixes trailer uses unresolvable same-series 40-char
  SHA
- [Low] drm/vkms: inconsistent get return types and undocumented put
  lock rules
--

commit 188e76b97d9c8950c8e45f39afd8a175e8dd76d6
Author: Louis Chauvet <louis.chauvet@bootlin.com>

> drm/vkms: Reference-count vkms_config and vkms_config_connector
>
> The configuration objects are referenced from places with independent
> lifetimes: connectors keep a pointer to their vkms_config_connector, the
> DRM device outlives the configfs view, and userspace can delete a
> configfs directory while the device is still running. Freeing a
> configuration when its configfs representation disappears can therefore
> lead to use-after-free.
>
> Add explicit get/put references to vkms_config and vkms_config_connector:
> a configuration destroyed while still referenced is detached and kept
> alive until its last reference is dropped.
>
> The connectors list owns the initial reference of each connector (taken by
> kref_init() in vkms_config_create_connector()). A connector does not take
> a reference on its configuration at creation time: the configuration
> already owns the connector through config->connectors, so the opposite
> reference would create a cycle that plain krefs cannot reclaim. Instead,
> vkms_config_destroy_connector() pins the configuration when the connector
> is detached, so a connector which outlives its configuration keeps it
> alive until its own last put.
>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
>
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock =
to protect creation/deletion of vkms devices")

[Severity: Low]
The Fixes: trailer uses a 40-character SHA that does not exist in the
repository, and its subject matches commit "drm/vkms: Add dev_lock to prote=
ct
creation/deletion of vkms devices" from earlier in this same series.  A Fix=
es:
tag should reference a merged commit with a 12-character SHA, or be dropped=
 if
it only refers to an unmerged patch in the series.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 31671dc092233..cccb5e0dc8005 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -113,8 +116,9 @@ struct vkms_config *vkms_config_default_create(bool e=
nable_cursor,
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_default_create);
> =20
> -void vkms_config_destroy(struct vkms_config *config)
> +static void vkms_config_release(struct kref *ref)
>  {
> +	struct vkms_config *config =3D container_of(ref, struct vkms_config, re=
fcnt);
>  	struct vkms_config_plane *plane_cfg, *plane_tmp;
>  	struct vkms_config_crtc *crtc_cfg, *crtc_tmp;
>  	struct vkms_config_encoder *encoder_cfg, *encoder_tmp;
> @@ -130,14 +134,33 @@ void vkms_config_destroy(struct vkms_config *config)
>  		list_for_each_entry_safe(encoder_cfg, encoder_tmp, &config->encoders, =
link)
>  			vkms_config_destroy_encoder(config, encoder_cfg);
> =20
> -		list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connec=
tors, link)
> -			vkms_config_destroy_connector(connector_cfg);
> +		list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connec=
tors, link) {
> +			/* The config is dying: drop the list's reference on each connector */
> +			vkms_config_connector_put(connector_cfg);
> +		}
>  	}
> =20
>  	mutex_destroy(&config->lock);
>  	mutex_destroy(&config->dev_lock);
>  	kfree_const(config->dev_name);
> -	kfree(config);
> +	kfree_rcu(config, rcu);
> +}

[Severity: High]
Can dropping connector references here cause a refcount underflow, a
use-after-free, and a broken RCU list deletion?

Once the creation-time kref cycle below is fixed so vkms_config_release() c=
an
run, config->refcnt is already zero here.  Calling vkms_config_connector_pu=
t()
runs vkms_config_connector_release(), which unconditionally calls
vkms_config_put(connector_cfg->config) and underflows config->refcnt.

If an external holder still owns a connector reference from
vkms_config_connector_get(), vkms_config_release() frees config without
unlinking connector_cfg->link or setting connector_cfg->unlinked.  When that
holder later drops the last reference, vkms_config_connector_release() writ=
es
into the freed config->connectors list head via list_del_init() and puts the
freed config.

Also, config->connectors is traversed under rcu_read_lock() in
vkms_config_show(), so list_del_init() in vkms_config_connector_release()
breaks concurrent RCU readers by pointing link.next at itself instead of us=
ing
list_del_rcu().

[ ... ]

> @@ -613,19 +636,54 @@ struct vkms_config_connector *vkms_config_create_co=
nnector(struct vkms_config *c
>  	connector_cfg->config =3D config;
>  	connector_cfg->status =3D connector_status_connected;
>  	xa_init_flags(&connector_cfg->possible_encoders, XA_FLAGS_ALLOC);
> +	/* refcnt starts at 1: this reference is owned by config->connectors */
> +	kref_init(&connector_cfg->refcnt);
> =20
> +	vkms_config_get(config);
>  	list_add_tail_rcu(&connector_cfg->link, &config->connectors);
> =20
>  	return connector_cfg;
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_create_connector);
> =20
> -void vkms_config_destroy_connector(struct vkms_config_connector *connect=
or_cfg)
> +static void vkms_config_connector_release(struct kref *ref)
>  {
> +	struct vkms_config_connector *connector_cfg =3D
> +		container_of(ref, struct vkms_config_connector, refcnt);
>  	xa_destroy(&connector_cfg->possible_encoders);
> -	list_del_rcu(&connector_cfg->link);
> +	if (!connector_cfg->unlinked)
> +		list_del_init(&connector_cfg->link);
> +	vkms_config_put(connector_cfg->config);
>  	kfree_rcu(connector_cfg, rcu);
>  }
> +
> +struct vkms_config_connector *vkms_config_connector_get(struct vkms_conf=
ig_connector *connector_cfg)
> +{
> +	kref_get(&connector_cfg->refcnt);
> +	return connector_cfg;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_get);
> +
> +void vkms_config_connector_put(struct vkms_config_connector *connector_c=
fg)
> +{
> +	kref_put(&connector_cfg->refcnt, vkms_config_connector_release);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_put);
> +
> +void vkms_config_destroy_connector(struct vkms_config_connector *connect=
or_cfg)
> +{
> +	/*
> +	 * Pin the config, then unlink and drop the list's reference. If this
> +	 * was the last connector reference the release callback runs right
> +	 * here, so it must not walk config->connectors (already unlinked)
> +	 * nor free the config (pinned). list_del_rcu() because a concurrent
> +	 * dump may still be walking this connector.
> +	 */
> +	vkms_config_get(connector_cfg->config);
> +	list_del_rcu(&connector_cfg->link);
> +	connector_cfg->unlinked =3D true;
> +	vkms_config_connector_put(connector_cfg);
> +}

[Severity: High]
Does the vkms_config_get(config) in vkms_config_create_connector() create a
kref cycle and leak vkms_config?

Contrary to the commit message, vkms_config_create_connector() takes a
reference on config while config->connectors owns the connector's initial
reference.  On direct teardown such as vkms_exit(), config->refcnt never
reaches zero, leaking vkms_config and all of its sub-objects.

Even when connectors are explicitly removed with
vkms_config_destroy_connector(), that function takes a second reference on
config while vkms_config_connector_release() only drops one, still leaking
vkms_config and config->dev_name on every device lifecycle.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vk=
ms_config.h
> index f2654457f6515..86e7bd6a268ff 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h

[ ... ]

> @@ -227,6 +242,23 @@ struct vkms_config *vkms_config_default_create(bool =
enable_cursor,
>  					       bool enable_overlay,
>  					       bool enable_plane_pipeline);
> =20
> +/**
> + * vkms_config_get() - Acquire a reference to a VKMS configuration
> + * @config: vkms_config to acquire a reference to
> + */
> +void vkms_config_get(struct vkms_config *config);
> +
> +/**
> + * vkms_config_put() - Release a reference to a VKMS configuration
> + * @config: vkms_config to release the reference from
> + *
> + * When the last reference is released, the configuration and all its
> + * sub-components are freed.
> + */
> +void vkms_config_put(struct vkms_config *config);

[ ... ]

> @@ -462,6 +494,21 @@ void vkms_config_encoder_detach_crtc(struct vkms_con=
fig_encoder *encoder_cfg,
>   */
>  struct vkms_config_connector *vkms_config_create_connector(struct vkms_c=
onfig *config);
> =20
> +/**
> + * vkms_config_connector_get() - Acquire a reference to a connector conf=
iguration
> + * @connector_cfg: Connector configuration to acquire a reference to
> + */
> +struct vkms_config_connector *
> +vkms_config_connector_get(struct vkms_config_connector *connector_cfg);
> +
> +/**
> + * vkms_config_connector_put() - Release a reference to a connector conf=
iguration
> + * @connector_cfg: Connector configuration to release the reference from
> + *
> + * When the last reference is released, the connector configuration is f=
reed.
> + */
> +void vkms_config_connector_put(struct vkms_config_connector *connector_c=
fg);

[Severity: Low]
vkms_config_get() returns void whereas vkms_config_connector_get() returns =
the
object pointer; making the two helpers consistent would match standard kern=
el
get() conventions.

Also, neither vkms_config_put() nor vkms_config_connector_put() documents i=
ts
locking preconditions: dropping the final vkms_config reference runs
vkms_config_release(), which locks config->lock and destroys both config->l=
ock
and config->dev_lock, so callers must not hold either mutex.

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index d25fb0d63bbfb..7e4ae3ac0841b 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -160,8 +160,12 @@ static int __vkms_create(struct vkms_config *config)
>  	struct vkms_device *vkms_device;
>  	const char *dev_name;
>  	size_t num_crtcs;
> +	/* The device keeps the config alive for its whole lifetime */
> +	struct vkms_config *cfg __free(vkms_config_put) =3D config;
> =20
> -	dev_name =3D vkms_config_get_device_name(config);
> +	vkms_config_get(cfg);
> +
> +	dev_name =3D vkms_config_get_device_name(cfg);
>  	fdev =3D faux_device_create(dev_name, NULL, NULL);
>  	if (!fdev)
>  		return -ENODEV;
> @@ -178,8 +182,9 @@ static int __vkms_create(struct vkms_config *config)
>  		goto out_devres;
>  	}
>  	vkms_device->faux_dev =3D fdev;
> -	vkms_device->config =3D config;
> -	config->dev =3D vkms_device;
> +	vkms_device->config =3D no_free_ptr(cfg);
> +	scoped_guard(mutex, &config->lock)
> +		config->dev =3D vkms_device;
> =20
>  	ret =3D dma_coerce_mask_and_coherent(vkms_device->drm.dev,
>  					   DMA_BIT_MASK(64));
> @@ -214,7 +219,8 @@ static int __vkms_create(struct vkms_config *config)
> =20
>  out_devres:
>  	devres_release_group(&fdev->dev, NULL);
> -	config->dev =3D NULL;
> +	scoped_guard(mutex, &config->lock)
> +		config->dev =3D NULL;
>  out_unregister:
>  	faux_device_destroy(fdev);
>  	return ret;

[Severity: Medium]
Does calling no_free_ptr(cfg) here leak the vkms_config reference if a later
step in __vkms_create() fails?

no_free_ptr(cfg) clears cfg before dma_coerce_mask_and_coherent(),
vkms_modeset_init(), drm_vblank_init(), and drm_dev_register().  If
vkms_modeset_init() fails (for example on an invalid configuration), the
out_devres path tears down devres and fdev without calling vkms_config_put(=
).

Since cfg is already NULL on return and config->dev is cleared, that refere=
nce
is never released, permanently leaking vkms_config.  Deferring
no_free_ptr(cfg) until right before return 0, or registering vkms_config_pu=
t()
with drmm_add_action_or_reset(), would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D12
