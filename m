Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6060A606A688
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgd3YEx8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2D7210F223;
	Fri, 18 Dec 2026 19:07:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0551B10F234
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:07:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE1CD44080;
 Fri, 18 Dec 2026 19:07:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873021F000D9;
 Fri, 18 Dec 2026 19:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620860;
 bh=aX5GjEdCKlqntBgsK7t8IpXc1CYC4b2bJWMu51mTn5U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xgd3YEx8nFxe14+vVEHvZpV70JyqNEy/MnlGBV8fydhLj7ld3o5MmPxQwtqpy3mPu
 sqYWRlP/Q7BZTrCbi5QV+0/0ZUMFB5j33+fAeZgiN1cnVTwDBiyvLXhmN/6WeRqqbi
 uhEDdKv0DQ9VcmkqQ7CrIgePuGDcPfnRIWvLZ0P15SqXQpr13TJQ9pmJtRRXflvhpH
 bTfsDhxRlxMyNFe/pJsyA9CXRPDorRayhsLVWT6lp7qkvN3wiKNeeZ7wFZ0+VDP6c/
 jw6GuMdbCR6Km0psjDjRbo9n38Oy2QrSjYn6bjaVsklYSwxCIU28K86y8JFbWWFcea
 kaawDllD6oV1g==
Message-ID: <sashiko-outbox-278476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 23/42] drm/vkms: Introduce config for plane format
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:07:40 +0000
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
- [Medium] drm/vkms: RCU race and UAF on plane supported_formats in
  vkms_config_show()
- [Medium] drm/vkms: RCU publication race on plane name in
  vkms_config_show()
- [Low] drm/vkms: missing EXPORT_SYMBOL_IF_KUNIT on plane format config
  helpers
- [Low] drm/vkms: non-const plane format getters break const-correctness
- [Low] drm/vkms: stale vkms_formats comment in
  get_pixel_read_line_function()
--

commit 6160cc3bce479272cc9af75a5ffe33eeb78708b1
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for plane format

