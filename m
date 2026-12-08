Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F5F606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=KRhHgiJA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 665C110F922;
	Tue,  8 Dec 2026 10:28:20 +0000 (UTC)
Received: from mail-m83196.xmail.ntesmail.com (mail-m83196.xmail.ntesmail.com
 [156.224.83.196])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71F5E10F922
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:28:14 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702719fc2;
 Tue, 8 Dec 2026 18:28:10 +0800 (GMT+08:00)
Message-ID: <a1598f9b-ed0b-4817-abaf-b5a75b12c4a4@rock-chips.com>
Date: Tue, 8 Dec 2026 18:28:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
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
 <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com>
 <CAGXv+5EkgKrm405e=h7h3MM50B4LY3KYLM_t0W2awBfikM4cPQ@mail.gmail.com>
 <403385d4-317e-45ac-b785-9799845b4ba4@rock-chips.com>
 <CAGXv+5FnL8HXNSmUSws6Lzzy0nMV8kj2Vs3yZ3EAh=ScmizCuQ@mail.gmail.com>
 <ce6277c7-4fca-4ce9-b768-9873fbdcf6f9@rock-chips.com>
Content-Language: en-US
In-Reply-To: <ce6277c7-4fca-4ce9-b768-9873fbdcf6f9@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25532522003a7kunma0b16e225f05cc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUgZVh9OQx1NTB5IHU9JTFYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=KRhHgiJAuVt0U1pt0b/AM93h5H6FKh0sHjszmGH3tTnFeo8NyxcI/Zynj9qknBUvPcQCyiMJlQPB3IZHDEzOopU4MRkelBsyEV39IKE+wVGPl1TC9POkm7UbKwQEyPPyHFZFTgPU75FTSh5LCERcjhd0pADycRgg0SPCY6obPNQ=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=/i/F0NypD1h3YOD9eGqOOuS8oNl1NRs/aiMvJny75x4=;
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

