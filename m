Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87B4606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0ME5SVm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53C8A10E79C;
	Fri, 18 Dec 2026 19:12:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C33C10E7DD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:12:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6DA02403BB;
 Fri, 18 Dec 2026 19:12:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8861F000D9;
 Fri, 18 Dec 2026 19:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621122;
 bh=GnuM8oHrDDdTqBS0ax4jLREMriCupmS5E8JxkbmOoqQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R0ME5SVm0EDHbUkuQnhcwmIXAcJiewgZPl2XDtGE+MHRw//1yFg04US77kqhRPT0l
 TLfr+REV8y7kFQiOgnmqNFU1LRbWqwbwIVX+CHMOKscBEaM9tjUJaR7rdNTmnjiIpy
 HaFCyOnbZc9qJR0nlJvNHcGKsYxM4aXoSJVM4lb/H15/PCL0Gf/Nlw40CeiKoEUneu
 nZVGUg4Zas3rV0gf44GcMnbR38twdPMi0Wxg0rJMKP5YaLniXTHn5hc/DD15KJyPmu
 EQnsvGy3SYO/dbs6hAS9ZezTggRWWMFoD+/VsxodvlgIUpl2mxdRhYvD++rVsZJkvz
 AdzShliTfrHiw==
Message-ID: <sashiko-outbox-278484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 27/42] drm/vkms: Introduce configfs for plane zpos
 property
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:12:01 +0000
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
- [Medium] drm/vkms: unbounded configfs zpos values overflow
  drm_atomic_commit_zpos_cmp()
- [Medium] drm/vkms: vkms_config refcount leak on __vkms_create() error
  paths
- [Low] drm/vkms: zpos ABI docs contradict immutable plane checks and
  omit device rule
- [Low] drm/vkms: data race between plane_zpos_*_store() and
  vkms_config_show()
- [Low] drm/vkms: undisclosed zpos error-handling change in
  vkms_plane_init()
--

commit be6f6e7f57aafaeb06837d85e900053f8ed24f07
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for plane zpos property

This commit exposes five configfs attributes to configure plane zpos
properties and updates vkms_plane_init() to return errors from zpos
property creation.

> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/=
testing/configfs-vkms
> index 312631d129850..2db0c950adc41 100644
> --- a/Documentation/ABI/testing/configfs-vkms
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -174,6 +174,42 @@ Description:
>  	the driver, '-*' to remove all. Reading returns the
>  	supported formats, one fourcc code per line.
> =20
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/zpos_enabled
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable the zpos property. Value: 1 - enabled,
> +	0 - disabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/zpos_mutable
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Create the zpos property as mutable or immutable.
> +	Value: 1 - mutable, 0 - immutable. No effect if
> +	zpos_enabled is not set.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/zpos_initial
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Set the initial zpos value. Must be between zpos_min
> +	and zpos_max. No effect if zpos_enabled is not set.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/zpos_min
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Set the minimal zpos value. No effect if zpos_enabled
> +	is not set.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/zpos_max
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Set the maximal zpos value. No effect if zpos_enabled
> +	is not set.

[Severity: Low]
Does this ABI documentation match the validation enforced by vkms_config?

vkms_config_valid_plane_zpos() returns true immediately when zpos_mutable
is 0, and vkms_plane_init() creates an immutable zpos property using only
zpos_initial.  So zpos_min and zpos_max have no effect when zpos_mutable
is 0, and zpos_initial is only required to lie between them when both
zpos_enabled and zpos_mutable are set.

Also, vkms_config_is_valid() rejects enabling a device with -EINVAL unless
all planes on that device have zpos_enabled set identically, which is not
documented here or in Documentation/gpu/vkms.rst.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index d4dfe7680bb60..fe91168f888d2 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -659,6 +659,176 @@ static ssize_t plane_supported_formats_store(struct=
 config_item *item,
>  	return (ssize_t)ret_count;
>  }
> =20
> +static ssize_t plane_zpos_enabled_show(struct config_item *item, char *p=
age)

[ ... ]

> +static ssize_t plane_zpos_enabled_store(struct config_item *item, const =
char *page,
> +					size_t count)
> +{
> +	struct vkms_configfs_plane *plane;
> +	bool enabled;
> +
> +	plane =3D plane_item_to_vkms_configfs_plane(item);
> +
> +	if (kstrtobool(page, &enabled))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_zpos_enabled(plane->config, enabled);
> +	}
> +
> +	return (ssize_t)count;
> +}

[Severity: Low]
Can the new plane_zpos_*_store() handlers race with vkms_config_show()
during device teardown?

device_enabled_store() clears dev->enabled and drops config->lock before
calling vkms_destroy_locked(), while debugfs stays registered until
__vkms_destroy() calls drm_dev_unregister().  vkms_config_show() reads the
zpos fields under only rcu_read_lock(), without config->lock:

