Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B755D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNMhxsJo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 204F2113A05;
	Fri, 18 Dec 2026 19:11:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB27F113848
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:11:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D47ED600F9;
 Fri, 18 Dec 2026 19:11:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7999D1F000D9;
 Fri, 18 Dec 2026 19:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621068;
 bh=D5FiCky8R4CsAXHFvLxXSF2hsN3lxEDJeP0EZDax46Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hNMhxsJoFgPORedXBUPILdcr0ZNnqYecH0e4UCy3LnPTJtgxTkMLCQWLYXRWVy7TF
 IyvQ/sHEQy1BfwyekhyCtAUb6ZOpSL8hd9JWLHTO4VLzi5ecMj1uNnZaoQ+ZQ+TGTC
 egq997X5rSkb9V0uZu42XsUOIhb8g8dHwtUbTrePvDwsTJYVqYtNrXuAKpXLQIK99r
 96jrxxM1Ha1AlBJMwtE/HmxVS8dSR6L+YKirpN2xfL+Sweq/mQg8BmxEPyR7k+FgyD
 OPtEwJYOrRTNsx7qvbwh+IvrvUvYUZA6Pvd6opbCwtpAUxIlpBLawU9bFFO2b8hjKm
 qqZBiqvybwU4g==
Message-ID: <sashiko-outbox-278483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 26/42] drm/vkms: Introduce config for plane zpos
 property
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:11:08 +0000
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
- [Medium] drm/vkms: unbounded zpos values overflow
  drm_atomic_commit_zpos_cmp()
- [Medium] drm/vkms: UAF and data races in vkms_config_show() under RCU
--

commit 51b9cfa78e541ca2b0e96de2be466e7a0d09d228
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for plane zpos property

This commit adds configuration fields, accessors, validation, debugfs
output, and kunit tests for the plane zpos property, and creates mutable
or immutable zpos properties in vkms_plane_init().

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 6d50c73a36d48..6f32fab309daa 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -287,6 +290,34 @@ bool vkms_config_valid_plane_color_range(const struc=
t vkms_config *config,
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_color_range);
> =20
> +VISIBLE_IF_KUNIT
> +bool vkms_config_valid_plane_zpos(const struct vkms_config *config,
> +				  const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev =3D config->dev ? &config->dev->drm : NULL;
> +
> +	if (!vkms_config_plane_get_zpos_enabled(plane_cfg) ||
> +	    !vkms_config_plane_get_zpos_mutable(plane_cfg))
> +		return true;
> +
> +	if (vkms_config_plane_get_zpos_initial(plane_cfg) >
> +	    vkms_config_plane_get_zpos_max(plane_cfg)) {
> +		drm_info(dev, "Configured initial zpos value bigger than zpos max\n");
> +		return false;
> +	}
> +
> +	if (vkms_config_plane_get_zpos_max(plane_cfg) <
> +	    vkms_config_plane_get_zpos_min(plane_cfg) ||
> +	    vkms_config_plane_get_zpos_initial(plane_cfg) <
> +	    vkms_config_plane_get_zpos_min(plane_cfg)) {
> +		drm_info(dev, "Configured zpos value outside (zpos min; zpos max)\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_zpos);

[Severity: Medium]
Can unbounded zpos values overflow the comparator in
drm_atomic_commit_zpos_cmp()?

vkms_config_valid_plane_zpos() accepts values up to UINT_MAX (including
when zpos_mutable is false), and vkms_plane_init() exposes them as DRM
zpos properties.  Because vkms_modeset_init() sets normalize_zpos, atomic
commits sort planes via drm_atomic_commit_zpos_cmp():

drivers/gpu/drm/drm_blend.c:drm_atomic_commit_zpos_cmp() {
	...
	if (sa->zpos !=3D sb->zpos)
		return sa->zpos - sb->zpos;
	...
}

When two active planes differ in zpos by more than INT_MAX (for example 0
and 0x80000001U), the signed int conversion overflows and inverts the
order, corrupting plane stacking.  Capping zpos values at INT_MAX in
vkms_config_valid_plane_zpos() for both mutable and immutable planes would
prevent the overflow.

[ ... ]

> @@ -573,6 +620,16 @@ static int vkms_config_show(struct seq_file *m, void=
 *data)
>  			show_formats(m, vkms_config_plane_get_supported_formats(plane_cfg),
>  				     vkms_config_plane_get_supported_formats_count(plane_cfg));
>  			seq_puts(m, "\n");
> +			seq_printf(m, "\tzpos_enabled=3D%s\n",
> +				   str_true_false(vkms_config_plane_get_zpos_enabled(plane_cfg)));
> +			seq_printf(m, "\tzpos_mutable=3D%s\n",
> +				   str_true_false(vkms_config_plane_get_zpos_mutable(plane_cfg)));
> +			seq_printf(m, "\tzpos_min=3D%u\n",
> +				   vkms_config_plane_get_zpos_min(plane_cfg));
> +			seq_printf(m, "\tzpos_initial=3D%u\n",
> +				   vkms_config_plane_get_zpos_initial(plane_cfg));
> +			seq_printf(m, "\tzpos_max=3D%u\n",
> +				   vkms_config_plane_get_zpos_max(plane_cfg));
>  		}

[Severity: Medium]
Can vkms_config_show() hit a use-after-free on supported_formats or data
races on the new zpos fields because it runs under RCU without
config->lock?

In vkms_configfs.c, device_enabled_store() clears dev->enabled and drops
config->lock before vkms_destroy_locked() calls drm_dev_unregister().
While drm_dev_unregister() waits for an active debugfs reader, configfs
writers can acquire config->lock and mutate the plane configuration:

CPU0                               CPU1
vkms_config_show()
  scoped_guard(rcu)
  formats =3D
    plane_cfg->supported_formats
                                   plane_supported_formats_store()
                                     lock(&config->lock)
                                     vkms_config_plane_remove_all_formats()
                                       kfree(plane_cfg->supported_formats)
  show_formats(..., formats, ...)
    seq_printf(..., &formats[i])  <-- use-after-free

Because vkms_config_plane_remove_all_formats() frees supported_formats
without RCU deferral, show_formats() can dereference freed memory or a
NULL pointer.  The plain loads of the new zpos_* fields here also have
data races against concurrent configfs updates.

Holding config->lock in vkms_config_show() would serialize it against
configfs mutations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D26
