Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FF6606A680
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeSQTwTN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B028B10E31C;
	Thu, 24 Dec 2026 06:32:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5937D10F481
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:32:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DF39401C4;
 Thu, 24 Dec 2026 06:32:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859A91F000D9;
 Thu, 24 Dec 2026 06:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093963;
 bh=NnZ/Hx1fFbzvJ9uKsbHCne7O418edlLVaP8wyYLvZ7M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BeSQTwTNPRlQkXQS7JDSICBdLN3uQqBtGxzVhe82zaPr8ssthkWBye3Si/lqC+UCU
 eg7v0MvM4gwcmS/ewmLwxpWStnu5uZ1usPTxmpv0/Io9Rm/KvmXbVvQbktR89RHBbV
 X9rc/AGA3BEFcsPCgPDHFrp1KC12Ok/RMIokq56WHCRQbGbYLJOueF0AwuKYdh9BJo
 AAEMASuzNcJgoiL0yZM4Heo7sBDgJdaCZ97XXvW/44WoJgvpHBVwRwA9f/Y3PbhJHY
 ac/q1ImJ6QorBKJUxE97PSGMo8Go3f3FIbOH5onE2URLPJGQB5wAIP/0LB8giEw4/s
 lsy/PZXJfeVIQ==
Message-ID: <sashiko-outbox-286940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/25] drm/msm/dcp: Add DCP power provider
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-21-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-21-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:32:43 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/msm/dcp: missing parent driver check in
  dcp_power_get_from_vdev()
- [Medium] drm/msm/dcp: premature genpd publish and UAF unwind in
  dcp_power_probe()
- [Medium] drm/msm/dcp: devm genpd UAF on pm_genpd_remove() error in
  dcp_power_remove()
- [Medium] drm/msm/dcp: dangling power->virtio_pdev UAF in
  dcp_power_remove()
- [Medium] drm/msm/dcp: race on power_notify_done in
  dcp_power_send_notify()
- [Medium] drm/msm/dcp: dcp_power_suspend() notifies IPCC even when
  genpd is off
- [Low] drm/msm/dcp: pass 0 instead of slot index to
  mbox_client_txdone()
--

commit d2d32e8a7a5719a84c870cb269589b2a4b5f9672
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP power provider

This patch adds the Qualcomm DCP power platform driver to handle IPCC
power notifications, expose a generic power domain for the VirtIO-MMIO
child device, and coordinate system suspend and resume.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.c b/drivers/gpu/drm/msm/dc=
p/dcp_power.c
> new file mode 100644
> index 0000000000000..55b27256029d1
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_power.c
> @@ -0,0 +1,358 @@

[ ... ]

> +static void dcp_power_handle_rx(struct dcp_power *power)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&power->irq_lock, flags);
> +	if (!power->shutting_down) {
> +		complete(&power->power_notify_done);
> +		if (power->resp_vq)
> +			vring_interrupt(0, power->resp_vq);
> +	}
> +	spin_unlock_irqrestore(&power->irq_lock, flags);
> +}

[ ... ]

