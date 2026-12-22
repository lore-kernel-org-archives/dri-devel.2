Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E390E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJwCx7wI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F26D10EA6D;
	Tue, 22 Dec 2026 08:38:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0708810F810
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:36:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B151340998;
 Tue, 22 Dec 2026 08:36:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B3B1F000D9;
 Tue, 22 Dec 2026 08:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797928566;
 bh=Q1IpuyDfdq2mKwlPwFvg1+4+PnJeQR0nBPC7fkQN+5U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OJwCx7wIJJ5SQ/8dF2e+wlkSaPvd9ioQia9EamcXkkyxtq78rr+14yNYVJJvyfN7d
 YXnGSty55nVIR/JufAvACMIaTo2987YRyQjS8sBD/4eNJgtumcocFuFsatV3Bw9jb6
 G6cRBW8q3IqfXKR+ME3BIgi6qyqne3u0hqzco/H2YSTvhuLmmeKRdV+y8CEqyrGS0+
 lULFIUweIDtmYpdLRB5bE3UC+zDpJWu2dBdww7L1F+O7sLp0LBd3fBUNfZvgZSGq7R
 3EHDRL6JnEP2CIwZhtsOa7lAOpdiV7LrgcEcH7pYh7p9SveqmfntBbABdTxnPWFswL
 R2rszMmhiascQ==
Message-ID: <sashiko-outbox-284004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/11] drm/tidss: oldi: Add power domain support
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-beagley-ai-display-v8-7-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
 <20261222-beagley-ai-display-v8-7-fabb678aefee@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:36:06 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/tidss: tidss_oldi_create_pd_dev() turns probe deferral
  into -ENODEV
- [Medium] drm/tidss: tidss_oldi_create_pd_devs() adds PD devs for
  unconnected OLDI
- [Medium] drm/tidss: tidss_oldi_pd_dev_release() can run after module
  unload
- [Medium] drm/tidss: fclk leak on tidss_probe() error after OLDI PD
  child probe
- [Low] drm/tidss: tidss_oldi_create_pd_dev() leaks auxdev on duplicate
  reg
--

commit 0b7fdd3e55df0536a93c8fe48c91f3a3a169119a
Author: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

drm/tidss: oldi: Add power domain support

This commit creates auxiliary devices for OLDI TX DT child nodes that
have power domains and uses runtime PM on them when enabling and
disabling OLDI bridges.

> diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/ti=
dss_drv.c
> index 60592efe5407c..a16101fb9ad99 100644
> --- a/drivers/gpu/drm/tidss/tidss_drv.c
> +++ b/drivers/gpu/drm/tidss/tidss_drv.c

[ ... ]

> @@ -164,18 +173,28 @@ static int tidss_probe(struct platform_device *pdev)
>  		goto err_runtime_suspend;
>  	}
> =20
> +	/*
> +	 * The probe must not defer after this point, as deferring after
> +	 * creating child devices could create probe loops.
> +	 */
> +	ret =3D tidss_oldi_create_pd_devs(tidss);
> +	if (ret) {
> +		dev_err(dev, "failed to create OLDI PD devices: %d\n", ret);
> +		goto err_irq_uninstall;
> +	}

[Severity: Medium]
Can a probe failure after tidss_oldi_create_pd_devs() leak the
dispc->fclk enable count?

Synchronous probing of an OLDI auxiliary child device runs
__driver_probe_device(), which calls pm_runtime_get_sync(dev->parent) on
tidss->dev (enabling dispc->fclk in dispc_runtime_resume()) and then
pm_runtime_put(dev->parent).

If a later step such as drm_dev_register() fails once RPM_REQ_AUTOSUSPEND
is queued on dev->power.work, pm_runtime_dont_use_autosuspend() gets
-EAGAIN from rpm_idle(), and pm_runtime_disable() cancels the pending work
without running dispc_runtime_suspend().

really_probe() then resets runtime status to RPM_SUSPENDED in
pm_runtime_reinit(), leaking the dispc->fclk prepare/enable count.
Calling pm_runtime_suspend(dev) before pm_runtime_disable(dev) on the
error path avoids this by suspending synchronously.

> diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/t=
idss_oldi.c
> index 9345a10c13d62..e32b858d37262 100644
> --- a/drivers/gpu/drm/tidss/tidss_oldi.c
> +++ b/drivers/gpu/drm/tidss/tidss_oldi.c

[ ... ]

