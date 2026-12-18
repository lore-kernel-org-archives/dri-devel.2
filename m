Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7303B607E3E6
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWQ5DkJU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D182510E922;
	Fri, 18 Dec 2026 19:24:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD06F113945
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84ADA43601;
 Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D941F000DD;
 Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797621834;
 bh=KKpMwE439f4eZvnBiDBvk1VeVdM1/9P54egTyCEjZOQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cWQ5DkJUiXmLs7JcKmExe/owN04gbOtcWYEXBnEt8UICs52SmnSzXoLlxfpTQbrLu
 ly8SQZEzAGRuGtD5DNvh/EZH6mMIaEydLQcLbdl5NPQxFPljviDJcozb4U5I//8k9T
 HsF638W920Xl8Kqi8UNPbTnODXcEUGTg90pv02SC0Edi9/OsQwc6PbOzeTeLPvNtOE
 glvzgMHxjOdoi82d77Wn0nyNgnYApHl5k9SGmsoJNYeDr2goCXvDntf2wJhhZLfnDk
 l4t0EUywXOzzoHtcI1viPz6cqesb50C16vVuM0uGk56haVDxhi9+4GNh07Hxhz2Hjv
 ifcX9riSG/Rww==
Message-ID: <sashiko-outbox-278506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 35/42] drm/vkms: Introduce config for connector EDID
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:23:53 +0000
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
- [High] drm/vkms: unbalanced vkms_config_get() leaks config and
  connector EDID
- [Medium] drm/vkms: vkms_exit() skips rcu_barrier() when
  create_default_dev is false
- [Low] drm/vkms: commit message contradicts kref-pinned RCU EDID
  contract
- [Low] drm/vkms: missing lockdep check and doc in
  vkms_config_connector_set_edid()
- [Low] drm/vkms: TOCTOU and data race on edid_enabled and
  connector_cfg->edid
--

commit fdb05201b02b140aec9d3863faf22787559e0241
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Introduce config for connector EDID

This commit adds per-connector EDID configuration to vkms_config using an
RCU-protected, reference-counted vkms_config_edid blob, exposes it in
debugfs, and updates vkms_conn_get_modes() to parse and report modes from
the configured EDID when enabled.

> Store the EDID in a dedicated vkms_config_edid structure holding the
> data, its length and an rcu_head, so that the data and its length are
> always read coherently. Writers publish the new structure with
> rcu_assign_pointer() and free the previous one after a grace period
> with call_rcu(); vkms_config_connector_get_edid() returns the data with
> rcu_dereference(), so readers must hold rcu_read_lock() while using the
> returned pointer. Take it around the mode probe in vkms_conn_get_modes()
> and around the debugfs configuration output.

[Severity: Low]
Does this commit message match the kref-pinned implementation in the patch?

vkms_config_connector_get_edid() takes and drops rcu_read_lock() internally
while pinning the blob with kref_get(), so callers drop the reference with
vkms_config_edid_put() instead of holding rcu_read_lock() across the
sleepable mode probe in vkms_conn_get_modes().  vkms_config_edid_rcu_cb()
also drops the slot reference via vkms_config_edid_put() rather than
freeing the blob directly.

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index 67e0792c21784..753c7179a1a5a 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -1060,6 +1067,24 @@ struct vkms_config_connector *vkms_config_create_c=
onnector(struct vkms_config *c
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_create_connector);
> =20
> +void vkms_config_edid_release(struct kref *refcount)
> +{
> +	struct vkms_config_edid *edid =3D
> +		container_of(refcount, struct vkms_config_edid, refcount);
> +
> +	kfree(edid->edid);
> +	kfree(edid);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_edid_release);
> +
> +/* Drop the pointer-slot reference once all RCU readers are done */
> +static void vkms_config_edid_rcu_cb(struct rcu_head *head)
> +{
> +	struct vkms_config_edid *edid =3D container_of(head, struct vkms_config=
_edid, rcu);
> +
> +	vkms_config_edid_put(edid);
> +}

[Severity: Medium]
Can vkms_config_edid_rcu_cb() run after vkms.ko is unloaded when the module
is loaded with create_default_dev=3D0?

When create_default_dev=3D0, default_config is NULL, but userspace can still
create configfs connectors and queue vkms_config_edid_rcu_cb() via
call_rcu() when replacing or clearing an EDID or releasing a connector.
On module unload, vkms_exit() returns early before rcu_barrier():

drivers/gpu/drm/vkms/vkms_drv.c:vkms_exit() {
	vkms_configfs_unregister();

	if (!default_config)
		return;

	vkms_destroy(default_config);
	vkms_config_put(default_config);
	rcu_barrier();
}

If rmmod completes before the RCU grace period finishes, the callback will
execute unmapped module text and oops.  Calling rcu_barrier()
unconditionally before returning from vkms_exit() avoids this.

> @@ -1068,6 +1093,8 @@ static void vkms_config_connector_release(struct kr=
ef *ref)
>  	if (!connector_cfg->unlinked)
>  		list_del_init(&connector_cfg->link);
>  	vkms_config_put(connector_cfg->config);
> +	if (connector_cfg->edid)
> +		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, v=
kms_config_edid_rcu_cb);
>  	kfree_rcu(connector_cfg, rcu);
>  }