> +static int dcp_power_send_notify(struct dcp_power *power)
> +{
> +	unsigned long timeout;
> +	int ret;
> +
> +	mutex_lock(&power->power_notify_lock);
> +	reinit_completion(&power->power_notify_done);

[Severity: Medium]
Can reinit_completion() here race with complete() in dcp_power_handle_rx()?

reinit_completion() writes x->done =3D 0 without holding power->irq_lock or
the completion's wait.lock, while dcp_power_handle_rx() increments x->done
from hardirq context on every IPCC RX interrupt, including HFI response
wakeups:

CPU0                                 <hardirq>
dcp_power_send_notify()
  mutex_lock(&power_notify_lock)
                                     dcp_power_irq()
                                       dcp_power_handle_rx()
                                         complete(&power_notify_done)
                                           tmp =3D x->done  (N > 0)
  reinit_completion(&power_notify_done)
    x->done =3D 0
                                           x->done =3D tmp + 1  <-- lost re=
set
  mbox_send_message(...)
  wait_for_completion_timeout(...)  <-- returns immediately without ACK

An unrelated HFI interrupt arriving between reinit_completion() and
mbox_send_message() also satisfies wait_for_completion_timeout() before the
firmware acknowledges the power transition.  Tracking an armed notification
state under power->irq_lock and only calling complete() when armed avoids
both races.

> +	ret =3D mbox_send_message(power->power_chan, NULL);
> +	if (ret < 0) {
> +		dev_err(power->dev, "IPCC power notification failed: %d\n", ret);
> +		goto out_unlock;
> +	}
> +
> +	mbox_client_txdone(power->power_chan, ret);

[Severity: Low]
Should mbox_client_txdone() receive 0 here instead of ret?

When tx_block is false, mbox_send_message() returns the non-negative TX
ring-buffer slot index from add_to_rbuf() rather than a 0 status code, so
the second and later calls pass 1..19 as the completion status.  That is
harmless today because tx_done is NULL, but passing 0 matches the mailbox
API contract and other Qualcomm IPCC clients.

[ ... ]

> +static struct dcp_power *dcp_power_get_from_vdev(struct device *dev)
> +{
> +	struct device *power_dev;
> +	struct dcp_power *power;
> +
> +	if (!dev->parent || !dev->parent->parent)
> +		return ERR_PTR(-ENODEV);
> +
> +	power_dev =3D dev->parent->parent;
> +	power =3D dev_get_drvdata(power_dev);
> +	if (!power)
> +		return ERR_PTR(-EPROBE_DEFER);
> +
> +	return power;
> +}

[Severity: Medium]
Can dcp_power_get_from_vdev() return unrelated driver data as struct
dcp_power?

It casts dev_get_drvdata(dev->parent->parent) without checking that
power_dev is bound to dcp_power_driver.  If a virtio,device34 node is
instantiated under a transport whose grandparent is bound to another driver
(such as simple-pm-bus), callers like dcp_power_set_resp_vq() and
dcp_power_notify() will lock and write fields inside the wrong object,
corrupting kernel memory; if the grandparent has NULL drvdata, this returns
-EPROBE_DEFER indefinitely instead of -ENODEV.

Verifying power_dev->driver =3D=3D &dcp_power_driver.driver before reading
drvdata avoids this, and works during synchronous child probing because
really_probe() sets dev->driver before invoking probe().

[ ... ]

> +static int dcp_power_suspend(struct device *dev)
> +{
> +	struct dcp_power *power =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D enable_irq_wake(power->power_notify_irq);
> +	if (ret)
> +		return ret;
> +	power->irq_wake_enabled =3D true;
> +
> +	ret =3D dcp_power_send_notify(power);
> +	if (ret) {
> +		disable_irq_wake(power->power_notify_irq);
> +		power->irq_wake_enabled =3D false;
> +	}
> +
> +	power->system_suspended =3D !ret;
> +	return ret;
> +}

[Severity: Medium]
Should dcp_power_suspend() skip the IPCC notification when power->genpd is
off?

dcp_power_probe() initializes power->genpd in GENPD_STATE_OFF and remains
bound even if the child virtio_pdev fails or defers probe (or is later
unbound), leaving the domain powered off.  If DCP firmware is unresponsive
and deferred virtio_mmio probe, system suspend will still send an IPCC
notification, stall for 10 seconds, and abort with -ETIMEDOUT; if firmware
does respond, it receives unsolicited suspend and resume notifications while
no consumer is bound.

[ ... ]

> +	power->genpd.name =3D dev_name(dev);
> +	power->genpd.power_on =3D dcp_power_domain_on;
> +	ret =3D pm_genpd_init(&power->genpd, NULL, true);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to initialize DCP power domain\=
n");
> +
> +	ret =3D of_genpd_add_provider_simple(dev->of_node, &power->genpd);
> +	if (ret)
> +		goto err_genpd_remove;
> +
> +	platform_set_drvdata(pdev, power);
> +
> +	/*
> +	 * Do not let virtio-mmio enumerate its registers until the power-domain
> +	 * provider is available. Attaching the child to this genpd performs the
> +	 * initial IPCC handshake before the virtio-mmio probe runs.
> +	 */
> +	if (of_get_available_child_count(dev->of_node) !=3D 1) {
> +		dev_err(dev, "expected exactly one VirtIO-MMIO child\n");
> +		ret =3D -EINVAL;
> +		goto err_del_provider;
> +	}

[ ... ]

> +err_del_provider:
> +	platform_set_drvdata(pdev, NULL);
> +	of_genpd_del_provider(dev->of_node);
> +err_genpd_remove:
> +	pm_genpd_remove(&power->genpd);
> +	return ret;

[Severity: Medium]
Can this error unwind cause a use-after-free of power->genpd if a consumer
attaches before probe fails?

of_genpd_add_provider_simple() publishes power->genpd before validating the
child DT node or creating the child device.  If a consumer attaches during
that window and probe then fails, pm_genpd_remove() returns -EBUSY and
leaves power->genpd on the global gpd_list, after which devres frees the
devm_kzalloc()'d struct dcp_power.

Validating the child DT node before initializing and publishing the genpd
closes the malformed-DT window, and the backing memory must not be freed by
devres if pm_genpd_remove() fails.

[ ... ]

> +static void dcp_power_remove(struct platform_device *pdev)
> +{
> +	struct dcp_power *power =3D platform_get_drvdata(pdev);
> +	unsigned long flags;
> +	int ret;
> +
> +	/* Unbind VirtIO and its function driver while IPCC is still available.=
 */
> +	if (power->virtio_pdev)
> +		of_platform_device_destroy(&power->virtio_pdev->dev, NULL);

[Severity: Medium]
Can power->virtio_pdev be a dangling pointer here under CONFIG_OF_DYNAMIC?

dcp_power_probe() caches the raw pointer returned by
of_platform_device_create() without taking a device reference.  If the child
DT node is removed dynamically, of_platform_notify() destroys and frees the
child platform_device on OF_RECONFIG_CHANGE_REMOVE, so dcp_power_remove()
later passes a freed pointer to of_platform_device_destroy().

Using device_for_each_child_reverse(&pdev->dev, NULL,
of_platform_device_destroy) instead of caching virtio_pdev avoids the
use-after-free.

[ ... ]

> +	of_genpd_del_provider(pdev->dev.of_node);
> +	ret =3D pm_genpd_remove(&power->genpd);
> +	if (ret)
> +		dev_err(&pdev->dev, "failed to remove DCP power domain: %d\n", ret);
> +}

[Severity: Medium]
Does logging and returning on pm_genpd_remove() failure here lead to a
use-after-free of power->genpd?

of_genpd_del_provider() runs only after child teardown, and if another
consumer attached in the meantime (or remained attached), pm_genpd_remove()
returns -EBUSY while leaving power->genpd on gpd_list and its power_off_work
active.  Because struct dcp_power is devm_kzalloc()'d, device_unbind_cleanu=
p()
immediately frees it after dcp_power_remove() returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D21
