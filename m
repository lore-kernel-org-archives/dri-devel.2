Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F970606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=PhhHcL28
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0A0010E008;
	Tue, 15 Dec 2026 02:39:03 +0000 (UTC)
Received: from mail-m9359.xmail.ntesmail.com (mail-m9359.xmail.ntesmail.com
 [103.126.93.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A6D910E1CB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:38:57 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70ede4f7e;
 Tue, 15 Dec 2026 10:38:52 +0800 (GMT+08:00)
Message-ID: <2516cbcc-704f-4a18-9787-ae5a38082a8a@rock-chips.com>
Date: Tue, 15 Dec 2026 10:38:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Andrzej Hajda <andrzej.hajda@intel.com>, kernel@collabora.com,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Igor Paunovic <royalnet026@gmail.com>, Andy Yan <andyshrk@163.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 linux-rockchip@lists.infradead.org, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Jonas Karlman <jonas@kwiboo.se>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Alexey Charkov <alchark@flipper.net>,
 Damon Ding <damon.ding@rock-chips.com>,
 linux-arm-kernel@lists.infradead.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-14-d42d3dc5bdd4@collabora.com>
 <20261122152148.GC2881876@killaraus.ideasonboard.com>
 <ax2LoOcb78ToHyfo@saturn>
 <20261213062105.GE2111496@killaraus.ideasonboard.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261213062105.GE2111496@killaraus.ideasonboard.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa277912dd803a7kunmbfd290b67983cf
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUgaVhhKQkNLHxgeH0gZGFYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=PhhHcL28LjZxsjrlOEEzaVG78UTcK5dshig1olUAnrj3OYBtv+Ip2yc+4xHKiX2qz6jtDqpuNi+yfkpwZ0RqA2QWh5KPMXw5oxaqZEkPD5Fqi/ezMFN73TEeVrv86kWdePzvBgCM4k+wNa9U6dt+yEQlB7TDuVkGPQKFJX4N9tA=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=0M5yR+BR/zioHAWLG74jDkuUoYMIyWVlmMsf99KJPak=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/13/2026 2:21 PM, Laurent Pinchart wrote:
> Hi Sebastian,
> 
> On Sat, Dec 12, 2026 at 07:14:50PM +0100, Sebastian Reichel wrote:
>> On Sun, Nov 22, 2026 at 05:21:48PM +0200, Laurent Pinchart wrote:
>>> On Sat, Nov 14, 2026 at 06:00:47AM +0100, Sebastian Reichel wrote:
>>>> Add runtime PM stubs to the Synopsys DesignWare DisplayPort bridge
>>>> driver. Support is not enabled automatically and must be hooked up
>>>> in the platform specific glue code.
>>>>
>>>> The early bits of the dw_dp_probe function are split into a new
>>>> function called dw_dp_alloc, so that the platform driver can assign
>>>> it before running dw_dp_probe. This is necessary because the runtime
>>>> PM resume/suspend events land at the platform driver and must be
>>>> forwarded to the helper once runtime PM is enabled in the middle
>>>> of the probe function.
>>>>
>>>> Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
>>>> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>>>> ---
>>>>  drivers/gpu/drm/bridge/synopsys/dw-dp.c   | 207 +++++++++++++++++++++++++-----
>>>>  drivers/gpu/drm/rockchip/dw_dp-rockchip.c |   8 +-
>>>>  include/drm/bridge/dw_dp.h                |   7 +-
>>>>  3 files changed, 187 insertions(+), 35 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
>>>> index b4eed4d0a520..4d61ca8f0174 100644
>>>> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
>>>> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
>>>> @@ -329,6 +329,9 @@ struct dw_dp {
>>>>  	struct dw_dp_plat_data plat_data;
>>>>  	struct drm_bridge *next_bridge;
>>>>  	u8 pixel_mode;
>>>> +	bool usbc_mode;
>>>> +	bool usbc_hpd;
>>>> +	bool pm_active;
>>>>  
>>>>  	DECLARE_BITMAP(sdp_reg_bank, SDP_REG_BANK_SIZE);
>>>>  };
>>>> @@ -1466,6 +1469,11 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
>>>>  	if (WARN_ON(msg->size > 16))
>>>>  		return -E2BIG;
>>>>  
>>>> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
>>>> +	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
>>>> +	if (ret)
>>>> +		return ret;
>>>> +
>>>>  	reinit_completion(&dp->complete);
>>>>  
>>>>  	switch (msg->request & ~DP_AUX_I2C_MOT) {
>>>> @@ -1681,6 +1689,13 @@ static void dw_dp_bridge_atomic_enable(struct drm_bridge *bridge,
>>>>  	struct drm_connector_state *conn_state;
>>>>  	int ret;
>>>>  
>>>> +	ret = pm_runtime_get_active(dp->dev, RPM_TRANSPARENT);
>>>
>>> What's wrong with the usual pm_runtime_resume_and_get() (which
>>> does not set RPM_TRANSPARENT)?
>>
>> I wrote the bridge layer in a way that it works with or without
>> runtime PM support.
> 
> Is it worth the complexity ? Do you expect a need to run this driver on
> !CONFIG_PM platforms ?
> 
>> It is only enabled when the platform sets
>> plat_data.autosuspend_delay. The RPM_TRANSPARENT means that the
>> call succeeds when RPM is not enabled instead of failing with
>> -EACCESS.
>>
>> Note that the helpers like PM_RUNTIME_ACQUIRE_AUTOSUSPEND do
>> the same. So RPM_TRANSPARENT is used throughout the driver and
>> not just here.
>>
>>> The pm_active logic seems overly complicated. Runtime PM is
>>> reference-counted, if you need more than get/put, please explain
>>> why.
>>
>> The complexity is due to atomic_enable being void and me not simply
>> ignoring the failed state and running into SErrors as a follow-up.
> 
> Have you encountered that ?
> 
> If .atomic_enable() being void causes complexity across drivers, then a
> core change would be a better solution.
> 
>> See also Dmitry Baryshkov's talk at LPC:
>>
>> https://www.youtube.com/watch?v=5Ell3CpdCr4
>>

I just watched this talk, and it seems people want to add some
new hooks, like atomic_pre_enable/atomic_pre_commit to achieve
state rollback. I guess Dmitry will try to add them in msm first?

But this obviously needs more discussion. I think it's too big if
this series includes this. Maybe we can use these methods first
and migrate once the state rollback mechanism is ready?

>>>> +	if (ret) {
>>>> +		dev_err(dp->dev, "runtime PM failure\n");
>>>> +		return;
>>>> +	}
>>>> +	dp->pm_active = true;
>>>> +
>>
>> [...]
>>
>>>> @@ -2208,39 +2283,67 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
>>>>  	dp->rstc = devm_reset_control_get(dev, NULL);
>>>>  	if (IS_ERR(dp->rstc)) {
>>>>  		dev_err_probe(dev, PTR_ERR(dp->rstc), "failed to get reset control\n");
>>>> -		return ERR_CAST(dp->rstc);
>>>> +		return PTR_ERR(dp->rstc);
>>>>  	}
>>>>  
>>>>  	dp->irq = platform_get_irq(pdev, 0);
>>>>  	if (dp->irq < 0)
>>>> -		return ERR_PTR(dp->irq);
>>>> +		return dp->irq;
>>>>  
>>>>  	ret = devm_request_threaded_irq(dev, dp->irq, NULL, dw_dp_irq,
>>>>  					IRQF_ONESHOT | IRQF_NO_AUTOEN, dev_name(dev), dp);
>>>>  	if (ret)
>>>> -		return ERR_PTR(ret);
>>>> +		return ret;
>>>> +
>>>> +	/*
>>>> +	 * Disable IRQ a second time; this ensures the interrupt is only
>>>> +	 * enabled when the bridge is attached AND runtime PM is enabled.
>>>
>>> I's quite unusual to disable interrupts manually when runtime-suspending
>>> a device. Please explain why this is needed.
>>
>> It ensures there are no issues with spurious interrupts. Running the
>> interrupt handler while the device is runtime suspended is a safe
>> way into an SError. FWIW I don't expect any spurious interrupts to
>> arrive, but it's also not very expensive to handle it in an
>> always-safe manner.
> 
> Please document that somewhere then.
> 
>>>> +	 * Also register a devm action to restore the correct balance during
>>>> +	 * device removal.
>>>> +	 */
>>>> +	disable_irq(dp->irq);
> 

-- 
Best, 
Chaoyi