[Severity: High]
Can connector_cfg->edid ever be freed when tearing down a configuration?

vkms_config_create_connector() calls vkms_config_get(config), forming a
reference cycle with config->connectors so that vkms_config_destroy()
leaves config->refcnt above zero and never invokes
vkms_config_connector_release().  Even when connectors are explicitly
destroyed, vkms_config_destroy_connector() calls vkms_config_get() a second
time while vkms_config_connector_release() only calls vkms_config_put()
once, leaking struct vkms_config, its connectors, and the newly added
connector_cfg->edid blobs on every configuration lifecycle.

[ ... ]

> @@ -1105,6 +1132,53 @@ void vkms_config_connector_set_type(struct vkms_co=
nfig_connector *connector_cfg,
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_set_type);
> =20
> +/**
> + * vkms_config_connector_set_edid() - Set the EDID data for a connector
> + * @connector_cfg: Connector configuration to modify
> + * @edid: Pointer to the EDID data buffer
> + * @len: Length of the EDID data
> + *
> + * If @len is 0, the EDID data will be cleared and @edid ignored.
> + *
> + * The old EDID reference is dropped after an RCU grace period and the
> + * blob is freed once its last reader is done.
> + *
> + * Returns: 0 in case of success, -ENOMEM if the memory allocation
> + * failed. On failure the existing EDID data is preserved.
> + */
> +int vkms_config_connector_set_edid(struct vkms_config_connector *connect=
or_cfg,
> +				   const u8 *edid, unsigned int len)
> +{
> +	struct vkms_config_edid *old, *new;
> +
> +	if (!len) {
> +		old =3D rcu_dereference_protected(connector_cfg->edid, true);
> +		rcu_assign_pointer(connector_cfg->edid, NULL);
> +		if (old)
> +			call_rcu(&old->rcu, vkms_config_edid_rcu_cb);
> +		return 0;
> +	}
> +
> +	new =3D kmalloc(sizeof(*new), GFP_KERNEL);
> +	if (!new)
> +		return -ENOMEM;
> +
> +	new->edid =3D kmemdup(edid, len, GFP_KERNEL);
> +	if (!new->edid) {
> +		kfree(new);
> +		return -ENOMEM;
> +	}
> +	new->edid_len =3D len;
> +	kref_init(&new->refcount);
> +
> +	old =3D rcu_dereference_protected(connector_cfg->edid, true);
> +	rcu_assign_pointer(connector_cfg->edid, new);
> +	if (old)
> +		call_rcu(&old->rcu, vkms_config_edid_rcu_cb);
> +	return 0;
> +}

[Severity: Low]
Should rcu_dereference_protected() check
lockdep_is_held(&connector_cfg->config->lock) instead of passing literal
true?

Passing true disables RCU lockdep checking for callers of
vkms_config_connector_set_edid(), and the kernel-doc does not state that
callers must hold connector_cfg->config->lock to prevent concurrent updates
from queuing the same old->rcu twice.  Also, vkms_config_connector_release()
tests the __rcu-annotated connector_cfg->edid directly before dereferencing
it again with rcu_dereference_protected(), rather than loading it once into
a local pointer.

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index 4ee982f62471b..1b006dae87f2e 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c

[ ... ]

> +	if (cfg) {
> +		cfg =3D vkms_config_connector_get(cfg);
> +		scoped_guard(mutex, &cfg->config->lock)
> +			edid_enabled =3D vkms_config_connector_get_edid_enabled(cfg);
> +	}
> +
> +	if (edid_enabled) {
> +		/*
> +		 * Pin the EDID blob: kref_get() is atomic and safe under
> +		 * rcu_read_lock(), and the blob then stays valid for the whole
> +		 * (sleepable) EDID parsing, without holding the RCU read-side
> +		 * critical section.
> +		 */
> +		edid_cfg =3D vkms_config_connector_get_edid(cfg);

[Severity: Low]
Can dropping cfg->config->lock between reading edid_enabled and pinning
connector_cfg->edid expose a torn EDID state during mode probing?

CPU0                                CPU1
vkms_conn_get_modes()
  lock(&cfg->config->lock)
  edid_enabled =3D true
  unlock(&cfg->config->lock)
                                    lock(&cfg->config->lock)
                                    vkms_config_connector_set_edid_enabled(=
false)
                                    vkms_config_connector_set_edid(cfg, NUL=
L, 0)
                                    unlock(&cfg->config->lock)
  edid_cfg =3D vkms_config_connector_get_edid(cfg)  <-- NULL while edid_ena=
bled
                                                      was observed true

Because vkms_config_connector_get_edid() does not sleep, it can be called
under the same cfg->config->lock guard as
vkms_config_connector_get_edid_enabled() so both are sampled consistently,
avoiding transiently returning 0 modes instead of the no-EDID fallback list.
Separately, vkms_config_show() reads connector_cfg->edid_enabled without
holding config->lock or using READ_ONCE(), which is a data race with the
plain write in vkms_config_connector_set_edid_enabled().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D35