On 12/8/2026 3:31 PM, Chaoyi Chen wrote:
> On 12/8/2026 3:19 PM, Chen-Yu Tsai wrote:
>> Hi,
>>
>> On Tue, Dec 8, 2026 at 3:54 PM Chaoyi Chen <chaoyi.chen@rock-chips.com> wrote:
>>>
>>> Hi Chen-Yu,
>>>
>>> On 12/8/2026 2:41 PM, Chen-Yu Tsai wrote:
>>>> On Tue, Dec 8, 2026 at 3:18 PM Chaoyi Chen <chaoyi.chen@rock-chips.com> wrote:
>>>>>
>>>>> Hi,
>>>>>
>>>>> On 12/8/2026 11:25 AM, Chen-Yu Tsai wrote:
>>>>>> On Tue, Dec 8, 2026 at 7:12 AM <sashiko-bot@kernel.org> wrote:
>>>>>>>
>>>>>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>>>>>> issues to consider:
>>>>>>> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TLB
>>>>>>>   zaps
>>>>>>> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resetting
>>>>>>>   AXI master
>>>>>>> --
>>>>>>>
>>>>>>> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
>>>>>>> Author: Tim Surber <me@timsurber.de>
>>>>>>>
>>>>>>> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
>>>>>>>
>>>>>>> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_device()
>>>>>>> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
>>>>>>>
>>>>>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>>>>> index 76d151b8bc52b..539181570127f 100644
>>>>>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>>>>>>>> @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
>>>>>>>>
>>>>>>>>  static void vop2_disable(struct vop2 *vop2)
>>>>>>>>  {
>>>>>>>> -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>>>>>>> -
>>>>>>>>       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>>>>>>>
>>>>>>>> +     /* Resetting with the IOMMU still attached can hang the SoC */
>>>>>>>> +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>>>>>>
>>>>>>> [Severity: High]
>>>>>>> Does detaching from private->domain still leave the IOMMU active during the
>>>>>>> AXI reset for PRIME buffers?
>>>>>>
>>>>>> So I think the bigger questions are:
>>>>>>
>>>>>> - Does the AXI reset also reset the IOMMU?
>>>>>
>>>>> Yes, it will.
>>>>
>>>> Bummer.
>>>>
>>>>>>
>>>>>> - Do we need to keep the dynamic IOMMU attach/detach for vop2?
>>>>>>
>>>>>> AFAIK the dynamic attach and detach was added at the time for vop because
>>>>>> the IOMMUs lacked control of the shared clocks (and power domains). That
>>>>>> is not true for vop2, so perhaps we could just drop the code around it?
>>>>>>
>>>>>
>>>>> Could you please provide more background information?
>>>>
>>>> My understanding is that when VOP MMU was added initially on RK3288 in
>>>> v3.19, it lacked associated clocks. The clocks were later added in v4.18.
>>>> Meanwhile, the VOP driver was added in v3.19 and DT enabled in v4.0.
>>>>
>>>> For the IOMMU to work correctly its clocks need to be enabled for any
>>>> IOMMU maintenance operations. There is also a large comment above
>>>> rockchip_drm_dma_attach_device() in vop_enable():
>>>>
>>>> /*
>>>>  * Slave iommu shares power, irq and clock with vop.  It was associated
>>>>  * automatically with this master device via common driver code.
>>>>  * Now that we have enabled the clock we attach it to the shared drm
>>>>  * mapping.
>>>>  */
>>>>
>>>> OOTH, when vop2 was added, all the IOMMUs had clocks described. Only
>>>> catch was RK356x on which the IOMMU initially was missing its power
>>>> domain, but that caused a hang and was fixed, and the fix was backported.
>>>> So I think vop2 doesn't really need dynamic attach/detach. But the AXI
>>>> reset complicates things.
>>>>
>>>>>> And all the IOMMU clocks for vop platforms missing were added in v4.18 in
>>>>>> 2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
>>>>>> helpers in the Rockchip DRM driver very complicated if not impractical.
>>>>>>
>>>>>
>>>>> Could you be more specific? Does this imply that the private domain
>>>>> should be removed?
>>>>
>>>> The recent rework of 32-bit ARM DMA API [1] should allow the driver to
>>>> just attach all vops to the same domain (probably the one on the first
>>>> vop), instead of using a private domain. Then the standard dma alloc
>>>> API could be used, instead of the custom allocator and iova mapping it
>>>> currently has. In short, the driver could switch to GEM DMA helpers
>>>> and drop a lot of custom code. (It's probably doable now, following
>>>> the pattern of the exynos driver, but the API rework makes it simpler.)
>>>>
>>>> But if the driver needs to manage the clocks around IOMMU operations,
>>>> it just gets messy. I haven't really mapped out what a workaround would
>>>> look like yet.
>>>>
>>>>
>>>> ChenYu
>>>>
>>>> [1] https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0-0c5561288e22@nvidia.com/
>>>>
>>>
>>> Thank you very much for sharing this information. We've actually been
>>> running into some issues with the private domain recently as well[2].
>>> Once we're able to migrate to the default domain, I think the problem
>>> will be resolved. :)
>>
>> The following is from my coding agent, which I had already asked it to
>> dig into refactoring the rockchip drm driver. I believe what it drafted
>> makes sense, but I have not verified all the code paths.
>>
>>
>> Right — with a default domain, once rockchip-iommu implements
>> .get_resv_regions, the IOMMU core handles reserved-memory / direct
>> regions automatically without the DRM driver having to duplicate any
>> of that logic.
>>
>> Note though that moving to the default domain won't by itself solve the
>> RK3588 axi_rst issue in this thread. Since SRST_A_VOP resets vop_mmu as
>> well, pulsing axi_rst while vop_mmu is still runtime-active can still
>> race with concurrent DMA unmaps / rk_iommu_zap_iova() on the default
>> domain (just like the PRIME race Sashiko pointed out), and on a quick
>> disable->enable modeset where vop_mmu's async runtime suspend hasn't
>> completed yet, vop_mmu could also be left unprogrammed after the reset.
> 
> Yes, what the agent said is basically correct. Since VOP and MMU are
> both active at this point, it is also easy to skip the AXI reset.
> 
> In other words, this scenario does not actually involve a reset. 
> And I think you are more concerned about what should be done if a reset occurs.
> 

And regarding the reset case, I'm not sure whether it would be a good
idea to add some kind of enable/disable function to iommu_domain_ops
to explicitly notify the IOMMU driver.

If this is acceptable, I'll try to send out an RFC.