This commit moves the supported plane format list from vkms_plane.c into
vkms_config.c and adds per-plane format configuration helpers, validation,
and debugfs output.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index c007b99a64215..6d50c73a36d48 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -473,6 +522,15 @@ static __nocfi void show_bitfield(struct seq_file *m=
, uint32_t value, const char
>  	}
>  }
> =20
> +static void show_formats(struct seq_file *m, u32 *formats, size_t format=
s_count)
> +{
> +	for (int i =3D 0; i < formats_count; i++) {
> +		seq_printf(m, "%p4cc", &formats[i]);
> +		if (i !=3D formats_count - 1)
> +			seq_puts(m, ", ");
> +	}
> +}
> +
>  static int vkms_config_show(struct seq_file *m, void *data)
>  {
> @@ -511,6 +569,10 @@ static int vkms_config_show(struct seq_file *m, void=
 *data)
>  			seq_puts(m, "\n");
>  			seq_printf(m, "\tdefault color range=3D%s\n",
>  				   drm_get_color_range_name(vkms_config_plane_get_default_color_rang=
e(plane_cfg)));
> +			seq_puts(m, "\tsupported formats=3D");
> +			show_formats(m, vkms_config_plane_get_supported_formats(plane_cfg),
> +				     vkms_config_plane_get_supported_formats_count(plane_cfg));
> +			seq_puts(m, "\n");
>  		}
> =20
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {

[Severity: Medium]
Can vkms_config_show() hit a use-after-free, NULL pointer dereference, or
out-of-bounds read on plane_cfg->supported_formats when racing with plane
format updates?

vkms_config_show() runs under scoped_guard(rcu) without holding
vkmsdev->config->lock, and passes plain loads of supported_formats and
supported_formats_count to show_formats().  In vkms_configfs.c,
device_enabled_store() clears dev->enabled and drops dev->config->lock befo=
re
vkms_destroy_locked() calls drm_dev_unregister() to tear down debugfs, so a
configfs format update (exposed in the following patch) can race with a live
debugfs reader:

CPU0 (debugfs)                      CPU1 (configfs)
vkms_config_show()                  device_enabled_store(0)
  scoped_guard(rcu)                   lock(&config->lock)
    ...                               dev->enabled =3D false
                                      unlock(&config->lock)
    f =3D plane_cfg->supported_formats
    n =3D plane_cfg->supported_formats_count
                                    vkms_config_plane_add_format()
                                      krealloc_array(...)  /* frees f */
    show_formats(m, f, n)
      &formats[i]  <-- use-after-free

vkms_config_plane_add_all_formats() and vkms_config_plane_remove_all_format=
s()
likewise free supported_formats synchronously and update the pointer and co=
unt
non-atomically, which can pair a stale non-zero count with a NULL or smaller
buffer.  vkms_config_plane_remove_format() also mutates the array and count=
 in
place concurrently with lockless readers.  The locking requirements for the=
se
new helpers are not documented in vkms_config.h either.

Taking scoped_guard(mutex, &vkmsdev->config->lock) in vkms_config_show(), or
storing the format array and count in an RCU-managed object published with
rcu_assign_pointer() and freed with kfree_rcu(), would close this race.

[Severity: Medium]
Does vkms_config_show() also have an RCU publication race on plane_cfg->name
(introduced earlier in this series)?

make_plane_group() calls vkms_config_create_plane(), which adds plane_cfg to
config->planes via list_add_tail_rcu(), and only afterward calls
vkms_config_plane_set_name().  vkms_config_plane_set_name() allocates the
copy with kmemdup_nul(), synchronously calls kfree(plane_cfg->name), and
writes plane_cfg->name with a plain store:

CPU0 (debugfs)                      CPU1 (configfs)
vkms_config_show()                  make_plane_group()
  scoped_guard(rcu)                   vkms_config_create_plane()
                                        list_add_tail_rcu(...)
    ...                               vkms_config_plane_set_name()
                                        new_name =3D kmemdup_nul(...)
                                        plane_cfg->name =3D new_name
    seq_printf(..., plane_cfg->name)
      <-- may read uninitialized bytes (no release/acquire)

During the same device-disablement window where debugfs is still live,
vkms_config_show() reads plane_cfg->name twice with plain loads without
config->lock or rcu_dereference().  On weakly-ordered architectures,
seq_printf() can see the new pointer before the copied bytes and NUL
terminator are visible, and calling vkms_config_plane_set_name() on an
already-named plane would also cause a use-after-free.

[ ... ]

> @@ -716,6 +784,80 @@ static struct vkms_config_plane *vkms_config_crtc_ge=
t_plane(const struct vkms_co
>  	return NULL;
>  }
> =20
> +int __must_check vkms_config_plane_add_all_formats(struct vkms_config_pl=
ane *plane_cfg)
> +{

[ ... ]

> +int __must_check vkms_config_plane_add_format(struct vkms_config_plane *=
plane_cfg, u32 drm_format)
> +{

[ ... ]

> +void vkms_config_plane_remove_all_formats(struct vkms_config_plane *plan=
e_cfg)
> +{

[ ... ]

> +void vkms_config_plane_remove_format(struct vkms_config_plane *plane_cfg=
, u32 drm_format)
> +{

[ ... ]

> +}

[Severity: Low]
Should these four public helpers be exported with EXPORT_SYMBOL_IF_KUNIT()
like the rest of the vkms_config API?

CONFIG_DRM_VKMS_KUNIT_TEST builds vkms-kunit-tests.o as a separate module
when set to m, so any KUnit test calling these functions will fail to link
with undefined symbol errors.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vk=
ms_config.h
> index 2a6615eae499f..942f5a14ed800 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h

[ ... ]

> @@ -526,6 +530,54 @@ bool vkms_config_valid_plane_color_range(const struc=
t vkms_config *config,
>  					 const struct vkms_config_plane *plane_cfg);
>  #endif
> =20
> +static inline u32 *
> +vkms_config_plane_get_supported_formats(const struct vkms_config_plane *=
plane_cfg)
> +{
> +	return plane_cfg->supported_formats;
> +}
> +
> +static inline unsigned int
> +vkms_config_plane_get_supported_formats_count(struct vkms_config_plane *=
plane_cfg)
> +{
> +	return plane_cfg->supported_formats_count;
> +}

[Severity: Low]
Should vkms_config_plane_get_supported_formats() return const u32 *, and
should vkms_config_plane_get_supported_formats_count() take a const
struct vkms_config_plane *?

Returning a mutable u32 * from a const plane config allows callers to modify
the validated format array directly, where an unsupported format triggers
BUG() in get_pixel_read_line_function().  Omitting const on
vkms_config_plane_get_supported_formats_count() is inconsistent with the
sibling plane getters and prevents const helpers from calling it without a
cast.  show_formats() in vkms_config.c can likewise take const u32 *.

> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkm=
s_plane.c
> index ce0c1a201ca16..1078588d9cf9e 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -15,44 +15,6 @@
>  #include "vkms_drv.h"
>  #include "vkms_formats.h"
> =20
> -static const u32 vkms_formats[] =3D {
> -	DRM_FORMAT_ARGB8888,

[Severity: Low]
Should the comment in get_pixel_read_line_function() in
drivers/gpu/drm/vkms/vkms_formats.c be updated now that vkms_formats has be=
en
moved and renamed to vkms_supported_plane_formats in vkms_config.c?

Its default branch comment still says that supported formats must be listed
in vkms_formats in vkms_plane.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D23
