Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A934606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogsGJAwt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5BE910E852;
	Thu, 31 Dec 2026 20:43:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F8C010E87E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:43:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 97F2C601EB;
 Thu, 31 Dec 2026 20:43:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4801F000C4;
 Thu, 31 Dec 2026 20:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749785;
 bh=abBhBsPW3TCsbfYmAFORoIL2EByoiPO4f7+inW5Ktk4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ogsGJAwtX3gZdvVu5rhCBn2l1TbfamxGPhkRqMxy8bWLEIBLsaVJf86mblbBTbjK7
 FGmu+l3SlIpDhub8FO2BM9VzFQbatwptqf/dWa/PGZV7q3L/LXKLQMW/Cq8cJ2Z/wP
 JbGRs5mY1Iiey6U+Y4KEa9QAasek1NsColixdQ71aU2SsuJmxwG1YctIYmx+tV87nT
 WUaE+sXrKGLududF/7YB0P0ExLY9JlZ43ECmgKURBFSU4egGLUPXX0JkY+6E1uPE+6
 93S5O4ceLWeSO6ZWr2RmQiI+66EWfhqwPIhnaUbD6L9W/KIDZ5Eqb1D/qRiRHkYOJF
 07Bqz5khpXt/g==
Message-ID: <sashiko-outbox-294256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: adv7511: free IRQ and cancel hpd_work on
 remove
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231203041.3227654-1-0xbeac@gmail.com>
References: <20261231203041.3227654-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:43:04 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: adv7511: unmasked hardware IRQs before
  devm_free_irq() on remove
--

commit 5ad1e08d4647004e1e9231e7c6b3232ef10a7449
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/bridge: adv7511: free IRQ and cancel hpd_work on remove

This commit frees the ADV7511 IRQ and cancels hpd_work at the start of
adv7511_remove(), before disabling regulators and unregistering the bridge.

> diff --git a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c b/drivers/gpu/d=
rm/bridge/adv7511/adv7511_drv.c
> index d3964adbb1067..b04a212266227 100644
> --- a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
> +++ b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
> @@ -1408,6 +1408,10 @@ static void adv7511_remove(struct i2c_client *i2c)
>  {
>  	struct adv7511 *adv7511 =3D i2c_get_clientdata(i2c);
> =20
> +	if (adv7511->i2c_main->irq)
> +		devm_free_irq(&i2c->dev, adv7511->i2c_main->irq, adv7511);
> +	cancel_work_sync(&adv7511->hpd_work);
> +
>  	of_node_put(adv7511->host_node);
> =20
>  	adv7511_uninit_regulators(adv7511);

[Severity: Medium]
Can freeing the IRQ while hardware interrupts are still enabled cause an
unhandled interrupt storm on a shared level-triggered line?

adv7511_probe() requests the interrupt with IRQF_SHARED, and boards such as
r8a7791-porter.dts wire it as IRQ_TYPE_LEVEL_LOW with always-on regulators.
devm_free_irq() runs here without masking ADV7511_REG_INT_ENABLE(0/1) or
clearing ADV7511_REG_INT(0/1), while the chip remains powered.

If an interrupt is latched or fires afterward, the pin stays asserted with
no handler left to clear it, until the IRQ core disables the shared line and
breaks other devices on it.

An in-flight adv7511_hpd_work() can also call __adv7511_power_on() before
cancel_work_sync() finishes and re-enable ADV7511_REG_INT_ENABLE(0/1).
Masking ADV7511_REG_INT_ENABLE(0/1) and clearing ADV7511_REG_INT(0/1) before
devm_free_irq(), and again after cancel_work_sync(), would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203041.3227=
654-1-0xbeac@gmail.com?part=3D1