>>
>>> Btw can we also make multiple devices get the same default domain on arm64
>>> or other platforms?
>>
>> Yes, (assuming you mean across multiple devices on different IOMMUs,)
>> there are two ways to do this:
>>
>> 1. In the DRM driver (like drivers/gpu/drm/exynos/exynos_drm_dma.c does):
>>    keep the core-owned default domain on the first IOMMU-backed VOP via
>>    iommu_get_domain_for_dev(dev0), set drm_dev_set_dma_dev(drm, dev0)
>>    for allocations, and attach any remaining VOPs to that same domain
>>    with iommu_attach_device(domain, devN) (detaching on unbind).
>>
>>    (me) This part I have verified as I am working on the exynos driver
>>         on and off to convert it to GEM DMA helpers.)
>>
>>    This already works on arm64 (CONFIG_IOMMU_DMA) today without touching
>>    rockchip-iommu, and will work the same way on arm32 once Mikko's
>>    series [1] lands. The one caveat for [2] on dual-VOP SoCs (RK3288,
>>    PX30, RK3399) is that iommu_attach_device() won't automatically merge
>>    devN's reserved regions into dev0's default domain. (Single-VOP /
>>    VOP2 SoCs only have one vop_mmu, so they don't hit this.)
>>
>>    (me) In the exynos driver it currently has a separate code path for
>>         detaching the 32-bit ARM IOMMU domain, but after it is detached
>>         it works the same. You can check drm_iommu_attach_device() in
>>         drivers/gpu/drm/exynos/exynos_drm_dma.c
>>
>> 2. In the IOMMU driver (like mtk_iommu or tegra-smmu):
>>    have .device_group return the same iommu_group for the VOPs that
>>    should share an address space. Then the IOMMU core gives them one
>>    shared default domain automatically and merges reserved regions from
>>    all devices in the group.
>>
>>    On Rockchip that's a bit more involved because vopb_mmu and vopl_mmu
>>    are separate rk_iommu platform devices rather than one shared IOMMU
>>    instance, and on arm32 multi-device IOMMU groups also depend on [1]
>>    before they work with CONFIG_ARM_DMA_USE_IOMMU.
>>
>>    (me) I think for older chips with one IOMMU per VOP, this would be
>>         a bit more ugly, since you would need to track multiple IOMMU
>>         instances in the IOMMU driver to be able to put them in the
>>         same group.
>>
>> (One small behavioral difference to keep in mind either way: with
>> default domains, booting with iommu.passthrough=1 puts the VOP on the
>> identity domain and falls back to contiguous DMA allocations, whereas a
>> private paging domain keeps translating.)
>>
>>
>> (me)
>> If you meant multiple devices on the same IOMMU, I believe using
>> generic_single_device_group(), which rockchip-iommu already does, gives you
>> that.
>>
>> Hope this helps.
>>
> 
> That's very insightful. Thank you!
> 
>>
>> ChenYu
>>
>>
>>> [2]: https://lore.kernel.org/all/20261204102757.47697-4-pavone.lawyer@gmail.com/
>>>
>>>>>>
>>>>>> Thanks
>>>>>> ChenYu
>>>>>>
>>>>>>> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2->dev
>>>>>>> to group->default_domain via __iommu_group_set_core_domain().  Because
>>>>>>> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
>>>>>>> vop_mmu to group->default_domain and calls rk_iommu_enable().
>>>>>>>
>>>>>>> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop2->dev,
>>>>>>> so PRIME dma-buf import and teardown map and unmap on group->default_domain
>>>>>>> without holding vop2->vop2_lock:
>>>>>>>
>>>>>>> CPU0                             CPU1
>>>>>>> vop2_disable()
>>>>>>>   rockchip_drm_dma_detach_device()
>>>>>>>     iommu_detach_device()
>>>>>>>       rk_iommu_attach_device()
>>>>>>>         rk_iommu_enable()
>>>>>>>   vop2_reset_assert_deassert()
>>>>>>>     reset_control_assert()
>>>>>>>                                  rockchip_gem_free_object()
>>>>>>>                                    drm_prime_gem_destroy()
>>>>>>>                                      dma_unmap_sgtable()
>>>>>>>                                        rk_iommu_zap_iova()  <-- SoC hang
>>>>>>>     reset_control_deassert()
>>>>>>>
>>>>>>> When a compositor frees PRIME-imported buffers while the display is
>>>>>>> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
>>>>>>> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
>>>>>>> The new comment saying the IOMMU is detached is also inaccurate on ARM64.
>>>>>>>
>>>>>>> [Severity: Medium]
>>>>>>> Can detaching the IOMMU before asserting axi_rst expose untranslated DMA
>>>>>>> reads if standby times out?
>>>>>>>
>>>>>>> If wait_for_completion_timeout() on vp->dsp_hold_completion times out in
>>>>>>> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which commit
>>>>>>> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness")
>>>>>>> used axi_rst to recover from), vop2_disable() still runs with aclk enabled.
>>>>>>>
>>>>>>> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignores
>>>>>>> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases stall
>>>>>>> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
>>>>>>> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
>>>>>>>
>>>>>>> --
>>>>>>> Sashiko AI review · https://sashiko.dev/#/patchset/20261207213828.842285-1-me@timsurber.de?part=1
>>>>>>
>>>>>
>>>>> --
>>>>> Best,
>>>>> Chaoyi
>>>>
>>>
>>> --
>>> Best,
>>> Chaoyi
>>
> 

-- 
Best, 
Chaoyi
