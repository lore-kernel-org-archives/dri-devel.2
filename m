Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E267606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnndEIfr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EAE610E371;
	Fri, 18 Dec 2026 18:53:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FA8110E6BB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:53:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F1FBF41671;
 Fri, 18 Dec 2026 18:53:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35561F000D9;
 Fri, 18 Dec 2026 18:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620030;
 bh=dLqBQKDtO5wgeCuj5iPFRUC5klSwWe0ZN3LOrj3WKS4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VnndEIfrTXJbgBSLIcyPvvk/U61N7j8JahSSssiuPXWnordfHN02qwS8AcuSxKgL+
 BZy+kYdsGrDD07Q1+bInP7BfqW7X09nNhDMJzFn0+MT7VWR80Ow3ZpBUoZUcgXLBYZ
 f2ppGmCnhkTJ+jrnVLHG0J3lvhXFSpnxMNGWBTxpcIdBysBba2402X4CFldJsLe1Tr
 nScxKElgdTVHD9PZjbYNGoYH/QjQpd0fb8dr6qboWl1l5l7nkwjQ1BJTZF1A3zSgve
 X/08MCRiIZzanG1R7T5af8pLTuXidZKa2Yl1UlLs5GjBCGDu9v0jSrE3jCOqRmCkW+
 gKpaKMCTsd9tg==
Message-ID: <sashiko-outbox-278454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/42] drm/vkms: Use plane folder name as plane name
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:53:50 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/vkms: data race on plane_cfg->name in make_plane_group()
- [Medium] drm/vkms: missing rcu_barrier() in vkms_exit() when
  default_config is NULL
--

commit 9d8fd6ec09d5a3e533c25c14c6cf582dcf742ad5
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Use plane folder name as plane name

This commit derives each DRM plane's name from its configfs directory
name in make_plane_group() via vkms_config_plane_set_name(), and updates
the configfs ABI documentation accordingly.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 73b43acb3a5b4..8580387688302 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -375,6 +375,13 @@ static struct config_group *make_plane_group(struct =
config_group *group,
>  			return ERR_PTR(ret);
>  		}
> =20
> +		ret =3D vkms_config_plane_set_name(plane->config, name, strlen(name));

[Severity: Medium]
Can setting plane->config->name here race with lockless RCU readers in
vkms_config_show()?

vkms_config_create_plane() already publishes plane->config to
config->planes via list_add_tail_rcu().  vkms_config_plane_set_name()
then assigns plane_cfg->name with a plain store without release ordering,
while vkms_config_show() traverses config->planes under rcu_read_lock()
without config->lock and reads plane_cfg->name twice via plain loads.

When device_enabled_store() disables a device, it clears dev->enabled and
drops dev->config->lock before vkms_destroy_locked() calls
drm_dev_unregister(), leaving a window where both run concurrently:

CPU0 (vkms_config_show)          CPU1 (make_plane_group)
rcu_read_lock()
                                 vkms_config_create_plane()
                                   list_add_tail_rcu(&plane_cfg->link, ...)
                                 vkms_config_plane_set_name()
                                   new_name =3D kmemdup_nul(...)
                                   plane_cfg->name =3D new_name
list_for_each_entry_rcu(...)
  vkms_config_plane_get_name()   <-- data race / missing release-acquire
  seq_printf(..., name)

On weakly-ordered architectures, vkms_config_show() can observe the new
pointer before the string contents and NUL terminator from kmemdup_nul()
are visible, causing seq_printf() to read uninitialized memory or walk
past the buffer.  Passing the name into vkms_config_create_plane() before
list_add_tail_rcu(), or publishing and reading plane_cfg->name with RCU
accessors, would avoid this.

> +		if (ret) {
> +			vkms_config_destroy_plane(plane->config);
> +			kfree(plane);
> +			return ERR_PTR(ret);
> +		}

[Severity: Medium]
Does calling vkms_config_destroy_plane() here leave a pending RCU
callback that can outlive module unload when create_default_dev=3D0?

vkms_config_destroy_plane() frees the plane configuration through
call_rcu(&plane_cfg->rcu, vkms_config_plane_rcu_free), which resides in
the vkms module text.  When the module is loaded with
create_default_dev=3D0, default_config is NULL and vkms_exit() returns
before rcu_barrier():

drivers/gpu/drm/vkms/vkms_drv.c:vkms_exit() {
	vkms_configfs_unregister();

	if (!default_config)
		return;

	vkms_destroy(default_config);
	vkms_config_put(default_config);
	rcu_barrier();
}

Since neither configfs_unregister_subsystem() nor module teardown calls
rcu_barrier(), unloading vkms while vkms_config_plane_rcu_free() is still
pending can execute unmapped module text and crash the kernel.  Calling
rcu_barrier() unconditionally in vkms_exit() would ensure all queued
callbacks complete before unload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D16
