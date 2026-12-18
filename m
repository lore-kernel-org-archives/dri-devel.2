Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989F6606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AymNjpQ0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 097C410E77F;
	Fri, 18 Dec 2026 18:55:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75A7610E77F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:55:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EF24662420;
 Fri, 18 Dec 2026 18:55:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942A51F000D9;
 Fri, 18 Dec 2026 18:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620131;
 bh=UpjugVe+Tco6QaFfBwMI0CgvhJweirhm1BjplC2XjrY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AymNjpQ0HkgdfB5Mosa4Pgk6KnZ3VfKy2DtsWcRb3PMRGP89+qLfrDIwhUtCPyt3Q
 ElyeQ1M8oS9+MRmDutelzI9xiGH4UNpDRqSZkLfekZmVHKRfIYpg7YHNgfMzKmGKvA
 nGkdpJ8VmTlNXT/d7WBl/dA4zaIQaAs7ritmVYXnnSx9KuhvivyxfO1Q7nXZTc8uYW
 l/WCkduq+xin8cXrQMrFlqjcGGavAy2MJNYPR6EGBOZVoQpiHIcObw6/cb7nZTcU1Q
 APYC2rI9Np+xuwDxfzU3gqthxpG/AGHBIeL8YZ8WB4Rvxt3ob18kwRJROAhmdt1GSm
 /XFZOUrFxeXpQ==
Message-ID: <sashiko-outbox-278459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/42] drm/vkms: Introduce config for plane rotation
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:55:31 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vkms: unsynchronized repeated rotation reads in
  vkms_config_show()
--

commit 12928c6eee6a0e52a8abca830c4fcdfcd8ef8840
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for plane rotation

This commit adds supported and default rotation fields to struct
vkms_config_plane along with getters, setters, validation, and debugfs
output, and passes the configured values to
drm_plane_create_rotation_property().

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index f7ef79368f771..c3428d9be7bba 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -389,6 +427,10 @@ static int vkms_config_show(struct seq_file *m, void=
 *data)
>  			seq_printf(m, "\tname=3D%s\n",
>  				   vkms_config_plane_get_name(plane_cfg) ?
>  				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> +			seq_printf(m, "\tsupported rotations=3D" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(p=
lane_cfg)));
> +			seq_printf(m, "\tdefault rotation=3D" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plan=
e_cfg)));
>  		}

[Severity: Low]
Can passing vkms_config_plane_get_supported_rotations() and
vkms_config_plane_get_default_rotation() directly to DRM_ROTATION_FMT_ARGS()
cause a data race and inconsistent debugfs output?

DRM_ROTATION_FMT_ARGS() evaluates its argument seven times, so
vkms_config_show() performs seven unsynchronized loads per field while
holding only an RCU read lock and not config->lock.

During teardown, device_enabled_store() clears dev->enabled and drops
config->lock before vkms_destroy_locked() unregisters debugfs, leaving a
window where a concurrent configfs setter can update a rotation field under
config->lock while vkms_config_show() is formatting it:

CPU0                              CPU1
vkms_config_show()                device_enabled_store()
  rcu_read_lock()                   lock(&config->lock)
                                    dev->enabled =3D false
                                    unlock(&config->lock)
  DRM_ROTATION_FMT_ARGS(...)        /* configfs rotation write */
    load field (1..6)               lock(&config->lock)
                                    plane_cfg->default_rotation =3D ...
    load field (7)  <-- data race   unlock(&config->lock)
  rcu_read_unlock()               vkms_destroy_locked()
                                    drm_dev_unregister()

Besides triggering KCSAN, the symbolic rotation names from the first six
loads can disagree with each other and with the hex mask from the seventh.
Snapshotting each field into a local variable with READ_ONCE() (paired with
WRITE_ONCE() on writers), or taking config->lock in vkms_config_show(),
would avoid both the data race and torn output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D17
