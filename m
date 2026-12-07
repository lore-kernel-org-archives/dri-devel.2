Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB60606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDX2rV5v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CD1E10EFDA;
	Mon,  7 Dec 2026 07:27:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20EFF10F000
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:27:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A47961177;
 Mon,  7 Dec 2026 07:27:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3AAC1F00936;
 Mon,  7 Dec 2026 07:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796628452;
 bh=e9yimvq+S61kJY6ZnKT8oJnoMQpHn7jqNuOuvyeAbIs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cDX2rV5vOvSp6ifAr1WCqrZXd+GtDwvufXqLcsxbQawRsDiToD46OZW3ekzHcBYiM
 dZ6LKMisSHOgPegy9ADs3JLzBPQd8hdtzCWa/8jqTWfFmD6kQYDuujrT8P5xEBxij+
 6naI0Twffu5a5gjQ/4HPoI16EqX6NCZdcZaSmJ1kkg3tGkiwJ9EFEmiWQdLKrIth8P
 pMZjsOrYfrOvrDogrPwqCTb9yAATU58e4oXd2PqnariR8Y+jWCL3WMIyvhLat3mP/f
 ym1VFRh9l0AvcPdRMiVOZLY/TiMf/MFQJOEW8MvWaGTIBFRRAl0MKReBh3rAnObMkh
 WH/Mk++3S/AhA==
Message-ID: <sashiko-outbox-253490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: lt9611uxc: enable IRQ only after probe
 finishes
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207071227.2606341-1-shunsheng1218@gmail.com>
References: <20261207071227.2606341-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:27:31 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/bridge: lt9611uxc: late enable_irq() causes synchronous
  EDID timeouts
--

commit f163639597f76eb72565b423e2f35fdfa5cb36b2
Author: Yaohan Li <shunsheng1218@gmail.com>

drm/bridge: lt9611uxc: enable IRQ only after probe finishes

This patch requests the LT9611UXC interrupt with IRQF_NO_AUTOEN and defers
enabling it until the end of lt9611uxc_probe().  It also splits out
lt9611uxc_process_irq() and calls it once after enable_irq() to drain any
latched interrupt status.

> diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm=
/bridge/lontium-lt9611uxc.c
> index b3bb7f2cebb3b..ffd23be9a0bee 100644
> --- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
> +++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c

[ ... ]

> @@ -827,7 +831,8 @@ static int lt9611uxc_probe(struct i2c_client *client)
> =20
>  	ret =3D request_threaded_irq(client->irq, NULL,
>  				   lt9611uxc_irq_thread_handler,
> -				   IRQF_ONESHOT, "lt9611uxc", lt9611uxc);
> +				   IRQF_ONESHOT | IRQF_NO_AUTOEN,
> +				   "lt9611uxc", lt9611uxc);
>  	if (ret) {
>  		dev_err(dev, "failed to request irq\n");
>  		goto err_disable_regulators;
> @@ -865,6 +870,9 @@ static int lt9611uxc_probe(struct i2c_client *client)
>  		}
>  	}
> =20
> +	enable_irq(client->irq);
> +	lt9611uxc_process_irq(lt9611uxc);

[Severity: High]
Can deferring enable_irq() and lt9611uxc_process_irq() until after
lt9611uxc_attach_dsi() cause synchronous EDID timeouts during probe?

On Qualcomm MSM platforms, lt9611uxc_attach_dsi() calls
devm_mipi_dsi_attach() -> dsi_dev_attach() -> component_add().  If this
completes the MSM aggregate, component_add() synchronously runs
drm_client_setup() -> drm_helper_probe_single_connector_modes() in probe.

Both drm_bridge_connector_detect_ctx() and
drm_bridge_connector_get_modes_edid() then call lt9611uxc_bridge_edid_read()
-> lt9611uxc_wait_for_edid(), waiting 500 ms each for lt9611uxc->edid_read.
With client->irq masked and 0xb022 undrained, both waits always time out.

This stalls probe for 1,000 ms while holding component_mutex and DRM modeset
locks, fails initial EDID retrieval (falling back to no-EDID modes with no
HDMI audio ELD), and on firmware without HPD support no later hotplug
re-probe will recover the EDID.

Moving enable_irq() and lt9611uxc_process_irq() right after drm_bridge_add()
and before lt9611uxc_attach_dsi() still initializes bridge->hpd_mutex before
any IRQ can run, while err_remove_bridge already frees the IRQ and cancels
the work item if DSI attach fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207071227.2606=
341-1-shunsheng1218@gmail.com?part=3D1
