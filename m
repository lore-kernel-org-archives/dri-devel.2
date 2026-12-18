Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78407606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni/agoh2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5A701139FF;
	Fri, 18 Dec 2026 18:47:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C3BC113825
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:47:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F3A6443996;
 Fri, 18 Dec 2026 18:47:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0E01F000D9;
 Fri, 18 Dec 2026 18:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619659;
 bh=+hwzPwVLZSg97Zm6Pyl9f3fWwR1DpArlYvTNKi1msM0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ni/agoh2RxWtNn9gqc4lGZaN1EPRVEkdEypREMwmqiDin8cLEQsf4D8EVj2lKnaF8
 X6YPl6iA5Ik/vo9+JnhA3j+Uku+43in3IR2r+m7tc9P6a+9kpPpYOVNZPTFG6wirPm
 z8hmJKrXSbeBLuhhp2Nh97meJQSbKMaepVvKZ5NDp8wSWV32z0Kfvl61VoSOTXzDmM
 vQcxW/0Dr1+abZY8L8AYeJET6bGsDPvNpqM7j+3JtYtp+ie5YzFluBaQErabXusq8v
 H77ivqF2WhkiLfmGb7mWBXJMvsNkrzmWoLuZEk2YBNbrBwuxUR0j8F8vxi6eKXFBCH
 Ty2ZMECjpmp8Q==
Message-ID: <sashiko-outbox-278446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/42] drm/vkms: Protect configurations lists under RCU
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:47:39 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/vkms: const discarded locking config->lock in
  vkms_connector_detect()
- [High] drm/vkms: self-deadlock and lock inversion in
  vkms_connector_detect()
- [High] drm/vkms: const discarded in vkms_config_get_num_crtcs() in
  __vkms_create()
- [Medium] drm/vkms: KUnit assertions inside scoped_guard(rcu) sleep and
  leak RCU lock
- [Medium] drm/vkms: unlocked RCU list walk and UAF in
  vkms_connector_detect()
- [Medium] drm/vkms: missing dev_lock reading config->dev in
  connector_status_store()
- [Medium] drm/vkms: vkms_exit() bypasses rcu_barrier() when
  default_config is NULL
- [Low] drm/vkms: unmarked data race on config fields in
  vkms_config_show()
- [Low] drm/vkms: unnecessary RCU list conversion instead of using
  config->lock
- [Low] drm/vkms: undocumented and inconsistent locking rules for
  vkms_config APIs
--

commit 1fed4120f1bbb24a50787830dd1f6c6398fb3f0d
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Protect configurations lists under RCU

This commit converts the plane, CRTC, encoder, and connector lists in
struct vkms_config to RCU-protected lists with kfree_rcu() teardown, wraps
debugfs and KUnit list readers in scoped_guard(rcu), adds config->lock
around the status read in vkms_connector_detect(), and calls rcu_barrier()
in vkms_exit().

> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/=
drm/vkms/tests/vkms_config_test.c
> index 1e4ea1863420f..5229d653f5fab 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c

[ ... ]

