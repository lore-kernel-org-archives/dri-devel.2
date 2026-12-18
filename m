Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EF9606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZTwZ3pI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89CB110E9A5;
	Fri, 18 Dec 2026 19:26:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2007D113A2C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:26:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51FCC60C9F;
 Fri, 18 Dec 2026 19:26:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2AF1F000DA;
 Fri, 18 Dec 2026 19:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797622002;
 bh=+N5MrDe+Rlg+oPpY2c/Is96xT8P3GfKDKVOchPq91QY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GZTwZ3pI7MlEnIGNu1TaKswfkKzOpY9w26W7wT7TC8NPr15JN2sW8JOkqGBCr7Jy4
 AyEjE1fbkge40YGFc4NpwiSj2iyPdchiZ+tw18YSQincnOKMH6ogg5zBMfxWPh+nXC
 RWg9sxoWtT1rm5pENCrI1NGQ56n+gIuuyuUj/ZMvhDCliYqAa7teIcsvwLJEIR01h9
 JXcJAF7XHBFu4pvb7KyQxFWdRyGy9xG+71UUfm9kubDb+Rfvqlm0BVfH62WxsHfPqm
 LyU9qJ4Xbqfa+Sy8ZAbtvrr3Dhj70fOgmzeHwNnqha1O+nOt9YgLcmLgVp40RxZm6/
 BqaX45lb8NhXQ==
Message-ID: <sashiko-outbox-278508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 36/42] drm/vkms: Introduce configfs for connector EDID
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:26:41 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/vkms: unbalanced vkms_config_get() in
  vkms_config_create_connector()
- [High] drm/vkms: vkms_exit() skips rcu_barrier() when default_config
  is NULL
- [Medium] drm/vkms: CONFIGFS_ATTR for edid breaks clear, 4K writes, and
  bin ABI
- [Medium] drm/vkms: missing NUL terminator in connector_edid_show()
  causes OOB read
- [Low] drm/vkms: commit message misnames edid_enabled and misstates
  EDID max size
- [Low] drm/vkms: unused linux/rcupdate.h include in vkms_configfs.c
--

commit c3778c622c2976262b9c6548b739bbce3a945bc4
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce configfs for connector EDID

This commit adds edid_enabled and edid configfs attributes to VKMS
connectors along with ABI and user documentation.

> - edid_enable - chose if the connector will have an EDID or not
> - edid - raw edid content
>
> Due to limitation of ConfigFS, the max len of EDID is PAGE_SIZE (4kB on
> x86), it should be sufficient for many tests.

[Severity: Low]
The attribute is named edid_enabled in vkms_configfs.c and the
documentation, not edid_enable.  Also, CONFIGFS_ATTR caps writes at
SIMPLE_ATTR_SIZE - 1 (4095 bytes) and reads at SIMPLE_ATTR_SIZE (4096
bytes) regardless of PAGE_SIZE.

> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/=
vkms_configfs.c
> index 5b14096656920..3fb3c9f350bb7 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -2,6 +2,7 @@
>  #include <linux/cleanup.h>
>  #include <linux/configfs.h>
>  #include <linux/mutex.h>
> +#include <linux/rcupdate.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>

[Severity: Low]
Is this linux/rcupdate.h include needed here?  vkms_configfs.c does not
use any RCU primitives directly, as the EDID RCU handling lives in
vkms_config.h and vkms_config.c.

[ ... ]

