Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DDA606A682
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D33AucTt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EE9F1139FA;
	Fri, 18 Dec 2026 19:16:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1C921139FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 36EEA6127F;
 Fri, 18 Dec 2026 19:16:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23CC1F000DA;
 Fri, 18 Dec 2026 19:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621378;
 bh=lM82PArsrp1lQn7kCQag1oemum7UvsfJ7JWwbBMhZpU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D33AucTtBgJRq6jUptA050svW6TROZGlfkqW624+fEDCtgS8DL6EGGXZcgFcnfSMu
 1RSE75TSAsV/2PbI55dLGiGwgBQ1jDgNZV8SsImTPJwHrKNYw1D3yr6vqXSqO5o7m5
 tgbgB7ZOoMTBk+OZQm5rFZbuKojDkN2JT0SMb1OFsNimsz/VmV45kt/9OS9yEuHUBD
 NV0akygWu1M5zRRHxwEVg0j76L5EDvOQf93yhMlGTUfiqfF4XcvSVEdye7HjLBtUgU
 hSMDujyt6VIbcUdf94Y6KI3JsyWTst3afsGt0jQt0qcR5ckfK+EIVyriga+QYpR8Ka
 g/oF59pLCVCDA==
Message-ID: <sashiko-outbox-278492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 29/42] drm/vkms: Introduce connector type
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:16:16 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/vkms: vkms_config refcount leak in
  vkms_config_create/destroy_connector()
- [Medium] drm/vkms: vkms_config refcount leak on error paths in
  __vkms_create()
- [Low] drm/vkms: sleeping KUnit check under RCU in
  vkms_config_test_default_config()
- [Low] drm/vkms: misplaced connector type helpers break kernel-doc in
  vkms_config.h
--

commit f63ab861f623c1b633aad0557d8111bdf1ee726d
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce connector type

This commit adds a configurable connector type field to
vkms_config_connector, defaulting to DRM_MODE_CONNECTOR_VIRTUAL, prints
it in debugfs and passes it to drmm_connector_init().

> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/=
drm/vkms/tests/vkms_config_test.c
> index 837a6dc266ff4..656135973facf 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c

[ ... ]

> @@ -233,6 +234,12 @@ static void vkms_config_test_default_config(struct k=
unit *test)
> =20
>  	/* Connectors */
>  	KUNIT_EXPECT_EQ(test, vkms_config_get_num_connectors(config), 1);
> +	scoped_guard(rcu) {
> +		vkms_config_for_each_connector(config, connector_cfg) {
> +			KUNIT_EXPECT_EQ(test, vkms_config_connector_get_type(connector_cfg),
> +					DRM_MODE_CONNECTOR_VIRTUAL);
> +		}
> +	}

[Severity: Low]
Can KUNIT_EXPECT_EQ() sleep inside this RCU read-side critical section?