CPU0                     CPU1                        CPU2
device_enabled_store(0)
  dev->enabled =3D false
  unlock(&config->lock)
  vkms_destroy_locked()
                         plane_zpos_enabled_store()  vkms_config_show()
                           lock(&config->lock)         rcu_read_lock()
                           set_zpos_enabled()          get_zpos_enabled()
                                                         <-- data race
  drm_dev_unregister()

This causes KCSAN data races on the five zpos fields and can produce
inconsistent debugfs snapshots.  Clearing dev->enabled under config->lock
after vkms_destroy_locked() completes would close this window.

[ ... ]

> +static ssize_t plane_zpos_initial_store(struct config_item *item, const =
char *page,
> +					size_t count)
> +{
> +	struct vkms_configfs_plane *plane;
> +	unsigned int initial;
> +
> +	plane =3D plane_item_to_vkms_configfs_plane(item);
> +
> +	if (kstrtouint(page, 10, &initial))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_zpos_initial(plane->config, initial);
> +	}
> +
> +	return (ssize_t)count;
> +}

[Severity: Medium]
Can unbounded zpos values accepted here (and in plane_zpos_min_store() and
plane_zpos_max_store()) overflow the zpos sort comparator during atomic
commits?

vkms_config_valid_plane_zpos() enforces no upper bound such as INT_MAX, and
vkms_modeset_init() enables normalize_zpos, so atomic commits sort planes
with drm_atomic_commit_zpos_cmp():

drivers/gpu/drm/drm_blend.c:drm_atomic_commit_zpos_cmp() {
	...
	if (sa->zpos !=3D sb->zpos)
		return sa->zpos - sb->zpos;
	...
}

When two planes on the same CRTC differ in zpos by more than INT_MAX (for
example 0 and 3000000000), the unsigned subtraction wraps when converted to
signed int and inverts or breaks the ordering, corrupting normalized_zpos
and plane stacking order.  Either cap zpos values to INT_MAX in VKMS or
make drm_atomic_commit_zpos_cmp() use a relational comparison.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkm=
s_plane.c
> index 3d06638b5bfff..568a5052fb3f6 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -224,6 +224,7 @@ struct vkms_plane *vkms_plane_init(struct vkms_device=
 *vkmsdev,
>  {
>  	struct drm_device *dev =3D &vkmsdev->drm;
>  	struct vkms_plane *plane;
> +	int ret;

[ ... ]

> @@ -257,13 +258,19 @@ struct vkms_plane *vkms_plane_init(struct vkms_devi=
ce *vkmsdev,
>  		vkms_initialize_colorops(&plane->base);
>  	if (vkms_config_plane_get_zpos_enabled(plane_cfg)) {
>  		if (vkms_config_plane_get_zpos_mutable(plane_cfg)) {
> -			drm_plane_create_zpos_property(&plane->base,
> -						       vkms_config_plane_get_zpos_initial(plane_cfg),
> -						       vkms_config_plane_get_zpos_min(plane_cfg),
> -						       vkms_config_plane_get_zpos_max(plane_cfg));
> +			ret =3D drm_plane_create_zpos_property(
> +				&plane->base,
> +				vkms_config_plane_get_zpos_initial(plane_cfg),
> +				vkms_config_plane_get_zpos_min(plane_cfg),
> +				vkms_config_plane_get_zpos_max(plane_cfg));
> +			if (ret)
> +				return ERR_PTR(ret);
>  		} else {
> -			drm_plane_create_zpos_immutable_property(&plane->base,
> -								 vkms_config_plane_get_zpos_initial(plane_cfg));
> +			ret =3D drm_plane_create_zpos_immutable_property(
> +				&plane->base,
> +				vkms_config_plane_get_zpos_initial(plane_cfg));
> +			if (ret)
> +				return ERR_PTR(ret);
>  		}
>  	}

[Severity: Medium]
Does returning an error here leak the vkms_config reference acquired in
__vkms_create()?

__vkms_create() takes a reference on cfg with __free(vkms_config_put), then
clears cfg with no_free_ptr(cfg) when assigning vkms_device->config before
calling vkms_modeset_init().  If drm_plane_create_zpos_property() or
drm_plane_create_zpos_immutable_property() fails, __vkms_create() unwinds
via out_devres without calling vkms_config_put(), permanently leaking the
struct vkms_config and its child objects.  Keeping cfg armed until
__vkms_create() succeeds avoids the leak.

[Severity: Low]
This change to propagate errors from drm_plane_create_zpos_property() and
drm_plane_create_zpos_immutable_property() is not mentioned in the commit
message and is unrelated to configfs.  Should it be folded into commit
"drm/vkms: Introduce config for plane zpos property" or described in the
commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D27