> @@ -146,22 +164,24 @@ static void vkms_config_test_default_config(struct =
kunit *test)
>  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> =20
>  	/* Planes */
> -	vkms_config_for_each_plane(config, plane_cfg) {
> -		KUNIT_EXPECT_EQ(test,
> -				vkms_config_plane_get_default_pipeline(plane_cfg),
> -				params->enable_plane_pipeline);
> -		switch (vkms_config_plane_get_type(plane_cfg)) {
> -		case DRM_PLANE_TYPE_PRIMARY:
> -			n_primaries++;
> -			break;
> -		case DRM_PLANE_TYPE_CURSOR:
> -			n_cursors++;
> -			break;
> -		case DRM_PLANE_TYPE_OVERLAY:
> -			n_overlays++;
> -			break;
> -		default:
> -			KUNIT_FAIL_AND_ABORT(test, "Unknown plane type");
> +	scoped_guard(rcu) {
> +		vkms_config_for_each_plane(config, plane_cfg) {
> +			KUNIT_EXPECT_EQ(test,
> +					vkms_config_plane_get_default_pipeline(plane_cfg),
> +					params->enable_plane_pipeline);
> +			switch (vkms_config_plane_get_type(plane_cfg)) {
> +			case DRM_PLANE_TYPE_PRIMARY:
> +				n_primaries++;
> +				break;
> +			case DRM_PLANE_TYPE_CURSOR:
> +				n_cursors++;
> +				break;
> +			case DRM_PLANE_TYPE_OVERLAY:
> +				n_overlays++;
> +				break;
> +			default:
> +				KUNIT_FAIL_AND_ABORT(test, "Unknown plane type");
> +			}
>  		}
>  	}

[Severity: Medium]
Can calling KUnit assertions inside scoped_guard(rcu) sleep in atomic
context and leak the RCU read lock?

When any KUNIT_EXPECT_*(), KUNIT_FAIL(), or KUNIT_FAIL_AND_ABORT() fails,
kunit_fail() calls kunit_alloc_string_stream(test, GFP_KERNEL) while
rcu_read_lock() is held, triggering a sleeping-in-atomic bug.  This
pattern is repeated across vkms_config_test.c.

In addition, KUNIT_FAIL_AND_ABORT() calls __kunit_abort() ->
kunit_try_catch_throw() -> kthread_exit(0), terminating the test kthread
without unwinding the scoped_guard(rcu) cleanup destructor and leaving
the RCU read lock unbalanced.  Evaluate the condition or collect values
under the guard and run the KUnit assertions outside the RCU read-side
critical section.

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vk=
ms_config.c
> index cf24a76e3e11f..31671dc092233 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c

[ ... ]

> @@ -352,28 +354,30 @@ static int vkms_config_show(struct seq_file *m, voi=
d *data)
>  	struct vkms_config_encoder *encoder_cfg;
>  	struct vkms_config_connector *connector_cfg;
> =20
> -	dev_name =3D vkms_config_get_device_name((struct vkms_config *)vkmsdev-=
>config);
> -	seq_printf(m, "dev_name=3D%s\n", dev_name);
> +	scoped_guard(rcu) {
> +		dev_name =3D vkms_config_get_device_name((struct vkms_config *)vkmsdev=
->config);
> +		seq_printf(m, "dev_name=3D%s\n", dev_name);
> =20
> -	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
> -		seq_puts(m, "plane:\n");
> -		seq_printf(m, "\ttype=3D%s\n",
> -			   drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
> -	}
> +		vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
> +			seq_puts(m, "plane:\n");
> +			seq_printf(m, "\ttype=3D%s\n",
> +				   drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
> +		}
> =20
> -	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> -		seq_puts(m, "crtc:\n");
> -		seq_printf(m, "\twriteback=3D%s\n",
> -			   str_enabled_disabled(vkms_config_crtc_get_writeback(crtc_cfg)));
> -	}
> +		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> +			seq_puts(m, "crtc:\n");
> +			seq_printf(m, "\twriteback=3D%s\n",
> +				   str_enabled_disabled(vkms_config_crtc_get_writeback(crtc_cfg)));
> +		}
> =20
> -	vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg)
> -		seq_puts(m, "encoder\n");
> +		vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg)
> +			seq_puts(m, "encoder\n");
> =20
> -	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		seq_puts(m, "connector:\n");
> -		seq_printf(m, "\tstatus=3D%s\n",
> -			   drm_get_connector_status_name(vkms_config_connector_get_status(con=
nector_cfg)));
> +		vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> +			seq_puts(m, "connector:\n");
> +			seq_printf(m, "\tstatus=3D%s\n",
> +				   drm_get_connector_status_name(vkms_config_connector_get_status(co=
nnector_cfg)));
> +		}
>  	}

[Severity: Low]
Can vkms_config_show() race with configfs writers on connector_cfg->status,
plane_cfg->type, and crtc_cfg->writeback?

vkms_config_show() reads these fields via plain loads while holding only
the RCU read lock, whereas connector_status_store() mutates
connector_cfg->status under config->lock while the device is enabled (and
plane_type_store() and crtc_writeback_store() can write their fields after
device_enabled_store() clears dev->enabled and drops config->lock, before
vkms_destroy_locked() removes debugfs).  This causes unmarked data races
under KCSAN and inconsistent debugfs output.

Hold config->lock in vkms_config_show(), or annotate the field accesses
with READ_ONCE()/WRITE_ONCE().

[ ... ]

> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vk=
ms_config.h
> index 170a6c22a255e..bd74a8e27917d 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h

[ ... ]

