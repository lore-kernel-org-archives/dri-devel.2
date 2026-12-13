Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D93606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 06:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=OucyUz1I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B58510E06E;
	Sun, 13 Dec 2026 06:21:18 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93C1010E06E
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:21:11 +0000 (UTC)
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp
 [123.225.39.221])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 66D2D229;
 Sun, 13 Dec 2026 07:18:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797142703;
 bh=m8hKTHEYk0J85kIvVc2qx6nFb5Otqq+46aw0yDI5opc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=OucyUz1IlGzYUGmBjL+DWn68IAGbSq1YnHhx8iJk94BNA2FEEvsk/pgbJ68eNzKQh
 Vyj3phne5lfeKUXxO+3wu5AhkMFgrZCyz5Y3NF7IcXTsLSTcl/3OVr4HKUnxfhOzNn
 MyINFAy8ijEvSby8LSyTZXQpNA7utpB+bRxMPuvA=
Date: Sun, 13 Dec 2026 15:21:05 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
 Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Alexey Charkov <alchark@flipper.net>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 kernel@collabora.com, linux-arm-kernel@lists.infradead.org,
 Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH v12 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
Message-ID: <20261213062105.GE2111496@killaraus.ideasonboard.com>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-14-d42d3dc5bdd4@collabora.com>
 <20261122152148.GC2881876@killaraus.ideasonboard.com>
 <ax2LoOcb78ToHyfo@saturn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ax2LoOcb78ToHyfo@saturn>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On Sat, Dec 12, 2026 at 07:14:50PM +0100, Sebastian Reichel wrote:
> On Sun, Nov 22, 2026 at 05:21:48PM +0200, Laurent Pinchart wrote:
> > On Sat, Nov 14, 2026 at 06:00:47AM +0100, Sebastian Reichel wrote:
> > > Add runtime PM stubs to the Synopsys DesignWare DisplayPort bridge
> > > driver. Support is not enabled automatically and must be hooked up
> > > in the platform specific glue code.
> > > 
> > > The early bits of the dw_dp_probe function are split into a new
> > > function called dw_dp_alloc, so that the platform driver can assign
> > > it before running dw_dp_probe. This is necessary because the runtime
> > > PM resume/suspend events land at the platform driver and must be
> > > forwarded to the helper once runtime PM is enabled in the middle
> > > of the probe function.
> > > 
> > > Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
> > > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > > ---
> > >  drivers/gpu/drm/bridge/synopsys/dw-dp.c   | 207 +++++++++++++++++++++++++-----
> > >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c |   8 +-
> > >  include/drm/bridge/dw_dp.h                |   7 +-
> > >  3 files changed, 187 insertions(+), 35 deletions(-)
> > > 
> > > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > > index b4eed4d0a520..4d61ca8f0174 100644
> > > --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > > +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> > > @@ -329,6 +329,9 @@ struct dw_dp {
> > >  	struct dw_dp_plat_data plat_data;
> > >  	struct drm_bridge *next_bridge;
> > >  	u8 pixel_mode;
> > > +	bool usbc_mode;
> > > +	bool usbc_hpd;
> > > +	bool pm_active;
> > >  
> > >  	DECLARE_BITMAP(sdp_reg_bank, SDP_REG_BANK_SIZE);
> > >  };
> > > @@ -1466,6 +1469,11 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
> > >  	if (WARN_ON(msg->size > 16))
> > >  		return -E2BIG;
> > >  
> > > +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
> > > +	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > >  	reinit_completion(&dp->complete);
> > >  
> > >  	switch (msg->request & ~DP_AUX_I2C_MOT) {
> > > @@ -1681,6 +1689,13 @@ static void dw_dp_bridge_atomic_enable(struct drm_bridge *bridge,
> > >  	struct drm_connector_state *conn_state;
> > >  	int ret;
> > >  
> > > +	ret = pm_runtime_get_active(dp->dev, RPM_TRANSPARENT);
> > 
> > What's wrong with the usual pm_runtime_resume_and_get() (which
> > does not set RPM_TRANSPARENT)?
> 
> I wrote the bridge layer in a way that it works with or without
> runtime PM support.

Is it worth the complexity ? Do you expect a need to run this driver on
!CONFIG_PM platforms ?

> It is only enabled when the platform sets
> plat_data.autosuspend_delay. The RPM_TRANSPARENT means that the
> call succeeds when RPM is not enabled instead of failing with
> -EACCESS.
> 
> Note that the helpers like PM_RUNTIME_ACQUIRE_AUTOSUSPEND do
> the same. So RPM_TRANSPARENT is used throughout the driver and
> not just here.
> 
> > The pm_active logic seems overly complicated. Runtime PM is
> > reference-counted, if you need more than get/put, please explain
> > why.
> 
> The complexity is due to atomic_enable being void and me not simply
> ignoring the failed state and running into SErrors as a follow-up.

Have you encountered that ?

If .atomic_enable() being void causes complexity across drivers, then a
core change would be a better solution.

> See also Dmitry Baryshkov's talk at LPC:
> 
> https://www.youtube.com/watch?v=5Ell3CpdCr4
> 
> > > +	if (ret) {
> > > +		dev_err(dp->dev, "runtime PM failure\n");
> > > +		return;
> > > +	}
> > > +	dp->pm_active = true;
> > > +
> 
> [...]
> 
> > > @@ -2208,39 +2283,67 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
> > >  	dp->rstc = devm_reset_control_get(dev, NULL);
> > >  	if (IS_ERR(dp->rstc)) {
> > >  		dev_err_probe(dev, PTR_ERR(dp->rstc), "failed to get reset control\n");
> > > -		return ERR_CAST(dp->rstc);
> > > +		return PTR_ERR(dp->rstc);
> > >  	}
> > >  
> > >  	dp->irq = platform_get_irq(pdev, 0);
> > >  	if (dp->irq < 0)
> > > -		return ERR_PTR(dp->irq);
> > > +		return dp->irq;
> > >  
> > >  	ret = devm_request_threaded_irq(dev, dp->irq, NULL, dw_dp_irq,
> > >  					IRQF_ONESHOT | IRQF_NO_AUTOEN, dev_name(dev), dp);
> > >  	if (ret)
> > > -		return ERR_PTR(ret);
> > > +		return ret;
> > > +
> > > +	/*
> > > +	 * Disable IRQ a second time; this ensures the interrupt is only
> > > +	 * enabled when the bridge is attached AND runtime PM is enabled.
> > 
> > I's quite unusual to disable interrupts manually when runtime-suspending
> > a device. Please explain why this is needed.
> 
> It ensures there are no issues with spurious interrupts. Running the
> interrupt handler while the device is runtime suspended is a safe
> way into an SError. FWIW I don't expect any spurious interrupts to
> arrive, but it's also not very expensive to handle it in an
> always-safe manner.

Please document that somewhere then.

> > > +	 * Also register a devm action to restore the correct balance during
> > > +	 * device removal.
> > > +	 */
> > > +	disable_irq(dp->irq);

-- 
Regards,

Laurent Pinchart
