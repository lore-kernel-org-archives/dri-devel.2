Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25305606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBBLs2Jz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C53F10E601;
	Sat, 12 Dec 2026 18:45:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43A5010E601
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:45:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A254B61923;
 Sat, 12 Dec 2026 18:45:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 288541F00936;
 Sat, 12 Dec 2026 18:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101144;
 bh=2c1AByvshm9k9xA+ttGuSTtfqh4uXDtt5zaQ5SbCHuw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lBBLs2JzEKOB2gPa7TdNcL+qL4jAPVG1aoOZdf/fCqLG/WEnxH210e1qfSA6hygQt
 gy/tZ/FO4z6aO4S2Xhs5hOPBVqoz5f/zEU29tdQlI0QblMYPSKffeX7gLpvX7LKS4d
 tt/kRMGxGj7agKvEFRbZYpzb64zynpidKaahEiXxk8xh3aQg0FHnDGImQkaH7bym9r
 U37NW3n6gq4hPW+hrtORw9ltWvxDLwCK8+YlLJ7Xs1YL0oi6JNdHjV53rCQwHbMbNP
 tpC3WTQGg804/dFbiingKX5PNB0vCvhwRu2a+2bQB2ETX7pO4cTicVk6Z0NawcxleC
 jr7YCK4h9irVA==
Message-ID: <sashiko-outbox-265914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/23] drm/bridge: synopsys: dw-dp: Fix incorrect
 resource lifetimes in bind callback
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-2-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-2-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:45:43 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/rockchip: dw_dp_rockchip_unbind() zeroes encoder while
  connector lives
- [Medium] drm/bridge: dw-dp: register DP AUX before enabling IRQ in
  attach
- [Medium] drm/bridge: dw-dp: hpd_work stopped after bridge state is
  freed
--

commit b3489b3c44a4429ebbf19ada9c53b6ca89079584
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Fix incorrect resource lifetimes in bind callb=
ack

This commit splits DW DP initialization into dw_dp_probe() for device
resources and dw_dp_bind() for bridge attachment, gating the IRQ and HPD
worker on bridge attach/detach.  It also switches the Rockchip glue driver
to clean up its drm_encoder explicitly in the component unbind callback.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index b31131c86900e..8248c6c0f6034 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> @@ -1827,17 +1827,24 @@ static int dw_dp_bridge_attach(struct drm_bridge =
*bridge,
>  	dp->aux.transfer =3D dw_dp_aux_transfer;
> =20
>  	ret =3D drm_dp_aux_register(&dp->aux);
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "Aux register failed: %d\n", ret);
> +		return ret;
> +	}
> =20
> -	return ret;
> +	enable_work(&dp->hpd_work);
> +	enable_irq(dp->irq);
> +
> +	return 0;
>  }

[Severity: Medium]
Can AUX or DDC transfers time out during drm_dp_aux_register() because
dp->irq is still disabled?

dp->irq is requested with IRQF_NO_AUTOEN in dw_dp_probe() and disabled in
dw_dp_bridge_detach().  drm_dp_aux_register() exposes the AUX devnode and
calls i2c_add_adapter(), which can trigger synchronous I2C client transfers
before enable_irq(dp->irq) runs.

Those transfers wait on dp->complete in dw_dp_aux_transfer(), which only
dw_dp_irq() signals, so they fail with -ETIMEDOUT.  Mirroring
dw_dp_bridge_detach() by calling enable_irq(dp->irq) before
drm_dp_aux_register() (with disable_irq() on error) avoids this.

> =20
>  static void dw_dp_bridge_detach(struct drm_bridge *bridge)
>  {
>  	struct dw_dp *dp =3D bridge_to_dp(bridge);
> =20
> +	disable_work_sync(&dp->hpd_work);
>  	drm_dp_aux_unregister(&dp->aux);
> +	disable_irq(dp->irq);
>  }

[Severity: Medium]
Can dw_dp_hpd_work() use-after-free bridge->base.state if it races with
bridge detachment?

drm_bridge_detach() calls drm_atomic_private_obj_fini(&bridge->base) before
bridge->funcs->detach(), freeing bridge->base.state without taking
connection_mutex or clearing obj->state.

Because dw_dp_link_retrain() checks dw_dp_needs_link_retrain() before
acquiring connection_mutex and does not re-check after taking it, a racing
work item can pass the check before shutdown and reach dw_dp_link_downgrade=
()
while drm_bridge_detach() is running:

CPU0 (unbind)                     CPU1 (hpd_work)
                                  dw_dp_link_retrain()
                                    dw_dp_needs_link_retrain() -> true
drm_atomic_helper_shutdown()
  ...
  dw_dp_bridge_atomic_disable()
                                    drm_modeset_lock(connection_mutex)
drm_bridge_detach()
  drm_atomic_private_obj_fini()
    kfree(bridge->base.state)
                                    dw_dp_link_train()
                                      dw_dp_link_downgrade()
                                        state =3D dw_dp_get_bridge_state()
                                        state->mode  <-- use-after-free
  dw_dp_bridge_detach()
    disable_work_sync(&dp->hpd_work)

Re-checking dw_dp_needs_link_retrain() after acquiring connection_mutex
would prevent the work item from entering dw_dp_link_train() after shutdown.

[ ... ]

> diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/=
rockchip/dw_dp-rockchip.c
> index 940acf2243462..f31c36640d91b 100644
> --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c

[ ... ]

> +static void dw_dp_rockchip_unbind(struct device *dev, struct device *mas=
ter,
> +				  void *data)
> +{
> +	struct rockchip_dw_dp *dp =3D dev_get_drvdata(dev);
> +
> +	drm_encoder_cleanup(&dp->encoder->encoder);
> +}

[Severity: High]
Can calling drm_encoder_cleanup() in dw_dp_rockchip_unbind() crash open
userspace DRM file descriptors while the connector is still alive?

rockchip_drm_unbind() calls drm_dev_unregister() rather than
drm_dev_unplug(), so open /dev/dri/cardX fds continue servicing ioctls after
component_unbind_all() while the drmm-managed drm_bridge_connector remains
registered and still points to &dp->encoder->encoder.

drm_encoder_cleanup() destroys encoder->bridge_chain_mutex and zeroes the
struct drm_encoder, leaving encoder->bridge_chain.next as NULL.

A subsequent DRM_IOCTL_MODE_GETCONNECTOR reaches
drm_bridge_connector_hpd_notify() -> drm_for_each_bridge_in_chain(), which
locks the destroyed mutex and gets a non-NULL container_of(NULL, ...) point=
er
from list_first_entry_or_null(), faulting in drm_bridge_get().

In addition, drm_encoder_cleanup() unlinks encoder->head from
mode_config.encoder_list without locking, racing with concurrent
DRM_IOCTL_MODE_GETRESOURCES and DRM_IOCTL_MODE_GETCONNECTOR calls.

The surviving drm_bridge_connector also retains its bridge_detect and
bridge_edid references to &dp->bridge, allowing it to call into hardware
that has already been detached, removed, or rebound to a new drm_device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D2
