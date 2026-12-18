Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA76606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+VADQCd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35A6B11395D;
	Fri, 18 Dec 2026 19:16:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BC0211395D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C3903626A8;
 Fri, 18 Dec 2026 19:16:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B7A1F000DA;
 Fri, 18 Dec 2026 19:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621371;
 bh=D+8LhViS6Xfnbm1SnupoQ4ES3bm5tRbnn/cuTV6Na2Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O+VADQCdywHOq6mxltpC26GciSbvT8+yPZucxejbmkuXb6YaE/B9czqsZMw9vYzgH
 7hUgQIH+29rJBCLP6UWLmeRSlvZGzGtB0jCVGDKjxsUs6m4+5oLVqW81eeniHbH7DV
 AI4xG7SelvrPsgNcYy/fn/KtJd+QGOWV8FUMsnDXsoer08NXnj3WrHLysn4DYO4gXg
 qivNVy0bHCuJB/4+jll6oWYUmIOLDPeN20EXJ8KBU7XSjBu+8cWEr7yq7AZoR6W6qF
 6yaczATWeXN1OWpENyiGKMuCtEJHD7msVOcWqmeOJNLR80/+AsCnnzQpHxLloCWsFD
 mY/ake+gTQEZA==
Message-ID: <sashiko-outbox-278490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 30/42] drm/vkms: Introduce configfs for connector type
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:16:11 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/vkms: unbalanced vkms_config_get() leaks vkms_config on
  connector destroy
- [High] drm/vkms: refcount cycle leaks vkms_config in
  vkms_config_destroy()
- [Low] drm/vkms: inaccurate connector type field name and writeback
  docs in vkms.rst
- [Low] drm/vkms: signed int pointer passed to kstrtouint() in
  connector_type_store()
- [Low] drm/vkms: data race on connector type between configfs store and
  debugfs show
--

commit 2ad1dc41c00a7464af6783aa2f92ce3357deec66
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for connector type

This commit adds a configfs "type" attribute for VKMS connectors to allow
configuring the DRM connector type before enabling the device, along with
ABI and driver documentation.

> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index b58e96a3c273d..f2622b3fd8afd 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst
> @@ -137,10 +137,11 @@ Last but not least, create one or more connectors::
> =20
>    sudo mkdir /config/vkms/my-vkms/connectors/connector0
> =20
> -Connectors have 1 configurable attribute:
> +Connectors have 2 configurable attribute:
> =20
>  - status: Connection status: 1 connected, 2 disconnected, 3 unknown (sam=
e values
>    as those exposed by the "status" property of a connector)
> +- type: Type of connector. Same values as exposed by the "type" field in=
 drm_connector.

[Severity: Low]
In both struct drm_connector and UAPI struct drm_mode_get_connector, the
field is named connector_type rather than type.

Also, connector_type_store() rejects DRM_MODE_CONNECTOR_WRITEBACK with
-EINVAL, so not all values of connector_type are accepted (writeback
connectors are configured via the CRTC writeback attribute instead).

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index fe91168f888d2..26dbb9301b1f2 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c

[ ... ]

> +static ssize_t connector_type_store(struct config_item *item,
> +				    const char *page, size_t count)
> +{
> +	struct vkms_configfs_connector *connector;
> +	int val, ret;
> +
> +	connector =3D connector_item_to_vkms_configfs_connector(item);
> +
> +	ret =3D kstrtouint(page, 10, &val);

[Severity: Low]
Should val be declared as unsigned int instead of int?  kstrtouint() takes
an unsigned int * output parameter, so passing &val causes a
pointer-signedness mismatch (hidden in default builds by -Wno-pointer-sign).

[ ... ]

> +	scoped_guard(mutex, &connector->dev->config->lock) {
> +		if (connector->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_connector_set_type(connector->config, val);
> +	}

[Severity: Low]
Can vkms_config_connector_set_type() race with debugfs reads in
vkms_config_show()?

In device_enabled_store(), disabling a device clears dev->enabled and drops
config->lock before vkms_destroy_locked() calls drm_dev_unregister() to
remove the debugfs vkms_config file.  During that window, a configfs write
can mutate connector_cfg->type while debugfs reads it under rcu_read_lock()
only:

CPU0 (configfs)                   CPU1 (debugfs)
connector_type_store()            vkms_config_show()
  lock(&config->lock)               rcu_read_lock()
  dev->enabled is false
  connector_cfg->type =3D val         vkms_config_connector_get_type()
                                      read connector_cfg->type  <-- data ra=
ce

Neither accessor uses WRITE_ONCE()/READ_ONCE() or serializes with dev_lock,
so this triggers a KCSAN data race and lets vkms_config_show() observe a
mutated connector type on a still-registered device.

[Severity: High]
In commit "drm/vkms: Reference-count vkms_config and vkms_config_connector"
earlier in this series, does vkms_config_destroy_connector() leak a
reference on struct vkms_config?

vkms_config_create_connector() calls vkms_config_get(config), and
vkms_config_destroy_connector() acquires a second reference before dropping
the connector's list reference:

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_destroy_connector() {
	...
	vkms_config_get(connector_cfg->config);
	list_del_rcu(&connector_cfg->link);
	connector_cfg->unlinked =3D true;
	vkms_config_connector_put(connector_cfg);
}

vkms_config_connector_release() only calls vkms_config_put() once, leaving
the extra reference from vkms_config_destroy_connector() unbalanced.  Every
configfs connector removal in connector_release() therefore permanently
leaks struct vkms_config, preventing vkms_config_release() from ever
running.

[Severity: High]
Also in commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector", does vkms_config_create_connector() create an
unreclaimable reference cycle between struct vkms_config and
struct vkms_config_connector?

vkms_config_create_connector() initializes connector_cfg->refcnt to 1
(owned by config->connectors) and also calls vkms_config_get(config):

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_create_connector() {
	...
	kref_init(&connector_cfg->refcnt);

	vkms_config_get(config);
	list_add_tail_rcu(&connector_cfg->link, &config->connectors);
}

Because vkms_config_destroy() only calls vkms_config_put(config), and the
list's reference on each connector is only dropped inside
vkms_config_release(), config->refcnt never reaches zero while any connector
is attached.  Calling vkms_config_destroy() on module unload in vkms_exit()
therefore permanently leaks struct vkms_config and all of its attached
configuration objects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D30
