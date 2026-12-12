Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A539F606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQWX/2jg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1501510E619;
	Sat, 12 Dec 2026 18:48:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 469D910E619
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:48:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6440661815;
 Sat, 12 Dec 2026 18:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1AD91F01562;
 Sat, 12 Dec 2026 18:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101296;
 bh=59Lm0vHz84KeoKbu1pctrHr56WNUUS4g4nmGBv9vn1I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KQWX/2jgRIpJ0oJlFdg6UZrvf8G9h1rhvBumaFAkoG8wMJmz6o9pzbocmfMxVsgzO
 4OwXpcZi8ru7onQ5peIo6+rrOJgbZIMAD41Cs5+7OZkG4L9jWXRye+HPXnlvghnbeb
 tyIsuXBZ6F1jl1c17/caDTA9uVaktzUWkDa74vVnKNbuozlNn3kshejTG8Z3hczIWS
 WrRb4ZvOlL2JuiIIPJpvTYDwnMDQ3XKc/p8UJueWtHQDyR6yKhfkCm6F/uhP9z9ACd
 eWQHQXJlutGsvD4VUPX0uWJnKMQyIO2N6doN0ARSE/TABOky+ZOQAl8dN9JnCmTReN
 97qXaP/EKniGg==
Message-ID: <sashiko-outbox-265918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 12/23] drm/bridge: synopsys: dw-dp: Support software
 triggered OOB HPD
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-12-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-12-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:48:15 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/bridge: dw-dp: dw_dp_bridge_attach() enables IRQ before
  hpd_sw_sel()
- [Medium] drm/bridge: dw-dp: 200ms poll in dw_dp_bridge_oob_notify()
  stalls TCPM/DRM
- [Medium] drm/bridge: dw-dp: OOB HPD self-triggers controller HPD IRQ
  and reprobe
- [Low] drm/bridge: dw-dp: commit message conflicts with DW_DP_CCTL
  FORCE_HPD
- [Low] drm/bridge: dw-dp: dw_dp_bridge_detach() leaves SW HPD mux and
  level set
- [Low] drm/bridge: dw-dp: missing API docs and misleading param in
  dw_dp_plat_data
--

commit 7e7e11052b18cc2203e88caac0a84788acc64ff0
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Support software triggered OOB HPD

This commit adds USB-C DisplayPort AltMode out-of-band HPD support to the
DesignWare DP bridge driver using platform-provided HPD mux callbacks and a
bridge oob_notify() handler.

> Add support for USB-C DP AltMode out-of-band hotplug handling. The
> handling itself is implemented in the platform specific driver as the
> registers to force HPD state are not part of the Designware DisplayPort
> IP itself.

[Severity: Low]
Is this accurate given that DW_DP_CCTL in dw-dp.c already defines a
FORCE_HPD bit?  If FORCE_HPD is unsuitable for USB-C OOB HPD (for example,
if it cannot mask a floating physical pin or force HPD low), the commit
message should explain that limitation instead.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index 7d4bd9ef5d099..a8373782e338e 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c

[ ... ]

> @@ -1902,6 +1915,13 @@ static int dw_dp_bridge_attach(struct drm_bridge *=
bridge,
>  		goto err_disable;
>  	}
> =20
> +	if (dw_dp_is_routed_to_usb_c(encoder)) {
> +		dev_dbg(dev, "USB-C mode\n");
> +
> +		if (dp->plat_data.hpd_sw_sel)
> +			dp->plat_data.hpd_sw_sel(dp->plat_data.data, 1);
> +	}
> +
>  	return 0;

[Severity: Medium]
Can enabling dp->hpd_work and dp->irq earlier in dw_dp_bridge_attach()
before switching the HPD mux with hpd_sw_sel() fire spurious HPD
interrupts?

dw_dp_hpd_init() unmasks controller HPD interrupts during probe while the
mux is still on the physical pin, and dw_dp_bridge_attach() does not clear
pending DW_DP_HPD_STATUS bits.  On USB-C boards with a floating HPD pin,
this can trigger dw_dp_hpd_work() before connector setup finishes.

In addition, switching to software HPD without first calling
hpd_sw_cfg(..., false) can latch DW_DP_HPD_STATE_PLUG if firmware or kexec
left the register asserted, causing repeated failed AUX probes.

Commit "drm/bridge: synopsys: dw-dp: Add Runtime PM support" later
initializes hpd_sw_cfg() in runtime resume, though enable_work() and
enable_irq() still run before hpd_sw_sel().

[ ... ]

> @@ -1921,6 +1941,33 @@ static void dw_dp_bridge_detach(struct drm_bridge =
*bridge)
>  	disable_irq(dp->irq);
>  }

[Severity: Low]
Should dw_dp_bridge_detach() reset hpd_sw_cfg and hpd_sw_sel back to false?

On teardown or error unwind (such as drm_bridge_connector_init() failing in
dw_dp_rockchip_bind()), leaving the software HPD mux and forced level
asserted keeps stale HPD state latched in hardware.

