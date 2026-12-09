Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37372606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohfdzo8U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B3A010EC3E;
	Wed,  9 Dec 2026 18:03:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC4B710EC3E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:02:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8C86B45323;
 Wed,  9 Dec 2026 18:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED091F0092B;
 Wed,  9 Dec 2026 18:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796839378;
 bh=sKce17inKshdK3a3e1KuD/fo0xndW+tL0kl1LdbpKVM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ohfdzo8U4uqpXPEX4lX1tPvkui7VuNA/8l9SObjyjNDllEWV05qZ4FlpJDnyceSG5
 j1UV4LIGp/1ANj5KIS66LJ4VNb8ltQl/OR5ABNumCU0lvbWKvXCcVtZmKS1ZEUiGek
 3YeRY6JI4qdnwHjKYOHAGSfjsRPzH5WqQTFw0Qq7QMGl8jf44bNwxwKnhkEKNOZqS7
 QPp3O06flrBAAidHVRDlzj7wHuOk4NM2AZhW5vh94usVghIGOxp9O1LkAi4EVjIfTV
 SxPWvOeMSEcNcef6W45bpf4OemUatYQWfrdRy50BMgYcq4Z2a2I5OngFlLnXD7+p11
 dJEEcZPm+30hg==
Message-ID: <sashiko-outbox-259325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/12] drm/tidss: oldi: Convert the OLDI TXes to
 auxiliary devices
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-beagley-ai-display-v6-8-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
 <20261209-beagley-ai-display-v6-8-191e4892223a@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:02:56 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/tidss: dispc_init_hw() accesses MMIO while DSS genpd is
  powered off
- [High] drm/tidss: tidss_oldi_create_device() races devm action with
  master bind
- [Medium] drm/tidss: unlocked drvdata read in tidss_remove() races with
  bind/unbind
- [Medium] drm/tidss: tidss_oldi_device_release() can run after module
  unload
--

commit 692b2113e6af353829fbea80e1f7eae33f751356
Author: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

drm/tidss: oldi: Convert the OLDI TXes to auxiliary devices

This commit creates an auxiliary device for each OLDI TX child node and uses
the component framework to defer DSS pipeline setup until all OLDI TX devic=
es
have probed.

> diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/ti=
dss_drv.c
> index 60592efe5407c..01e9ed91e0f71 100644
> --- a/drivers/gpu/drm/tidss/tidss_drv.c
> +++ b/drivers/gpu/drm/tidss/tidss_drv.c

[ ... ]

> @@ -127,12 +136,14 @@ static int tidss_probe(struct platform_device *pdev)
>  	ret =3D dispc_init(tidss);
>  	if (ret) {
>  		dev_err(dev, "failed to initialize dispc: %d\n", ret);
> -		return ret;
> +		goto err_clear_drvdata;
>  	}
> =20
> -	ret =3D tidss_oldi_init(tidss);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "failed to init OLDI\n");
> +	if (has_oldi_components) {
> +		ret =3D component_bind_all(dev, tidss);
> +		if (ret)
> +			goto err_clear_drvdata;
> +	}

[Severity: High]
Can dispc_init() run here while the DSS power domain is powered off?

Previously, dispc_init() ran during tidss_probe() right after
platform_probe() powered on the DSS genpd via dev_pm_domain_attach().  Now
tidss_dev stays bound when tidss_modeset_init() returns -EPROBE_DEFER or
after tidss_unbind(), where pm_runtime_dont_use_autosuspend() suspends the
device and powers off the DSS genpd.

On the next tidss_bind() attempt, dispc_init_hw() calls
pm_runtime_set_active(), which only updates runtime_status without resuming
the genpd, and then dispc_softreset() accesses DSS MMIO registers with the
power domain off, risking an external abort or reset failure.

[ ... ]

> +static void tidss_remove(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct tidss_device *tidss =3D dev_get_drvdata(dev);
> +
> +	/* Manually call tidss_unbind() if there are no components */
> +	if (tidss && !tidss->has_oldi_components) {
> +		tidss_unbind(dev);
> +		return;
> +	}
> +
> +	component_master_del(dev, &tidss_master_ops);
> +}

[Severity: Medium]
Can this dereference a freed tidss_device if tidss_remove() races with a
concurrent component bind failure or unbind?

Because auxdev->dev.type is NULL, probing or removing an OLDI auxiliary
device does not take device_lock(tidss_dev), and driver_detach() does not
wait for deferred_probe_work before calling tidss_remove():

