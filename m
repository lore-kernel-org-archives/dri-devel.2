Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635B6606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUXNEEBr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDCE9113825;
	Fri, 18 Dec 2026 19:08:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D700113825
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:08:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8699E45578;
 Fri, 18 Dec 2026 19:08:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B7C1F000DC;
 Fri, 18 Dec 2026 19:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620913;
 bh=fR5DXDl/KaDK2puO5f8vPAu/fdtp4oP2PGBSgA3pCEI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YUXNEEBrHk2IKMn1Omw0KUJ3xIzfJSJ1Kd4tWuiBwDDyr6xu3KejTk5UGhbgWx/ey
 2JICLoQP2pY7zRJzwP/buhGC9Bx89roJG3akF1JK0eyTYnhyOZqgpdcIrnYTv4wgAB
 0vW+egB6MUscuZ/HVEIaOXuSpsIw0PX2/8J9JDV5Y89gW1mu+jV4nrb+GBplwCYZuG
 +mmtM6IZo7YX0UXOMB6SCd/QWOswtW5i9tE5PIk7uyFNtZdNbQkVl1JhbIt2w7KIuh
 BC5y2ZEfGvxIOV8T9aQBVgLD1xerb3hjHOMPFO3RdXyvNB4debbifoiOcXO3aokiCp
 MAkEMgDtVaXUA==
Message-ID: <sashiko-outbox-278479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 24/42] drm/vkms: Introduce configfs for plane format
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:08:31 +0000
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
- [Medium] drm/vkms: UAF on supported_formats in
  plane_supported_formats_store()
- [Low] drm/vkms: plane_supported_formats_store() casts away const and
  ignores strim()
--

commit 52abd29894fd29be2b7d929489b4fd8ddc63f84b
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for plane format

This commit adds a supported_formats configfs attribute for VKMS planes,
allowing userspace to add or remove individual fourcc formats or enable
and disable all supported formats.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index fb9d543749f75..d4dfe7680bb60 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c

[ ... ]

> @@ -574,6 +577,88 @@ static ssize_t plane_default_color_encoding_store(st=
ruct config_item *item,

[ ... ]

> +static ssize_t plane_supported_formats_store(struct config_item *item,
> +					     const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane;
> +	ssize_t ret_count =3D count;
> +	int ret =3D 0;
> +
> +	plane =3D plane_item_to_vkms_configfs_plane(item);
> +
> +	count =3D strlen(strim((char *)page));
> +
> +	if (count < 2 || count > 5)
> +		return -EINVAL;
> +
> +	if (page[0] !=3D '+' && page[0] !=3D '-')
> +		return -EINVAL;

[Severity: Low]
Should plane_supported_formats_store() avoid casting away const on page
and discarding the pointer returned by strim()?

strim() writes a NUL byte in place to trim trailing whitespace, which
breaks the const char * contract of configfs_attribute.store even though
configfs currently backs page with a writable kmalloc buffer.  It also
strips leading whitespace by returning skip_spaces(s) without shifting the
buffer, so discarding its return value leaves page[0] and &page[1]
indexing the original pointer while count reflects the trimmed length.

Parsing a const char * pointer via skip_spaces() and decrementing the
length from the end for trailing whitespace would avoid both issues.

[ ... ]

> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		char fmt[4] =3D { ' ', ' ', ' ', ' ' };
> +		u32 fourcc;
> +
> +		memcpy(fmt, &page[1], min(count - 1, 4));
> +
> +		fourcc =3D fourcc_code(fmt[0], fmt[1], fmt[2], fmt[3]);
> +
> +		if (page[0] =3D=3D '+' && page[1] =3D=3D '*')
> +			ret =3D vkms_config_plane_add_all_formats(plane->config);
> +		else if (page[0] =3D=3D '-' && page[1] =3D=3D '*')
> +			vkms_config_plane_remove_all_formats(plane->config);
> +		else if (page[0] =3D=3D '+')
> +			ret =3D vkms_config_plane_add_format(plane->config, fourcc);
> +		else if (page[0] =3D=3D '-')
> +			vkms_config_plane_remove_format(plane->config, fourcc);

[Severity: Medium]
Can plane_supported_formats_store() trigger a use-after-free on
supported_formats when racing with device disablement and debugfs reads?

device_enabled_store() clears dev->enabled and drops dev->config->lock
before vkms_destroy_locked() calls drm_dev_unregister() to remove debugfs
and drain vkms_config_show().  vkms_config_show() only holds
rcu_read_lock() while show_formats() iterates plane_cfg->supported_formats.

CPU0                     CPU1                      CPU2
device_enabled_store()                             vkms_config_show()
  lock(dev_lock)                                     rcu_read_lock()
  lock(config->lock)                                 show_formats(...)
  dev->enabled =3D false
  unlock(config->lock)
  vkms_destroy_locked()
    drm_dev_unregister() plane_supported_formats_store()
      ...                  lock(config->lock)
                           dev->enabled =3D=3D false
                           vkms_config_plane_remove_all_formats()
                             kfree(supported_formats)
                                                     &formats[i]
                                                       <-- use-after-free

vkms_config_plane_remove_all_formats() frees supported_formats immediately
with kfree() and sets it to NULL without an RCU grace period, and
vkms_config_plane_add_format() / vkms_config_plane_add_all_formats() use
krealloc_array(), which can also free the old array synchronously.  This
leaves show_formats() exposed to a use-after-free, NULL pointer
dereference, or out-of-bounds read.

Holding dev->config->dev_lock here (or updating supported_formats under
RCU) would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D24
