Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29277606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxK+bghl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A92810E7D3;
	Fri, 18 Dec 2026 19:03:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 061FA1139EF
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:03:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CB2C042E16;
 Fri, 18 Dec 2026 19:03:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933821F000D9;
 Fri, 18 Dec 2026 19:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620626;
 bh=kWP4G/gF6RK0J687Q3Kl9PruOin4prAQiiiohEt20FY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BxK+bghlBLa8SBYdoPQe8PEip9nQTrm06MTXjGQuyYp3NC21deYW+k7RLJG6+H43E
 cPCNx/QhftdSMtrVCGBP0wCuMReHorAhUPeR1Nqyd+ETLQmko3Kv0i6naiZVGoyd82
 +5jPewagYQqaN8SxzDZq6oqod3zgwMiVIoa3R7XlTgNdVs9zPa7MINnju08qf4YacB
 edAMh+9Y/VPMfEn8+Ynu/4N9XxjR8AfjgxoWMYl1cIK/3WekMz9lEw6XayiA1r3+3Y
 44inBSmL2ccAwowIS3I0GaI8xx2C5uSRjt1cXDjytltfi/gab31LhapEgpP0LqCp0K
 +kV7UQFFEUYkg==
Message-ID: <sashiko-outbox-278471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 19/42] drm/vkms: Introduce config for plane color
 encoding
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:03:45 +0000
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
- [Medium] drm/vkms: incompatible callback and __nocfi call in
  show_bitfield()
- [Medium] drm/vkms: race between debugfs vkms_config_show() and
  configfs teardown
--

commit 97cca220139da9f1b42547c6217a3f8b48da4efa
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for plane color encoding

This commit adds per-plane default and supported color encoding settings to
vkms_config, validates them in vkms_config_is_valid(), exposes them in the
vkms_config debugfs file, and wires them into vkms_plane_init() with KUnit
tests.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index c3428d9be7bba..931ddf5009078 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -405,6 +427,22 @@ bool vkms_config_is_valid(const struct vkms_config *=
config)
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_is_valid);
> =20
> +static __nocfi void show_bitfield(struct seq_file *m, uint32_t value, co=
nst char *callback(unsigned int))
> +{
> +	u32 offset =3D 0;
> +	bool first =3D true;
> +
> +	while (offset < 32 && value >=3D BIT(offset)) {
> +		if (value & BIT(offset)) {
> +			if (!first)
> +				seq_puts(m, ",");
> +			seq_printf(m, "%s", callback(offset));
> +			first =3D false;
> +		}
> +		offset +=3D 1;
> +	}
> +}
> +
>  static int vkms_config_show(struct seq_file *m, void *data)
>  {
>  	struct drm_debugfs_entry *entry =3D m->private;

[Severity: Medium]
Can the __nocfi indirect call and callback signature mismatch in
show_bitfield() fault under FineIBT or fail to build?

vkms_config_show() passes drm_get_color_encoding_name(), which takes enum
drm_color_encoding, as a const char *(*)(unsigned int) callback.  Because an
enum's underlying integer type is implementation-defined, this risks
-Werror=3Dincompatible-pointer-types build failures.

Annotating show_bitfield() with __nocfi makes Clang emit an uninstrumented
indirect call to a CFI-compiled function, which triggers objtool's no-cfi
indirect call warning under CONFIG_CFI_CLANG.  On x86_64 with CONFIG_FINEIB=
T,
cfi_rewrite_endbr() poisons endbr64 at drm_get_color_encoding_name+0 while
cfi_rewrite_callers() skips __nocfi call sites, so reading debugfs
vkms_config jumps to the poisoned entry and causes a #CP kernel fault.

Using __nocfi to work around the signature mismatch also weakens kCFI
hardening.  Using a small wrapper with a matching signature avoids both the
pointer type mismatch and __nocfi.

> @@ -431,6 +469,12 @@ static int vkms_config_show(struct seq_file *m, void=
 *data)
>  				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(p=
lane_cfg)));
>  			seq_printf(m, "\tdefault rotation=3D" DRM_ROTATION_FMT "\n",
>  				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plan=
e_cfg)));
> +			seq_puts(m, "\tsupported color encoding=3D");
> +			show_bitfield(m, vkms_config_plane_get_supported_color_encodings(plan=
e_cfg),
> +				      drm_get_color_encoding_name);
> +			seq_puts(m, "\n");
> +			seq_printf(m, "\tdefault color encoding=3D%s\n",
> +				   drm_get_color_encoding_name(vkms_config_plane_get_default_color_e=
ncoding(plane_cfg)));
>  		}
> =20
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {

[Severity: Medium]
Can vkms_config_show() race with configfs mutations while a device is being
disabled?

In device_enabled_store(), dev->enabled is cleared and config->lock is
released before vkms_destroy_locked() calls drm_dev_unregister().  Until
debugfs is removed, vkms_config_show() runs under RCU without config->lock =
or
config->dev_lock, while configfs writers only check dev->enabled under
config->lock:

CPU0 (configfs)                     CPU1 (debugfs)
make_plane_group()                  vkms_config_show()
  lock(&config->lock)                 rcu_read_lock()
  vkms_config_create_plane()
    list_add_tail_rcu(...)
  vkms_config_plane_set_name()
    new_name =3D kmemdup_nul(...)
    plane_cfg->name =3D new_name
  unlock(&config->lock)               name =3D plane_cfg->name
                                      seq_printf(..., name) <-- out-of-boun=
ds
                                      rcu_read_unlock()

vkms_config_plane_set_name() publishes plane_cfg->name with a plain store
instead of rcu_assign_pointer() after list_add_tail_rcu() has exposed
plane_cfg, and frees any previous name immediately with kfree().
vkms_config_show() reads plane_cfg->name twice with plain loads, so on
weakly-ordered architectures it can see a non-NULL pointer before the bytes
from kmemdup_nul() are visible, causing an out-of-bounds read or oops.

Other plane attributes, including the color encoding fields read here, also
have plain-read/plain-write data races in the same window.  Keeping
dev->enabled set until vkms_destroy_locked() unregisters debugfs would close
this teardown race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D19
