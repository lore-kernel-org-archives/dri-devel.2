Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB6B606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=gWkwRg4o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A5C610E0A4;
	Tue,  8 Dec 2026 06:18:25 +0000 (UTC)
Received: from mail-m12868.netease.com (mail-m12868.netease.com
 [103.209.128.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10B6810EAB1
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 06:18:18 +0000 (UTC)
Received: from [127.0.0.1] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 701c78467;
 Tue, 8 Dec 2026 14:18:15 +0800 (GMT+08:00)
Message-ID: <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com>
Date: Tue, 8 Dec 2026 14:18:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>, Tim Surber <me@timsurber.de>,
 dri-devel@lists.freedesktop.org, sashiko-reviews@lists.linux.dev
References: <20261207213828.842285-1-me@timsurber.de>
 <sashiko-outbox-255253@kernel.org>
 <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2544d806b03a7kunm556def7f5ace4c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQkJCVh0dT0xJGh9KHx0eQlYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
 b=gWkwRg4odUQyGRAEghckbaWf1MsVmxIRkrBbrkwqQ6GUsWfWBc6OAJ+E9Z6HPHnfbpFOagPpCAB2zqAUcqEvD9bcRKzFR3LICBlYLG3rYs0ZUmqj198fNgXN9DLpDnDCiBtaKqXeaLQGxvKYZiNc+7du4fS3SJlVxwPUA9Y2+DM=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=ZanfjZPxNhve7oNz6AKyRH90VJP+R9V/F3ShFx64NUw=;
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/8/2026 11:25 AM, Chen-Yu Tsai wrote:
> On Tue, Dec 8, 2026 at 7:12 AM <sashiko-bot@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TLB
>>   zaps
>> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resetting
>>   AXI master
>> --
>>
>> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
>> Author: Tim Surber <me@timsurber.de>
>>
>> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
>>
>> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_device()
>> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
>>
>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>> index 76d151b8bc52b..539181570127f 100644
>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>> @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
>>>
>>>  static void vop2_disable(struct vop2 *vop2)
>>>  {
>>> -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>> -
>>>       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>>
>>> +     /* Resetting with the IOMMU still attached can hang the SoC */
>>> +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>
>> [Severity: High]
>> Does detaching from private->domain still leave the IOMMU active during the
>> AXI reset for PRIME buffers?
> 
> So I think the bigger questions are:
> 
> - Does the AXI reset also reset the IOMMU?

Yes, it will.

> 
> - Do we need to keep the dynamic IOMMU attach/detach for vop2?
> 
> AFAIK the dynamic attach and detach was added at the time for vop because
> the IOMMUs lacked control of the shared clocks (and power domains). That
> is not true for vop2, so perhaps we could just drop the code around it?
> 

Could you please provide more background information?

> And all the IOMMU clocks for vop platforms missing were added in v4.18 in
> 2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
> helpers in the Rockchip DRM driver very complicated if not impractical.
> 

Could you be more specific? Does this imply that the private domain
should be removed?

> 
> Thanks
> ChenYu
> 
>> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2->dev
>> to group->default_domain via __iommu_group_set_core_domain().  Because
>> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
>> vop_mmu to group->default_domain and calls rk_iommu_enable().
>>
>> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop2->dev,
>> so PRIME dma-buf import and teardown map and unmap on group->default_domain
>> without holding vop2->vop2_lock:
>>
>> CPU0                             CPU1
>> vop2_disable()
>>   rockchip_drm_dma_detach_device()
>>     iommu_detach_device()
>>       rk_iommu_attach_device()
>>         rk_iommu_enable()
>>   vop2_reset_assert_deassert()
>>     reset_control_assert()
>>                                  rockchip_gem_free_object()
>>                                    drm_prime_gem_destroy()
>>                                      dma_unmap_sgtable()
>>                                        rk_iommu_zap_iova()  <-- SoC hang
>>     reset_control_deassert()
>>
>> When a compositor frees PRIME-imported buffers while the display is
>> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
>> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
>> The new comment saying the IOMMU is detached is also inaccurate on ARM64.
>>
>> [Severity: Medium]
>> Can detaching the IOMMU before asserting axi_rst expose untranslated DMA
>> reads if standby times out?
>>
>> If wait_for_completion_timeout() on vp->dsp_hold_completion times out in
>> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which commit
>> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness")
>> used axi_rst to recover from), vop2_disable() still runs with aclk enabled.
>>
>> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignores
>> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases stall
>> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
>> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
>>
>> --
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261207213828.842285-1-me@timsurber.de?part=1
> 

-- 
Best, 
Chaoyi
