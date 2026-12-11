Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1A5606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULX0Xagt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ACC010E7FA;
	Fri, 11 Dec 2026 02:30:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 092D410EDE5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:30:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B3B0144530;
 Fri, 11 Dec 2026 02:30:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8743A1F00A10;
 Fri, 11 Dec 2026 02:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796956252;
 bh=tsUq5x2LQ5cJUqLW2FrRHV00kvx+wmmi9ovlcF1yrjE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ULX0XagtDUNjXW5hc4fwi0sPW1xseajTnsumOE6zfLtnHSD6UuKVa5qIuqZzhgwrQ
 hXcVM7ZZiSa5014xtiHGay385dRn6hwsA3X/IVgFO2iBmH9Ss2vU3hN1TdooMsCbdd
 FbF0fka27h7yEWi08e7uZgnUwdFtfS2gvRnPzLncHVXoZcKUM89uDuEa5p9dar0w4T
 MyHdyTCtvye+p8gztRIdmYDbK/Zj6aNYcE8BjLg08CI+lOBBoAOyvEzAPH7Jk8zlGW
 GuBWx2drmA/J1Xa0h8zi9DSTnNIB0JP2QwfBox4q6/0jPEA7Xi+P+RZhYIHxsXgfx9
 ueaCFoyW5kaxw==
Message-ID: <sashiko-outbox-262381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/mediatek: dp: Order bridge detach before remove
 with a device link
To: "Hank Liou" <hank.liou@mediatek.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-mtk-dp-hpd-irq-v2-1-5c5ea04bd70c@mediatek.com>
References: <20261211-mtk-dp-hpd-irq-v2-1-5c5ea04bd70c@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:30:52 +0000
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
- [High] drm/mediatek: dp: device link misses detach before remove on
  dual-MMSYS SoCs
- [Medium] drm/mediatek: dp: probe race leaves device link stuck in
  DL_STATE_AVAILABLE
- [Medium] drm/mediatek: dp: attach vs unbind race adds link during
  DL_DEV_UNBINDING
- [Medium] drm/mediatek: dp: stale managed device link on
  mtk_dp_bridge_attach() error
--

commit b5548e5f9b0edfd627ed073492c439613e83824b
Author: Hank Liou <hank.liou@mediatek.com>

drm/mediatek: dp: Order bridge detach before remove with a device link

This commit adds a DL_FLAG_AUTOREMOVE_CONSUMER device link from the DRM
device to the DisplayPort device in mtk_dp_bridge_attach() so that bridge
detach runs before platform remove, and cancels debounce_timer in
mtk_dp_bridge_detach() after disabling the HPD IRQ.

> diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek=
/mtk_dp.c
> index 974c4fff6fd3b..7730d91869766 100644
> --- a/drivers/gpu/drm/mediatek/mtk_dp.c
> +++ b/drivers/gpu/drm/mediatek/mtk_dp.c
> @@ -2329,6 +2329,17 @@ static int mtk_dp_bridge_attach(struct drm_bridge =
*bridge,
>  		return ret;
>  	}
> =20
> +	/*
> +	 * The DRM device uses this bridge until drm_encoder_cleanup() calls
> +	 * .detach. Make it a consumer so it is always unbound before us and
> +	 * .detach runs before .remove.
> +	 */
> +	if (!device_link_add(bridge->dev->dev, mtk_dp->dev,
> +			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
> +		ret =3D -EINVAL;
> +		goto err_aux_register;
> +	}
> +
>  	ret =3D mtk_dp_poweron(mtk_dp);
>  	if (ret)
>  		goto err_aux_register;

[Severity: High]
Does linking only bridge->dev->dev guarantee that mtk_dp_bridge_detach()
runs before mtk_dp_remove() on MT8188 and MT8195?

Both SoCs configure two MMSYS devices (vdosys0 for edp_tx and vdosys1 for
dp_tx), while bridge->dev->dev points only to whichever mediatek-drm
device bound second as drm_master.  mtk_drm_kms_deinit() only calls
component_unbind_all(drm->dev, drm) for that single master device.

If vdosys0 is drm_master and dp_tx is unbound while a userspace client
holds /dev/dri/card* open, mtk_drm_unbind() never unbinds dp_intf1 and
drm_dev_put() does not drop drm->ref to zero.  mtk_dp_remove() then runs
with the HPD IRQ still enabled, leaving the debounce_timer race unfixed.

When userspace later closes the DRM fd, drm_mode_config_cleanup() runs
mtk_dp_bridge_detach() against the already removed mtk_dp device, causing
use-after-free accesses to regmap/MMIO, the freed IRQ, and phy_dev.

[Severity: Medium]
Can a concurrent mtk_dpi_probe() call mtk_dp_bridge_attach() while
mtk_dp->dev is still in DL_DEV_PROBING and leave the device link stuck in
DL_STATE_AVAILABLE?

mtk_drm_probe() returns 0 after component_master_add_with_match(), so
bridge->dev->dev is already DL_DEV_DRIVER_BOUND.  In mtk_dp_probe(),
devm_drm_bridge_add() publishes the bridge before pm_runtime_get_sync()
and before driver_bound() runs:

CPU0 (mtk_dp_probe)               CPU1 (mtk_dpi_probe)
devm_drm_bridge_add()
pm_runtime_get_sync()
                                  mtk_drm_bind()
                                    ...
                                      mtk_dp_bridge_attach()
                                        device_link_add()
                                          -> DL_STATE_DORMANT
driver_bound(mtk_dp->dev)
  -> DL_STATE_AVAILABLE           <-- stuck; consumer already bound

Because bridge->dev->dev is already bound, the link never reaches
DL_STATE_ACTIVE.  A later mtk_dp unbind then skips unbinding the consumer,
runs mtk_dp_remove() without .detach, and hits a WARN_ON() in
device_links_driver_cleanup().

[Severity: Medium]
What happens if mtk_dp_bridge_attach() races with an unbind of mtk_dp?

mtk_dp_bridge_attach() runs under component_mutex without holding
device_lock(mtk_dp->dev), while __device_release_driver() does not hold
component_mutex:

CPU0 (mtk_dp_bridge_attach)       CPU1 (__device_release_driver)
                                  device_links_busy(mtk_dp->dev)
                                    -> DL_DEV_UNBINDING
device_link_add()
  -> DL_STATE_SUPPLIER_UNBIND
  returns non-NULL
mtk_dp_poweron()                  mtk_dp_remove()  <-- concurrent teardown
enable_irq()                      device_links_driver_cleanup()
                                    WARN_ON(...)

Because device_link_add() still returns non-NULL when the supplier is in
DL_DEV_UNBINDING, mtk_dp_bridge_attach() powers on the PHY and enables the
HPD IRQ concurrently with mtk_dp_remove() and devres teardown, causing
use-after-free and triggering a WARN_ON() in device_links_driver_cleanup().

[Severity: Medium]
Does a failure in mtk_dp_poweron() or attaching mtk_dp->next_bridge leave
a stale DL_STATE_ACTIVE device link behind?

When mtk_drm_bind() runs from a sub-component's component_add(), both
bridge->dev->dev and mtk_dp->dev are already DL_DEV_DRIVER_BOUND, so the
link starts in DL_STATE_ACTIVE.  If mtk_dp_bridge_attach() fails, only
the sub-component probe fails while bridge->dev->dev stays bound.

__device_links_no_driver() never runs to drop the managed link, so a later
unbind of mtk_dp spuriously unbinds mediatek-drm even though attachment
failed.

Moving device_link_add() after mtk_dp_poweron() and next_bridge attachment
avoids this on attach errors, though a later mtk_drm_kms_init() failure
has the same issue unless link lifetime is tied to component bind/unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mtk-dp-hpd=
-irq-v2-1-5c5ea04bd70c@mediatek.com?part=3D1