> +static ssize_t connector_edid_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_connector *connector;
> +	ssize_t ret =3D 0;
> +
> +	connector =3D connector_item_to_vkms_configfs_connector(item);
> +
> +	scoped_guard(mutex, &connector->dev->config->lock)
> +	{
> +		struct vkms_config_edid *edid;
> +		size_t copy_len;
> +
> +		/*
> +		 * Pin the EDID blob while copying it to the userspace page;
> +		 * the reference keeps the data alive even if it is replaced
> +		 * concurrently.
> +		 */
> +		edid =3D vkms_config_connector_get_edid(connector->config);
> +		if (edid && edid->edid_len > 0) {
> +			copy_len =3D min_t(size_t, edid->edid_len, PAGE_SIZE);
> +			memcpy(page, edid->edid, copy_len);
> +			ret =3D copy_len;
> +		}
> +		vkms_config_edid_put(edid);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can copying raw EDID bytes into page without a NUL terminator cause an
out-of-bounds read in configfs_read_iter()?

Because edid is registered with CONFIGFS_ATTR, configfs_read_iter() logs
buffer->page as a C string with pr_debug("%s", buffer->page).  If an
O_RDWR descriptor writes 1 byte first, fill_write_buffer() allocates
buffer->page with kmalloc(PAGE_SIZE, GFP_KERNEL) without zeroing it; a
subsequent read after another descriptor writes a longer non-NUL EDID
reuses that buffer, so pr_debug() reads uninitialized slab memory and can
run past the end of buffer->page.  Switching edid to CONFIGFS_BIN_ATTR
avoids this text-attribute path.

> +static ssize_t connector_edid_store(struct config_item *item,
> +				    const char *page, size_t count)
> +{
> +	struct vkms_configfs_connector *connector;
> +	struct vkms_device *vkmsdev;
> +	bool trigger_hotplug =3D false;
> +	int ret;
> +
> +	connector =3D connector_item_to_vkms_configfs_connector(item);
> +
> +	scoped_guard(mutex, &connector->dev->config->dev_lock)
> +	{
> +		scoped_guard(mutex, &connector->dev->config->lock) {
> +			ret =3D vkms_config_connector_set_edid(connector->config, page, count=
);

[Severity: High]
Can unloading vkms after writing to edid crash with a use-after-free when
create_default_dev=3D0?

vkms_config_connector_set_edid() queues vkms_config_edid_rcu_cb() via
call_rcu() whenever an EDID is replaced or cleared.  When the module is
loaded with create_default_dev=3D0, default_config is NULL, so vkms_exit()
returns before rcu_barrier():

drivers/gpu/drm/vkms/vkms_drv.c:vkms_exit() {
	vkms_configfs_unregister();

	if (!default_config)
		return;

	vkms_destroy(default_config);
	vkms_config_put(default_config);
	rcu_barrier();
}

If the grace period finishes after the module text is unmapped, RCU
invokes vkms_config_edid_rcu_cb() in freed memory.  Calling rcu_barrier()
unconditionally in vkms_exit() avoids this.

[ ... ]

> +CONFIGFS_ATTR(connector_, edid_enabled);
> +CONFIGFS_ATTR(connector_, edid);

[Severity: Medium]
Does registering edid with CONFIGFS_ATTR instead of CONFIGFS_BIN_ATTR
break zero-byte clearing, 4096-byte EDID writes, and future binary-blob
migration?

In fs/configfs/file.c, fill_write_buffer() caps writes at
SIMPLE_ATTR_SIZE - 1 (4095 bytes) and returns -EFAULT when 0 bytes are
copied, and flush_write_buffer() only calls .store() when len > 0.  As a
result, connector_edid_store() can never be invoked with count =3D=3D 0 to
clear the EDID as documented in Documentation/ABI/testing/configfs-vkms.

Writing a 32-block (4096-byte) EDID also produces a 4095-byte short
write; a standard write loop immediately writes the remaining 1 byte,
which invokes connector_edid_store() a second time and overwrites the
whole EDID with that single byte.  On architectures where PAGE_SIZE >
4096, connector_edid_show() clamping to PAGE_SIZE can exceed
SIMPLE_ATTR_SIZE (4096) and hit WARN_ON_ONCE() and -EIO in
fill_read_buffer().

Finally, exposing edid as CONFIGFS_ATTR locks in text-attribute semantics
(seekable, per-write commit, read/write switching on one fd) that are
incompatible with CONFIGFS_BIN_ATTR (non-seekable, commit on release,
-ETXTBSY on mode switch), so migrating later would break userspace ABI.

[Severity: High]
In earlier series commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector", does vkms_config_create_connector() leak a
reference on config?

vkms_config_create_connector() calls vkms_config_get(config), and
vkms_config_destroy_connector() calls vkms_config_get(connector_cfg->config)
a second time before unlinking, while vkms_config_connector_release()
only calls vkms_config_put() once.  This permanently leaks struct
vkms_config on configfs teardown and forms an uncollectible reference
cycle on default_config when connectors are not destroyed first.

Removing vkms_config_get(config) from vkms_config_create_connector() and
guarding vkms_config_put(connector_cfg->config) in
vkms_config_connector_release() with if (connector_cfg->unlinked) fixes
the imbalance without double-putting config during vkms_config_release().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D36
