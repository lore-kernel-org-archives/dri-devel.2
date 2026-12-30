Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AAD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekURLHys
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 764C110E33A;
	Wed, 30 Dec 2026 06:37:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BAC510E33A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:37:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2B6F041A55;
 Wed, 30 Dec 2026 06:37:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A493E1F000D9;
 Wed, 30 Dec 2026 06:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612631;
 bh=gwW5TXaczPoDq5Rc9hPmmYgtd6Jxiwyh7uTfFlVSNjI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ekURLHys3+8Xua+bNdGWmcR2U7ppCa3AfrnPPPpiXSGsEosYp1PdOERMTf4GnM6Kk
 oJc5GbCh/j5pIuo15oe+YMAJ0Tn7hU9ZyxDo8vr7IwNa34U7CB4/exmy2KCNGgGH14
 cK94QydCqt1c5x3SwfYweO8GwmHK1cdvFkx6PP5NNZBLWvUtJisxWQRr6bASvHCJR3
 kQ6gq69QbRdyz1RDpQym/8aP5ClevDncUd1adpd7uu4iTlFK61v4DN/OS2WlrZv2VL
 FsRr+LI9GYTFAJCMy7WP7aNGAqhlNkTtJ7YDClb/Xqpl3zZh7h9RVtwYEq3rb0MLDj
 0tXvFpuiqlG3g==
Message-ID: <sashiko-outbox-292368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 21/25] drm/msm/dcp: Add DCP IPCC power notification
 driver
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-21-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-21-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:37:10 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/dcp: reinit_completion() race on power_notify_done
- [Medium] drm/msm/dcp: missing parent driver check in
  dcp_power_get_from_vdev()
- [Medium] drm/msm/dcp: dangling power->virtio_pdev UAF in
  dcp_power_remove()
- [Low] drm/msm/dcp: pass 0 instead of slot index to
  mbox_client_txdone()
--

commit 463faccf824ca66398179853f276eafcc20aa4a7
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP IPCC power notification driver

This commit adds the qcom-dcp-power platform driver to send DCP power
notifications over IPCC, wake DCP before registering its VirtIO-MMIO
child device, and coordinate power notifications across system suspend
and resume.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.c b/drivers/gpu/drm/msm/dc=
p/dcp_power.c
> new file mode 100644
> index 0000000000000..bd012b88c4837
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_power.c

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
Can reinit_completion(&power->power_notify_done) race with
dcp_power_handle_rx() and let wait_for_completion_timeout() return early?

dcp_power_handle_rx() calls complete(&power->power_notify_done)
unconditionally on every IPCC RX interrupt, including normal HFI
responses, so power_notify_done.done accumulates to a non-zero count N.
reinit_completion() performs an unlocked store x->done =3D 0 without holding
power->irq_lock:

CPU0                                CPU1 (<hardirq>)
dcp_power_send_notify()             dcp_power_irq()
                                      dcp_power_handle_rx()
                                        complete(&power->power_notify_done)
                                          read x->done (N)
  reinit_completion(...)
    x->done =3D 0  <-- unlocked store
                                          write x->done =3D N + 1
  mbox_send_message(...)
  wait_for_completion_timeout(...)
    returns immediately without waiting

An in-flight HFI RX interrupt arriving between reinit_completion() and
firmware handling the new notification also calls complete() and satisfies
the wait early, letting VirtIO-MMIO register accesses or suspend/resume
proceed before DCP wakes.

Tracking an armed notification flag under power->irq_lock around
reinit_completion() and gating complete() on that flag avoids both races.

> +
> +	ret =3D mbox_send_message(power->power_chan, NULL);
> +	if (ret < 0) {
> +		dev_err(power->dev, "IPCC power notification failed: %d\n", ret);
> +		goto out_unlock;
> +	}
> +
> +	mbox_client_txdone(power->power_chan, ret);

[Severity: Low]
Should mbox_client_txdone() receive 0 instead of ret here?

Because power->client.tx_block is false, mbox_send_message() returns the
non-negative TX ring-buffer slot index from add_to_rbuf() rather than a
completion status.  mbox_client_txdone() expects 0 on success or a
negative errno to pass to tx_tick().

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
Can dcp_power_get_from_vdev() return drvdata from an unrelated driver and
cause type confusion in dcp_power_set_resp_vq()?

power_dev->driver is not checked against &dcp_power_driver.driver before
treating dev_get_drvdata(power_dev) as struct dcp_power.  If a VirtIO
device is instantiated under another grandparent driver that sets drvdata
(such as simple-pm-bus, whose private struct is 16 bytes),
dcp_power_set_resp_vq() locks a bogus spinlock and writes power->resp_vq
out of bounds; if the grandparent has NULL drvdata, it returns
-EPROBE_DEFER indefinitely instead of -ENODEV.

Checking power_dev->driver =3D=3D &dcp_power_driver.driver works even during
synchronous child probing from dcp_power_probe(), because really_probe()
sets dev->driver before calling probe().

[ ... ]

> +	platform_set_drvdata(pdev, power);
> +	power->virtio_pdev =3D of_platform_device_create(virtio_np, NULL, dev);

[ ... ]

> +static void dcp_power_remove(struct platform_device *pdev)
> +{
> +	struct dcp_power *power =3D platform_get_drvdata(pdev);
> +	unsigned long flags;
> +
> +	/* Unbind VirtIO and its function driver while IPCC is still available.=
 */
> +	if (power->virtio_pdev)
> +		of_platform_device_destroy(&power->virtio_pdev->dev, NULL);

[Severity: Medium]
Can power->virtio_pdev be a dangling pointer in dcp_power_remove(),
causing a use-after-free?

of_platform_device_create() does not grant the caller an extra device
reference.  Under CONFIG_OF_DYNAMIC, if the child DT node is dynamically
removed before qcom,dcp-power is unbound, of_platform_notify() destroys
and frees the child platform_device while power->virtio_pdev remains
non-NULL, so dcp_power_remove() passes freed memory to
of_platform_device_destroy().

Using device_for_each_child_reverse(&pdev->dev, NULL,
of_platform_device_destroy) instead of caching power->virtio_pdev avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D21
