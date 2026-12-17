Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25301606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgidQ6RS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BC7B10EE12;
	Thu, 17 Dec 2026 17:09:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A54F010EE12
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:09:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0FD86227C;
 Thu, 17 Dec 2026 17:09:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ABAE1F000D9;
 Thu, 17 Dec 2026 17:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527370;
 bh=okPmiRhQ3LpaGWzpC3otH8h8sVFr8TjNJutYzBYEfMk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lgidQ6RSt4pwBykVfq6qhjMxGHTQKjqlGGm2OJ/A9s08JgrWhaEiPdm14WiZ2w4iA
 Vjuj8ZYYybEdIqpW6tbJF1W04u8XGK7S2wtGaLi4L/Pr3SgUOAUQs8YkvFDLch74Kq
 I2hGTx9AaxyYsE/QCpgN6y2TU1DtLeU+UPnlAUFPzMuAnrP44UMzoGMRvScPSrQVH7
 cHwP6KJ8LcYOH6PPnjiUiwaWQW5ZAQD0WB94eeZ7GZGaAITmHg//dt2i5eRHhyeixE
 H0YO3eZHqDQ/gqE6juCmmT4CBtP9K8tis7scaHRsje4DybAQikKa8bcQROebtrdOVN
 Giv1iJSk+vRPQ==
Message-ID: <sashiko-outbox-275737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/10] drm/tidss: oldi: Add power domain support
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-beagley-ai-display-v7-7-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
 <20261217-beagley-ai-display-v7-7-cc226a0642d0@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:09:29 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/tidss: tidss_oldi_create_pd_devs() fails on defer or
  unconnected OLDI
- [Medium] drm/tidss: unlocked pd_dev->probed check races with deferred
  probe
- [Medium] drm/tidss: tidss_oldi_pd_dev_release() can run after module
  unload
- [Low] drm/tidss: tidss_oldi_create_pd_dev() overwrites duplicate
  oldi_pd_devs slot
--

commit 7e6dfd192eb30086392de18414e066ce4948e3ec
Author: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

drm/tidss: oldi: Add power domain support

This commit adds auxiliary power-domain devices for OLDI transmitters
that specify a power-domains property in Device Tree, and enables or
disables them via runtime PM in the OLDI bridge atomic callbacks.

> diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/t=
idss_oldi.c
> index 9345a10c13d62..0b4a443fecd46 100644
> --- a/drivers/gpu/drm/tidss/tidss_oldi.c
> +++ b/drivers/gpu/drm/tidss/tidss_oldi.c

[ ... ]

> @@ -620,3 +675,160 @@ int tidss_oldi_init(struct tidss_device *tidss)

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
Can tidss_oldi_pd_dev_release() run after the tidss module is unloaded?

CPU0                                kworker
tidss_remove()
  tidss_oldi_destroy_pd_devs()
    auxiliary_device_destroy()
      put_device(&auxdev->dev)
        schedule_delayed_work()
tidss_exit()
free_module()
                                    kobject_delayed_cleanup()
                                      device_release()
                                        tidss_oldi_pd_dev_release()
                                          <-- use-after-free

CONFIG_DRM_TIDSS is tristate, so tidss_oldi_pd_dev_release() and
tidss_oldi_pd_ida reside in module text and data.  tidss_exit() returns
to free_module() without waiting for auxdev release callbacks to finish.

With CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_release() delays
device_release() onto a workqueue, so unloading tidss triggers a
use-after-free executing unmapped module text.  The same race can happen
without CONFIG_DEBUG_KOBJECT_RELEASE if deferred_probe_work_func() or a
sysfs reader holds get_device(&auxdev->dev) across rmmod.

[ ... ]

> +	ret =3D auxiliary_device_add(auxdev);
> +	if (ret) {
> +		auxiliary_device_uninit(auxdev);
> +		return ret;
> +	}
> +
> +	if (!pd_dev->probed) {
> +		dev_err(tidss->dev, "OLDI%u: power domain device did not probe\n",
> +			oldi_instance);
> +		auxiliary_device_destroy(auxdev);
> +		return -ENODEV;
> +	}

[Severity: Medium]
Can this unlocked read of pd_dev->probed race with deferred probing?

CPU0                                kworker
auxiliary_device_add(auxdev)
  __device_attach()  /* defers */
  device_unlock(&auxdev->dev)
                                    deferred_probe_work_func()
                                      device_lock(&auxdev->dev)
                                      really_probe()
                                        tidss_oldi_pd_probe()
                                          pd_dev->probed =3D true;
if (!pd_dev->probed)  <-- data race
                                        dev->pm_domain->sync()
                                        driver_bound()
                                      device_unlock(&auxdev->dev)

If the initial probe in auxiliary_device_add() defers,
driver_probe_device() queues auxdev for deferred probing and releases
device_lock(&auxdev->dev).  On another CPU, deferred_probe_work_func()
can then run tidss_oldi_pd_probe() and set pd_dev->probed while
tidss_oldi_create_pd_dev() reads it without holding device_lock().

Besides the data race, CPU0 can observe pd_dev->probed as true and
proceed with DRM registration before really_probe() completes
dev->pm_domain->sync() and driver_bound().  Holding
device_lock(&auxdev->dev) and checking device_is_bound(&auxdev->dev)
instead of pd_dev->probed avoids both issues.

> +
> +	tidss->oldi_pd_devs[oldi_instance] =3D pd_dev;
> +
> +	return 0;
> +}

[Severity: Low]
Can tidss->oldi_pd_devs[oldi_instance] be overwritten if two available
OLDI child nodes share the same reg value?

tidss_oldi_create_pd_dev() bounds-checks oldi_instance against
TIDSS_MAX_OLDI_TXES but does not check whether the slot is already
occupied.  Since tidss_oldi_destroy_pd_devs() only destroys pointers
stored in tidss->oldi_pd_devs[], an overwritten pd_dev is leaked along
with its IDA entry and OF node reference, leaving an orphaned auxiliary
device registered.  Returning -EINVAL when the slot is already non-NULL
prevents the leak.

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
Can tidss_oldi_create_pd_devs() fail tidss_probe() permanently with
-ENODEV when an OLDI supplier defers, or when an available OLDI node is
not connected to the DSS?

fw_devlink only creates permissive (SYNC_STATE_ONLY) proxy links from
the parent DSS device to suppliers of descendant OLDI nodes, and
tidss_oldi_init_one() never resolves power-domains.  When
tidss_oldi_create_pd_dev() attaches oldi_tx as auxdev->dev.fwnode and
calls auxiliary_device_add(), fw_devlink enforces full supplier checks
and __genpd_dev_pm_attach() can return -EPROBE_DEFER if the power-domain
provider is not ready yet.  auxiliary_device_add() then returns 0 with
pd_dev->probed still false, turning a transient deferral into a
permanent -ENODEV failure of tidss_probe().

In addition, unlike tidss_oldi_init_one(), which calls
get_parent_dss_vp() and skips unconnected OLDI nodes on -ENODEV,
tidss_oldi_create_pd_devs() creates auxiliary devices for every
available child under oldi-transmitters.  An unconnected available node
transiently powers on an unused power domain and fails tidss_probe() if
it lacks reg or has an unbound supplier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-beagley-ai=
-display-v7-0-cc226a0642d0@ideasonboard.com?part=3D7
