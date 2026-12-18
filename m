Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356AD606A690
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X04+8UX9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 849CF113A29;
	Fri, 18 Dec 2026 19:20:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF139113A25
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6082640A7C;
 Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD0E1F000D9;
 Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621585;
 bh=IFCzNz+wc6l1kFPzLDXCvgdGrE1OrzDpf1ozGgvBmYg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X04+8UX9c4WvQYBo3ssVatTd/TWFUYUPbrmtt41UOFrwPxiWykdCjlai73L6k/AXJ
 3LXYGmYwMS1w6yanG/ucjQPCef4egizOd9TzzrKqTSQ/PXK9rbGgfPmiGHRh7CdDrO
 63tqMMEQtjMgLAvN9/miwq0iJbOFlNVvD90rOwJnJwN2TB6HgByB34d+MDiroAjdNL
 0+jM9zzVQy/XKa0cnSkem3opsfusNNwPlD8l8Yb7npuOEYp/SREuoA+JDqcGpD0XdV
 uYPt/UmTTg9oBsUNQrFnyAnth5XoEL37uF++Csk/KKR56+DbN4FOUf71hsp/KtAeg6
 lF7V4HeUjxYqA==
Message-ID: <sashiko-outbox-278497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 28/42] drm/vkms: Introduce back pointer to connector
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:19:44 +0000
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
- [High] drm/vkms: vkms_config kref cycle/leak and drmm lifetime
  mismatch
- [Medium] drm/vkms: __vkms_create() leaks vkms_config ref on error
  after no_free_ptr()
- [Low] drm/vkms: vkms_connector_detect() ignores cfg->unlinked and dead
  fallback
--

commit 69c0cca297112b80e7859a4cf7cedc3cd516d44b
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce back pointer to connector

Each vkms_connector now stores a pointer to its vkms_config_connector
with a reference released via a drmm action, and vkms_connector_detect()
uses that pointer directly instead of walking the configuration list.

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index 080a0240d5e92..bb023b5af4e43 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c

[ ... ]

> @@ -26,11 +24,12 @@ static enum drm_connector_status vkms_connector_detec=
t(struct drm_connector *con
>  	 */
>  	status =3D connector->status;
> =20
> -	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		if (connector_cfg->connector =3D=3D vkms_connector) {
> -			scoped_guard(mutex, &vkmsdev->config->lock)
> -				status =3D vkms_config_connector_get_status(connector_cfg);
> -		}
> +	cfg =3D vkms_connector->cfg;
> +	if (cfg) {
> +		cfg =3D vkms_config_connector_get(cfg);
> +		scoped_guard(mutex, &cfg->config->lock)
> +			status =3D vkms_config_connector_get_status(cfg);
> +		vkms_config_connector_put(cfg);
>  	}
> =20
>  	return status;

[Severity: Low]
Should vkms_connector_detect() check cfg->unlinked here?

vkms_connector_init() always sets connector->cfg for the connector's
lifetime, and removing the connector's configfs directory sets
cfg->unlinked =3D true in vkms_config_destroy_connector() without clearing
vkms_connector->cfg.  As written, if (cfg) is always true and the
fallback status =3D connector->status is dead code, contradicting the
comment above it.

If a connector's configfs directory is removed before its first probe,
detect() now returns cfg->status (connector_status_connected) instead of
preserving connector->status (connector_status_unknown).  In addition,
vkms_config_connector_get() and vkms_config_connector_put() are
redundant here since vkms_connector->cfg already holds a reference for
the connector's lifetime.

[ ... ]

> @@ -70,7 +69,16 @@ static const struct drm_connector_helper_funcs vkms_co=
nn_helper_funcs =3D {
>  	.best_encoder =3D vkms_conn_best_encoder,
>  };
> =20
> -struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev)
> +static void vkms_connector_static_cfg_release(struct drm_device *dev, vo=
id *res)
> +{
> +	struct vkms_connector *connector =3D res;
> +
> +	vkms_config_connector_put(connector->cfg);
> +}
> +
> +
> +struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
> +					   struct vkms_config_connector *connector_cfg)
>  {
>  	struct drm_device *dev =3D &vkmsdev->drm;
>  	struct vkms_connector *connector;
> @@ -87,6 +95,13 @@ struct vkms_connector *vkms_connector_init(struct vkms=
_device *vkmsdev)
> =20
>  	drm_connector_helper_add(&connector->base, &vkms_conn_helper_funcs);
> =20
> +	connector->cfg =3D connector_cfg;
> +	vkms_config_connector_get(connector_cfg);
> +	ret =3D drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
> +				       connector);

[Severity: High]
Does binding connector->cfg to drmm expose a lifetime mismatch with
vkms_config that is currently masked by a vkms_config refcount leak?

vkms_config_create_connector() takes a reference on config while
config->connectors holds the initial reference on connector_cfg, forming
a reference cycle that prevents vkms_config_release() from ever running
when connectors are not individually destroyed.  When a connector is
destroyed via vkms_config_destroy_connector(), it takes a second
reference on config while vkms_config_connector_release() drops only
one, permanently leaking struct vkms_config and its sub-objects on every
VKMS configuration lifecycle:

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_create_connector() {
    ...
	kref_init(&connector_cfg->refcnt);

	vkms_config_get(config);
	list_add_tail_rcu(&connector_cfg->link, &config->connectors);
    ...
}

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_destroy_connector() {
    ...
	vkms_config_get(connector_cfg->config);
	list_del_rcu(&connector_cfg->link);
	connector_cfg->unlinked =3D true;
	vkms_config_connector_put(connector_cfg);
}

Meanwhile, __vkms_destroy() drops vkms_device's reference on config
synchronously instead of tying it to drmm.  Once the vkms_config
refcount leak is fixed, an open DRM fd that outlives vkms_destroy() and
vkms_config_destroy() will leave vkms_connector_detect() dereferencing a
freed cfg->config->lock (use-after-free).  Fixing both requires breaking
the cycle and double-get in vkms_config.c and keeping vkms_config pinned
for the drmm lifetime of drm_device.

> +	if (ret)
> +		return ERR_PTR(ret);

[Severity: Medium]
When vkms_connector_init() fails here, does __vkms_create() leak its
vkms_config reference?

__vkms_create() acquires a reference via vkms_config_get(cfg) and
disarms __free(vkms_config_put) with no_free_ptr(cfg) before calling
vkms_modeset_init() -> vkms_output_init() -> vkms_connector_init(), but
does not register a drmm action to release it:

drivers/gpu/drm/vkms/vkms_drv.c:__vkms_create() {
    ...
	vkms_device->faux_dev =3D fdev;
	vkms_device->config =3D no_free_ptr(cfg);
    ...
out_devres:
	devres_release_group(&fdev->dev, NULL);
	scoped_guard(mutex, &config->lock)
		config->dev =3D NULL;
out_unregister:
	faux_device_destroy(fdev);
	return ret;
}

On error, out_devres clears config->dev =3D NULL and returns without
calling vkms_config_put(config), so __vkms_destroy() never runs and
config is permanently leaked.  Releasing vkms_device->config through a
drmm action registered right after devm_drm_dev_alloc() would cover both
this error path and normal teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D28