> @@ -133,7 +142,8 @@ struct vkms_config_connector {
>   * @plane_cfg: &struct vkms_config_plane pointer used as cursor
>   */
>  #define vkms_config_for_each_plane(config, plane_cfg) \
> -	list_for_each_entry((plane_cfg), &(config)->planes, link)
> +	list_for_each_entry_rcu((plane_cfg), &(config)->planes, link, \
> +				      lockdep_is_held(&(config)->lock))

[Severity: Low]
Is converting the four configuration lists to RCU necessary when every
non-test reader runs in sleepable process context?

Earlier commits "drm/vkms: Move lock to vkms_config" and "drm/vkms: Add
dev_lock to protect creation/deletion of vkms devices" introduced
config->lock specifically to protect the configuration lists and fields
across configfs, debugfs, and DRM paths.  Across this series,
vkms_config_show() is the sole non-test RCU reader, and taking
config->lock there would avoid the rcu_head fields, RCU list mutations,
rcu_barrier() in vkms_exit(), and scoped_guard(rcu) blocks in the tests.

[ ... ]

> @@ -157,7 +169,8 @@ struct vkms_config_connector {
>   * @connector_cfg: &struct vkms_config_connector pointer used as cursor
>   */
>  #define vkms_config_for_each_connector(config, connector_cfg) \
> -	list_for_each_entry((connector_cfg), &(config)->connectors, link)
> +	list_for_each_entry_rcu((connector_cfg), &(config)->connectors, link, \
> +				      lockdep_is_held(&(config)->lock))

[Severity: Low]
Should the kernel-doc and lockdep assertions in vkms_config.h and
vkms_config.c document and enforce the new locking rules consistently?

struct vkms_config.lock still states that config->lock alone protects the
lists and fields, and the kernel-doc comments for vkms_config_for_each_*(),
vkms_config_is_valid(), vkms_config_create_*(), and vkms_config_destroy_*()
do not state whether callers must hold config->lock or rcu_read_lock().
Meanwhile, vkms_config_destroy_crtc() and vkms_config_destroy_encoder()
enforce config->lock via internal list walks, while vkms_config_create_*(),
vkms_config_destroy_plane(), and vkms_config_destroy_connector() have no
lockdep_assert_held(&config->lock), leading to asymmetric locking in
vkms_config_test.c.

> diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms=
/vkms_connector.c
> index 57138027966f5..080a0240d5e92 100644
> --- a/drivers/gpu/drm/vkms/vkms_connector.c
> +++ b/drivers/gpu/drm/vkms/vkms_connector.c
> @@ -27,8 +27,10 @@ static enum drm_connector_status vkms_connector_detect=
(struct drm_connector *con
>  	status =3D connector->status;
> =20
>  	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		if (connector_cfg->connector =3D=3D vkms_connector)
> -			status =3D vkms_config_connector_get_status(connector_cfg);
> +		if (connector_cfg->connector =3D=3D vkms_connector) {
> +			scoped_guard(mutex, &vkmsdev->config->lock)
> +				status =3D vkms_config_connector_get_status(connector_cfg);
> +		}
>  	}
> =20
>  	return status;

[Severity: High]
Does passing &vkmsdev->config->lock to scoped_guard(mutex, ...) fail to
compile under CONFIG_WERROR=3Dy?

struct vkms_device declares const struct vkms_config *config, so
&vkmsdev->config->lock is a const struct mutex *, while the mutex guard
constructor expects a non-const struct mutex *, triggering
-Wdiscarded-qualifiers.  This is later rewritten in commit "drm/vkms:
Introduce back pointer to connector", but breaks builds and git bisect
until then.

[Severity: Medium]
Can vkms_connector_detect() trigger an RCU lockdep splat and a
use-after-free on connector_cfg?

vkms_connector_detect() walks vkmsdev->config->connectors with
vkms_config_for_each_connector() without holding rcu_read_lock() or
config->lock, which triggers RCU_LOCKDEP_WARN under CONFIG_PROVE_RCU_LIST=
=3Dy
on every probe.  It also sleeps on config->lock while holding an unpinned
connector_cfg pointer, allowing concurrent configfs removal to free it:

CPU0                                CPU1
vkms_connector_detect()
  vkms_config_for_each_connector()
  if (connector_cfg->connector =3D=3D ...)
                                    connector_release()
                                      lock(&config->lock)
                                      vkms_config_destroy_connector()
                                        list_del_rcu(...)
                                        kfree_rcu(connector_cfg, rcu)
                                      unlock(&config->lock)
                                      <RCU grace period elapses>
                                      kfree(connector_cfg)
  scoped_guard(mutex, &config->lock)
    vkms_config_connector_get_status(connector_cfg)
                                    <-- use-after-free

Later commits "drm/vkms: Reference-count vkms_config and
vkms_config_connector" and "drm/vkms: Introduce back pointer to connector"
replace this list traversal with a reference-counted back-pointer, leaving
earlier commits in the series and any standalone backport vulnerable.

[Severity: High]
Does locking config->lock in vkms_connector_detect() cause a recursive
self-deadlock and an ABBA lock inversion with DRM modeset locks?

connector_status_store() holds config->lock across
vkms_trigger_connector_hotplug(), which synchronously probes connectors
through fbdev and re-enters vkms_connector_detect() on the same thread:

connector_status_store()
  lock(&config->lock)
  vkms_trigger_connector_hotplug()
    drm_kms_helper_hotplug_event()
      drm_client_dev_hotplug()
        ...
          drm_client_modeset_probe()
            lock(&dev->mode_config.mutex)
            drm_helper_probe_single_connector_modes()
              lock(&dev->mode_config.connection_mutex)
              vkms_connector_detect()
                lock(&config->lock)  <-- self-deadlock

Independently, this introduces an ABBA lock inversion between config->lock
and dev->mode_config.mutex / connection_mutex against
DRM_IOCTL_MODE_GETCONNECTOR (drm_mode_getconnector()), which acquires
mode_config.mutex and connection_mutex before calling
vkms_connector_detect().  This change to vkms_connector_detect() is also
undisclosed in the commit message, and while commit "drm/vkms: Introduce
configfs for dynamic connector creation" later moves
vkms_trigger_connector_hotplug() outside config->lock, commits before that
deadlock whenever status is updated on an enabled connector.

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index e73f390d9c2ed..d25fb0d63bbfb 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -298,6 +298,7 @@ static void __exit vkms_exit(void)
> =20
>  	vkms_destroy(default_config);
>  	vkms_config_destroy(default_config);
> +	rcu_barrier();
>  }
> =20
>  module_init(vkms_init);

[Severity: Medium]
Does the early return when default_config is NULL bypass rcu_barrier() on
module unload?

When vkms is loaded with create_default_dev=3D0, default_config is NULL, yet
configfs devices can still be created and destroyed.  Skipping
rcu_barrier() on module exit leaves call_rcu() callbacks (such as those
added later in this series) undrained while module text is unloaded.  Note
also that for this patch's own kfree_rcu() calls, rcu_barrier() does not
drain batched kfree_rcu() reclamations under CONFIG_KVFREE_RCU_BATCHED.

Wrap the default_config teardown in an if (default_config) block so
rcu_barrier() runs unconditionally in vkms_exit().

[Severity: High]
Does __vkms_create() in drivers/gpu/drm/vkms/vkms_drv.c still fail to
compile under CONFIG_WERROR=3Dy at this commit?

Earlier commit "drm/vkms: Add dev_lock to protect creation/deletion of
vkms devices" changed __vkms_create() to call
vkms_config_get_num_crtcs(vkms_device->config), passing a const
struct vkms_config * to a helper that takes a non-const
struct vkms_config *, triggering -Wdiscarded-qualifiers even though the
non-const config parameter is in scope.  Commit "drm/vkms: Use const
pointer in vkms_config_get_num_crtcs" later fixes the parameter type,
leaving intermediate commits uncompilable under CONFIG_WERROR=3Dy.

[Severity: Medium]
Can connector_status_store() in drivers/gpu/drm/vkms/vkms_configfs.c
dereference a NULL or freed config->dev because it does not hold
config->dev_lock?

Earlier commit "drm/vkms: Add dev_lock to protect creation/deletion of
vkms devices" changed device_enabled_store() to set dev->enabled =3D true
under config->lock and drop config->lock before calling
vkms_create_locked(), relying on configfs stores that read config->dev to
hold config->dev_lock.  connector_status_store() only locks config->lock:

CPU0                                CPU1
device_enabled_store()
  lock(&config->dev_lock)
  lock(&config->lock)
  dev->enabled =3D true
  unlock(&config->lock)
                                    connector_status_store()
                                      lock(&config->lock)
                                      if (connector->dev->enabled)
                                        vkms_trigger_connector_hotplug(
                                            config->dev)  <-- NULL deref
  vkms_create_locked(config)

On failure in __vkms_create() at out_devres:, devres_release_group() also
frees vkms_device before config->dev is cleared and dev->enabled is reset,
allowing a use-after-free.  Commit "drm/vkms: Introduce configfs for
dynamic connector creation" later adds config->dev_lock and a NULL check
in connector_status_store(), leaving earlier commits in the series
vulnerable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D3