Because drm_encoder_cleanup() empties encoder->bridge_chain before calling
drm_bridge_detach(), detach cannot query dw_dp_is_routed_to_usb_c() and
needs to track the USB-C software HPD state or clear both callbacks.

> +static void dw_dp_bridge_oob_notify(struct drm_bridge *bridge,
> +				    struct drm_connector *connector,
> +				    enum drm_connector_status status)
> +{
> +	bool hpd_high =3D status !=3D connector_status_disconnected;
> +	struct dw_dp *dp =3D bridge_to_dp(bridge);
> +	u32 value;
> +	int ret;
> +
> +	if (!dp->plat_data.hpd_sw_cfg) {
> +		dev_err_once(dp->dev, "Missing platform handler for OOB HPD handling\n=
");
> +		return;
> +	}
> +
> +	dev_dbg(dp->dev, "Force HPD connected=3D%s\n", str_yes_no(hpd_high));
> +	dp->plat_data.hpd_sw_cfg(dp->plat_data.data, hpd_high);

[Severity: Medium]
Won't toggling hpd_sw_cfg() while controller HPD interrupts remain enabled
self-trigger dw_dp_irq() and dw_dp_hpd_work() on every OOB hotplug event?

dw_dp_hpd_init() enables HPD_PLUG_EN and HPD_UNPLUG_EN at probe and after
every dw_dp_reset().  During USB-C DP AltMode bring-up,
dp_altmode_configured() sends the OOB hotplug notification before calling
dp_altmode_notify() to switch the Type-C mux out of TYPEC_STATE_SAFE:

TCPM port->wq                     kworker
dp_altmode_configured()
  /* mux in TYPEC_STATE_SAFE */
  drm_connector_oob_hotplug_event()
    dw_dp_bridge_oob_notify()
      hpd_sw_cfg(..., true)
      /* HPD IRQ schedules hpd_work */
                                  dw_dp_hpd_work()
                                    drm_helper_hpd_irq_event()
                                      dw_dp_bridge_detect() <-- SAFE state
  dp_altmode_notify()
    /* switches mux to DP lanes */

In phy-rockchip-usbdp.c, TYPEC_STATE_SAFE falls back to 2 lanes instead of
4, so the premature dw_dp_hpd_detect_link() can record the wrong lane count
or fail AUX and overwrite connector->status back to disconnected.

The self-triggered dw_dp_hpd_work() also redundantly reprobes all
DRM_CONNECTOR_POLL_HPD connectors via drm_helper_hpd_irq_event(), even
though drm_bridge_connector_handle_hpd() already handles the OOB event.
Masking HPD plug/unplug IRQs in attach and dw_dp_hpd_init() avoids this.

> +	/* Wait for controller HPD debounce */
> +	ret =3D regmap_read_poll_timeout(dp->regmap, DW_DP_HPD_STATUS, value,
> +				       (FIELD_GET(HPD_STATE, value) =3D=3D
> +					DW_DP_HPD_STATE_PLUG) =3D=3D hpd_high,
> +				       1000, 200000);
> +	if (ret)
> +		dev_warn(dp->dev, "timeout waiting for HPD %s\n",
> +			 hpd_high ? "plug" : "unplug");
> +}

[Severity: Medium]
Can polling for up to 200ms inside dw_dp_bridge_oob_notify() stall USB PD
protocol handling and concurrent bridge-chain operations?

drm_connector_oob_hotplug_event() is called synchronously from
tcpm_pd_rx_handler() -> tcpm_pd_svdm() on TCPM's single-threaded port->wq
kthread worker.  Sleeping for controller HPD debounce or up to 200ms on
timeout exceeds PD_T_SENDER_RESPONSE (24-30ms in spec, 60ms relaxed), which
can cause missed USB PD responses and spurious Hard Resets.

drm_bridge_connector_oob_hotplug_event() also invokes oob_notify() inside
drm_for_each_bridge_in_chain(), holding encoder->bridge_chain_mutex across
the poll and blocking other bridge-chain operations on that encoder.

> diff --git a/include/drm/bridge/dw_dp.h b/include/drm/bridge/dw_dp.h
> index 20391ce8561af..07ef7346a90df 100644
> --- a/include/drm/bridge/dw_dp.h
> +++ b/include/drm/bridge/dw_dp.h
> @@ -21,6 +21,9 @@ enum {
>  struct dw_dp_plat_data {
>  	u32 max_link_rate;
>  	u8 pixel_mode;
> +	void *data;
> +	void (*hpd_sw_sel)(void *data, bool hpd);
> +	void (*hpd_sw_cfg)(void *data, bool hpd);
>  };

[Severity: Low]
Should these new public fields in struct dw_dp_plat_data document their
locking and lifetime expectations?

hpd_sw_cfg() is called from dw_dp_bridge_oob_notify() with
encoder->bridge_chain_mutex held (and later in the series both callbacks
are called from runtime resume), while dp->plat_data.data is stored as a
raw pointer whose target must outlive bridge detach and runtime PM
teardown.

Also, hpd_sw_sel() names its boolean parameter hpd just like hpd_sw_cfg(),
even though it selects software-triggered vs hardware-pin HPD muxing
rather than the HPD line level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D12
