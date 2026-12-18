Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B58606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWYf88sf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4354F10E6BB;
	Fri, 18 Dec 2026 18:54:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FD7610E6BB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:54:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1673A43EE1;
 Fri, 18 Dec 2026 18:54:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB23F1F000D9;
 Fri, 18 Dec 2026 18:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620052;
 bh=onVPGMzrXYBDQpNq3wn1/g4Fv54Hpdf4DJeVMHnt/K4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FWYf88sfpOI42sxGt4ymhQake6o2E0X6LMyLk5G0vMOH+18bDQj9unluBFSKMhYbu
 pLhMCQX5tN8YgBntelMkbC+CHkrFzv3tcU4F+PAgs9WENWtvUPVZ7A+7qfkFWUxc0Z
 6IPwmXpkZ/TgRsRF83Hvj3uQGvjnu4epKGL+rotiq3NBkaOrs/w8UY6j0mXtlDo1pf
 yagksquHD6gP6PDi9Uz3P4784NHtRBMHGF1jAA7yYd8pM3Vk9aPwbjR8uKJy92IZjc
 JmGRs4Oo4AAAxIDCDcDxnWYvrwWosdpNT7FRmJH36jirbcxmHJGkB7uQgLrB66zFXn
 xV6ebd7UF9D/Q==
Message-ID: <sashiko-outbox-278455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/42] drm/vkms: Introduce config for plane name
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:54:11 +0000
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
- [Medium] drm/vkms: missing rcu_barrier() on vkms_init() error paths
  after call_rcu()
- [Medium] drm/vkms: vkms_exit() skips rcu_barrier() when default_config
  is NULL
- [Medium] drm/vkms: RCU race in vkms_config_plane_set_name() and
  vkms_config_show()
- [Medium] drm/vkms: plane name RCU race and undocumented
  locking/lifetime API contract
--

commit 3d059c826c6a18ec2b32557e1c9ae121369bc5fb
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for plane name

This commit adds a configurable plane name field to vkms_config_plane,
exposes it in debugfs, and passes it to drmm_universal_plane_alloc()
during plane initialization.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 84574bfef38de..f7ef79368f771 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> +static void vkms_config_plane_rcu_free(struct rcu_head *head)
> +{
> +	struct vkms_config_plane *plane_cfg =3D
> +		container_of(head, struct vkms_config_plane, rcu);
> +
> +	kfree(plane_cfg->name);
> +	kfree(plane_cfg);
> +}
> +
>  void vkms_config_destroy_plane(struct vkms_config_plane *plane_cfg)
>  {
>  	xa_destroy(&plane_cfg->possible_crtcs);
>  	list_del_rcu(&plane_cfg->link);
> -	kfree_rcu(plane_cfg, rcu);
> +	call_rcu(&plane_cfg->rcu, vkms_config_plane_rcu_free);
>  }

[Severity: Medium]
Can module init failure leave vkms_config_plane_rcu_free() queued after
vkms.ko is unloaded?

If vkms_create() fails in vkms_init() (or vkms_config_default_create()
fails after creating a plane), vkms_config_destroy() calls
vkms_config_destroy_plane() and queues vkms_config_plane_rcu_free() in
module text via call_rcu().  vkms_init() returns without rcu_barrier(),
and vkms_exit() does not run on init failure.

Because free_module() calls synchronize_rcu() rather than rcu_barrier(),
vkms.ko text can be unmapped before the callback executes, causing a
page fault.  Calling rcu_barrier() on the vkms_init() error paths would
drain pending callbacks before unload.

[Severity: Medium]
As reported by Oarora Etimis on v7 [1], can vkms_exit() skip
rcu_barrier() when default_config is NULL?

When the module is loaded with create_default_dev=3D0, removing a ConfigFS
plane calls plane_release() -> vkms_config_destroy_plane() and queues
vkms_config_plane_rcu_free() via call_rcu().  On unload, vkms_exit()
returns early on "if (!default_config)" before reaching rcu_barrier(),
leaving the callback able to execute in unmapped module text.

Calling rcu_barrier() unconditionally before returning from vkms_exit()
would avoid this.

> +int __must_check vkms_config_plane_set_name(struct vkms_config_plane *pl=
ane_cfg,
> +					    const char *name, size_t name_len)
> +{
> +	char *new_name;
> +
> +	new_name =3D kmemdup_nul(name, name_len, GFP_KERNEL);
> +	if (name && !new_name)
> +		return -ENOMEM;
> +
> +	kfree(plane_cfg->name);
> +	plane_cfg->name =3D new_name;
> +
> +	return 0;
> +}

[Severity: Medium]
Can vkms_config_plane_set_name() race with RCU readers in
vkms_config_show()?

vkms_config_show() walks config->planes under scoped_guard(rcu) without
config->lock and evaluates vkms_config_plane_get_name() twice.
vkms_config_plane_set_name() frees the old name synchronously before
updating plane_cfg->name with a plain store:

CPU0 (debugfs)                    CPU1 (ConfigFS)
                                  device_enabled_store(0)
                                    dev->enabled =3D false
                                    unlock(&config->lock)
vkms_config_show()
  rcu_read_lock()
                                  make_plane_group()
                                    lock(&config->lock)
                                    vkms_config_create_plane()
                                      list_add_tail_rcu(...)
                                    vkms_config_plane_set_name()
                                      kfree(plane_cfg->name)
                                      plane_cfg->name =3D new_name
  seq_printf(...,
    vkms_config_plane_get_name(), <-- data race / use-after-free
    vkms_config_plane_get_name())

Because device_enabled_store(0) drops config->lock before
drm_dev_unregister() removes debugfs, a concurrent reader can observe
new_name without release/acquire ordering (risking uninitialized or
unterminated reads on weakly ordered CPUs).  Replacing a non-NULL name
also causes a use-after-free and double-read TOCTOU in seq_printf().

Annotating plane_cfg->name with __rcu (using rcu_assign_pointer(),
deferred RCU free of the old name, and a single rcu_dereference() into a
local variable in vkms_config_show()) or taking config->lock in
vkms_config_show() would close this race.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vk=
ms_config.h
> index 86e7bd6a268ff..ca0deac09ca59 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h

[ ... ]

> +/**
> + * vkms_config_plane_set_name() - Set the plane name
> + * @plane_cfg: Plane to set the name to
> + * @name: New plane name. The name is copied.
> + * @name_len: Lenght of the name
> + *
> + * Returns: -ENOMEM if the memory allocation failed, 0 in case of success
> + */
> +int __must_check vkms_config_plane_set_name(struct vkms_config_plane *pl=
ane_cfg,
> +					    const char *name, size_t name_len);
> +
> +/**
> + * vkms_config_plane_get_name - Get the plane name
> + * @plane_cfg: Plane to get the name from
> + */
> +static inline const char *
> +vkms_config_plane_get_name(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->name;
> +}

[Severity: Medium]
Should the locking and lifetime contract for vkms_config_plane_set_name()
and vkms_config_plane_get_name() be documented and enforced?

vkms_config_plane_get_name() returns a raw borrowed pointer to a mutable
heap string without stating whether callers must hold config->lock or an
RCU read lock, how long the pointer remains valid, or that passing NULL
to vkms_config_plane_set_name() clears the name.

That missing contract already shows up in this patch, where
vkms_config_show() calls vkms_config_plane_get_name() under RCU without
rcu_dereference() while vkms_config_plane_set_name() updates and frees
the string without RCU synchronization.

[1] https://lore.kernel.org/r/awlqNR4-W6a8w6QN@Oarora

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D15