> +static DEFINE_IDA(tidss_oldi_pd_ida);
> +
> +static void tidss_oldi_pd_dev_release(struct device *dev)
> +{
> +	struct auxiliary_device *auxdev =3D to_auxiliary_dev(dev);
> +	struct tidss_oldi_pd_dev *pd_dev =3D
> +		container_of(auxdev, struct tidss_oldi_pd_dev, auxdev);
> +
> +	ida_free(&tidss_oldi_pd_ida, auxdev->id);
> +	of_node_put(dev->of_node);
> +	kfree(pd_dev);
> +}

[Severity: Medium]
Can tidss_oldi_pd_dev_release() run after the tidss module has been
unloaded?

CONFIG_DRM_TIDSS is tristate, so tidss_oldi_pd_dev_release() and
tidss_oldi_pd_ida live in tidss.ko, while auxiliary_device_destroy() and
tidss_exit() do not wait for the final put_device() release to finish:

rmmod tidss                       kworker
tidss_exit()
  platform_driver_unregister()
    tidss_remove()
      auxiliary_device_destroy()
        put_device(&auxdev->dev)
          schedule_delayed_work()
  tidss_oldi_pd_driver_unregister()
free_module()
                                  kobject_delayed_cleanup()
                                    tidss_oldi_pd_dev_release()
                                      <-- use-after-free

With CONFIG_DEBUG_KOBJECT_RELEASE=3Dy this triggers deterministically on
module unload, and without it a concurrent get_device(&auxdev->dev)
holder such as deferred_probe_work_func() can similarly drop the last
reference after free_module(), jumping into unmapped module text.

[ ... ]

> +	device_set_node(&auxdev->dev, of_fwnode_handle(of_node_get(oldi_tx)));
> +
> +	ret =3D auxiliary_device_add(auxdev);
> +	if (ret) {
> +		auxiliary_device_uninit(auxdev);
> +		return ret;
> +	}
> +
> +	scoped_guard(device, &auxdev->dev)
> +		bound =3D device_is_bound(&auxdev->dev);
> +
> +	if (!bound) {
> +		dev_err(tidss->dev, "OLDI%u: power domain device did not probe\n",
> +			oldi_instance);
> +		auxiliary_device_destroy(auxdev);
> +		return -ENODEV;
> +	}

[Severity: Medium]
Can this turn a transient probe deferral of the OLDI power domain into a
permanent -ENODEV failure of tidss_probe()?

fw_devlink only creates permissive DL_FLAG_SYNC_STATE_ONLY proxy links on
tidss->dev for suppliers of descendant OLDI nodes, and tidss_oldi_init()
does not resolve power-domains.  If the power domain provider is not ready
yet, __genpd_dev_pm_attach() defers during auxiliary_device_add().

Because auxiliary_device_add() still returns 0 with device_is_bound()
false, returning -ENODEV here permanently aborts tidss_probe() and
disables the entire DSS instance instead of deferring.

> +
> +	tidss->oldi_pd_devs[oldi_instance] =3D pd_dev;

[Severity: Low]
Can this overwrite and leak an already-registered auxiliary_device if a
malformed DT has two available oldi-transmitters children with the same
reg property?

tidss_oldi_create_pd_dev() bounds-checks oldi_instance but does not check
whether tidss->oldi_pd_devs[oldi_instance] is already set.  Overwriting
the slot orphans the earlier auxiliary_device and leaks its pd_dev, IDA
entry, and of_node reference on teardown.

[ ... ]

> +int tidss_oldi_create_pd_devs(struct tidss_device *tidss)
> +{
> +	int ret;
> +
> +	struct device_node *oldi_parent __free(device_node) =3D
> +		of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
> +	if (!oldi_parent)
> +		return 0;
> +
> +	for_each_available_child_of_node_scoped(oldi_parent, child) {
> +		ret =3D tidss_oldi_create_pd_dev(tidss, child);
> +		if (ret) {
> +			tidss_oldi_destroy_pd_devs(tidss);
> +			return ret;
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should tidss_oldi_create_pd_devs() skip OLDI nodes that are not connected
to this DSS?

tidss_oldi_init_one() checks get_parent_dss_vp() before reading reg and
treats unconnected available nodes (-ENODEV) as benign, whereas this loop
creates and probes an auxiliary device for every available child under
oldi-transmitters.

For an unconnected node with power-domains, probing the auxiliary device
still attaches and powers on that power domain (which can contend with
the other DSS on AM62P where OLDI1 is listed under both DSS0 and DSS1),
or fails tidss_probe() if the unconnected node lacks a reg property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-beagley-ai=
-display-v8-0-fabb678aefee@ideasonboard.com?part=3D7