When the expectation fails, kunit_fail() calls
kunit_alloc_string_stream(test, GFP_KERNEL), which allocates with
GFP_KERNEL and triggers a sleeping-in-atomic-context splat under
CONFIG_DEBUG_ATOMIC_SLEEP.  Using scoped_guard(mutex, &config->lock)
satisfies vkms_config_for_each_connector() without entering an atomic
RCU read-side critical section.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 6f32fab309daa..41e69d6502b12 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -1003,6 +1005,7 @@ struct vkms_config_connector *vkms_config_create_co=
nnector(struct vkms_config *c
> =20
>  	connector_cfg->config =3D config;
>  	connector_cfg->status =3D connector_status_connected;
> +	vkms_config_connector_set_type(connector_cfg, DRM_MODE_CONNECTOR_VIRTUA=
L);
>  	xa_init_flags(&connector_cfg->possible_encoders, XA_FLAGS_ALLOC);
>  	/* refcnt starts at 1: this reference is owned by config->connectors */
>  	kref_init(&connector_cfg->refcnt);

[Severity: High]
Does vkms_config_create_connector() leak a reference on config?

Right after kref_init(), it calls vkms_config_get(config) while
config->connectors holds the initial reference on connector_cfg:

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_create_connector() {
    ...
	vkms_config_get(config);
	list_add_tail_rcu(&connector_cfg->link, &config->connectors);
}

When vkms_config_destroy() runs without first destroying connectors,
config->refcnt stays non-zero and vkms_config_release() never runs,
permanently leaking config and all of its child objects.  Even if
vkms_config_destroy_connector() is called first, it calls
vkms_config_get(connector_cfg->config) a second time while
vkms_config_connector_release() only calls vkms_config_put() once.

This was introduced earlier in the series by commit "drm/vkms:
Reference-count vkms_config and vkms_config_connector", whose commit
message notes that a connector must not take a reference on config at
creation time.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vk=
ms_config.h
> index 8231d61c3574d..9cf643875820b 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h

[ ... ]

> @@ -395,6 +397,28 @@ vkms_config_plane_set_default_pipeline(struct vkms_c=
onfig_plane *plane_cfg,
>  }
> =20
>  /**
> + * vkms_config_connector_get_type() - Return the connector type
> + * @connector_cfg: Connector to get the type from
> + */
> +static inline int
> +vkms_config_connector_get_type(const struct vkms_config_connector *conne=
ctor_cfg)
> +{
> +	return connector_cfg->type;
> +}
> +
> +/**
> + * vkms_config_connector_set_type() - Set the connector type
> + * @connector_cfg: Connector to set the type to
> + * @type: New connector type
> + */
> +static inline void
> +vkms_config_connector_set_type(struct vkms_config_connector *connector_c=
fg,
> +			       int type)
> +{
> +	connector_cfg->type =3D type;
> +}
> +
> +/*
>   * vkms_config_plane_get_default_rotation() - Get the default rotation f=
or a plane
>   * @plane_cfg: Plane to get the default rotation from
>   *

[Severity: Low]
Does inserting these helpers here break kernel-doc for
vkms_config_plane_get_default_rotation()?

The insertion changed its opening delimiter from /** to /*, which
prevents kernel-doc from documenting it.  It also places these two
helpers in the middle of the vkms_config_plane_* section instead of
grouping them with the other vkms_config_connector_* helpers at the
bottom of vkms_config.h.

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index bb023b5af4e43..84c49915ed44b 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c
> @@ -89,7 +89,7 @@ struct vkms_connector *vkms_connector_init(struct vkms_=
device *vkmsdev,
>  		return ERR_PTR(-ENOMEM);
> =20
>  	ret =3D drmm_connector_init(dev, &connector->base, &vkms_connector_func=
s,
> -				  DRM_MODE_CONNECTOR_VIRTUAL, NULL);
> +				  vkms_config_connector_get_type(connector_cfg), NULL);
>  	if (ret)
>  		return ERR_PTR(ret);

[Severity: Medium]
Does an error from vkms_connector_init() leak a reference on vkms_config
in __vkms_create()?

__vkms_create() takes a reference with vkms_config_get(cfg) and disarms
__free(vkms_config_put) via no_free_ptr(cfg) right after
devm_drm_dev_alloc(), before calling vkms_modeset_init() ->
vkms_output_init() -> vkms_connector_init():

drivers/gpu/drm/vkms/vkms_drv.c:__vkms_create() {
    ...
	vkms_device->config =3D no_free_ptr(cfg);
    ...
	ret =3D vkms_modeset_init(vkms_device);
	if (ret)
		goto out_devres;
    ...
out_devres:
	devres_release_group(&fdev->dev, NULL);
	scoped_guard(mutex, &config->lock)
		config->dev =3D NULL;
out_unregister:
	faux_device_destroy(fdev);
	return ret;
}

When drmm_connector_init() or any later initialization step fails and
jumps to out_devres, vkms_config_put() is never called, leaking config
and its child objects.  This was introduced earlier in the series by
commit "drm/vkms: Reference-count vkms_config and vkms_config_connector".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D29