CPU0 (rmmod tidss)                CPU1 (deferred_probe_work)
tidss_remove()                    tidss_oldi_probe()
                                    component_add() -> tidss_bind()
                                      platform_set_drvdata(pdev, tidss)
  tidss =3D dev_get_drvdata(dev)
                                      tidss_modeset_init() -> -EPROBE_DEFER
                                      platform_set_drvdata(pdev, NULL)
                                    devres_release_group() -> kfree(tidss)
  if (!tidss->has_oldi_components)  <-- use-after-free

Calling component_master_del() before checking drvdata would serialize with
bind and unbind via component_mutex.

[ ... ]

> diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/t=
idss_oldi.c
> index a8a29870212c3..f790b370bb87c 100644
> --- a/drivers/gpu/drm/tidss/tidss_oldi.c
> +++ b/drivers/gpu/drm/tidss/tidss_oldi.c

[ ... ]

> +static DEFINE_IDA(tidss_oldi_ida);
> +
> +static void tidss_oldi_device_release(struct device *dev)
> +{
> +	struct auxiliary_device *auxdev =3D to_auxiliary_dev(dev);
> +
> +	ida_free(&tidss_oldi_ida, auxdev->id);
> +	of_node_put(dev->of_node);
> +	kfree(auxdev);
> +}

[Severity: Medium]
Can tidss_oldi_device_release() run after tidss.ko has been unloaded?

When an OLDI auxiliary device is on the deferred probe list,
deferred_probe_work_func() unlinks it and takes a device reference with
get_device() without holding a module reference.  Meanwhile, tidss_exit()
unregisters both drivers without calling wait_for_device_probe():

CPU0 (rmmod tidss)                CPU1 (deferred_probe_work)
                                  list_del_init(&private->deferred_probe)
                                  get_device(auxdev)
tidss_exit()
  platform_driver_unregister()
    auxiliary_device_destroy()
      device_del() /* list empty */
      put_device() /* refcount 2 -> 1 */
  tidss_oldi_unregister_driver()
free_module() /* unmaps tidss.ko */
                                  put_device(auxdev) /* refcount 1 -> 0 */
                                    tidss_oldi_device_release()
                                      <-- use-after-free (freed module text)

The same use-after-free also triggers deterministically on module unload wh=
en
CONFIG_DEBUG_KOBJECT_RELEASE is enabled.

[ ... ]

> +	ret =3D auxiliary_device_add(auxdev);
> +	if (ret) {
> +		auxiliary_device_uninit(auxdev);
> +		return ret;
> +	}
> +
> +	return devm_add_action_or_reset(tidss_dev, auxiliary_device_destroy,
> +					auxdev);
> +}

[Severity: High]
Can devm_add_action_or_reset() land inside the component master's devres
group and cause a self-deadlock on component_mutex?

tidss_probe() registers the component master before calling
tidss_oldi_create_devices(), and here auxiliary_device_add() publishes auxd=
ev
before the devm cleanup action is added to tidss_dev.  On a dual-OLDI board
where the first OLDI defers and the second probes synchronously,
driver_bound() triggers deferred_probe_work on another CPU while CPU0 has n=
ot
yet added the devm action:

CPU0 (tidss_probe)                CPU1 (deferred_probe_work)
auxiliary_device_add(auxdev1)
  ... -> driver_bound()
    driver_deferred_probe_trigger()
                                  tidss_oldi_probe(auxdev0)
                                    component_add()
                                      mutex_lock(&component_mutex)
                                      devres_open_group(tidss_dev, adev)
                                      tidss_bind()
devm_add_action_or_reset(
  tidss_dev,
  auxiliary_device_destroy,
  auxdev1)
                                      tidss_modeset_init() -> -EPROBE_DEFER
                                      devres_release_group(tidss_dev, NULL)
                                        auxiliary_device_destroy(auxdev1)
                                          tidss_oldi_remove(auxdev1)
                                            component_del()
                                              mutex_lock(&component_mutex)
                                                <-- self-deadlock

If tidss_bind() succeeds instead, devres_close_group() permanently captures
auxiliary_device_destroy() in adev's group, hitting the same recursive
deadlock when component_master_del() later unbinds the aggregate device.

Tracking the created auxiliary devices and destroying them explicitly in
tidss_remove() after component_master_del() (and on tidss_probe() error)
would avoid adding devm actions to tidss_dev while adev's devres group can =
be
open.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-beagley-ai=
-display-v6-0-191e4892223a@ideasonboard.com?part=3D8
