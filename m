Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B14606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxiBVnU/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B3A7112D5F;
	Fri,  4 Dec 2026 08:00:12 +0000 (UTC)
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA4721129BE
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:38:34 +0000 (UTC)
Received: by mail-oi2-f9.google.com with SMTP id
 5614622812f47-57f0b8669c7so330097b6e.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796366314; x=1796971114; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HFyiS/rz0OPLFjeawl68HeDWFiOa2NOC5c0NKMe6KU0=;
 b=ZxiBVnU/u/vvl9nH7sc7JrgpEnJScS74qpyutAMeVL0XVgvz6mVM7UCydzyLoeoy5B
 kXy0zsjmNHfprzz8Gu57JLgfYFqXmK1A0ZA/EHuq8lqprGbE3GD2D3luLBJAJT1zZBL8
 ohI8TWt77Fz1fkusG7WvQTIWvPZ7lCPcXc6Hu0Ax1laUBQmiEpm5WROcF6Mc4y0MHO6I
 pn++X/m21h6FRu+hwBgXCf1b47KibZgqcL6+apCAba49kH8fllpYDz7BNAkf3cVkV5/N
 YFEP70/4X17gY2QHVZP8c6r42wo7K5bcGpgDA4ilAFZiGAzgmCB1YYEkVXwM4a22JhPH
 Pa1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796366314; x=1796971114;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HFyiS/rz0OPLFjeawl68HeDWFiOa2NOC5c0NKMe6KU0=;
 b=izAzWZ8qaZ6QUt39YsK4S1kxQSu0/IK/ob5pqGSBPfz/bUYcEigyvD+GKOg/l94sT7
 8IOPjJAkj7ls7Aziub7RyEDOL93zFO2Il1Go/0r9wI8XvoSuilzuT+LJwJSjd2kEVgL+
 tf1mAbV6dcnFGCx/iX9FkvZ26hijZNi8NVKB7vCs+ROVOCEc5eFRcEci8WMSqOX6mT6m
 Z/aQ+L7W9hH+PH5by9IPtbKmDaqlSLqXGis0QcZN9ylwuEFblmB7JKuTsM9o0nU6sLmO
 MGUet7Ohc93W165BscLF02Okepd1XLTW7oG4Ml4Jzy5463AAyFPXJulYTewRwcSGFib3
 Gltg==
X-Gm-Message-State: APuU4Z9s4U6G8FK5ow1PZW7FBtvz5pWkVNgukKWmcXTvP8FAIkXt9Leu
 B1clvaorOmzIgPbGGio5JQ0dfn33JaIJPGsLmlaSyoFgasrDGt24RgcR
X-Gm-Gg: AZFdTZdn+Qppp41Ne3HlrNdl8CvP+3mktHJgVKLjHIiEdYmxubCjJ98BXltF5yoErHe
 XqyLmK4cIfFSvW6mq31Ii6va5zuSSmHN747Y1lHBK/Ovu6DUAZsrl5N/G6o/sW/0Zm7DownnYm4
 Pko2N9iEPxXFzbKLFGh7tr/9Re6pF7YiQbQd/RFGtVVzkNjjcRpeU+CHk/d2IDZa0hZE+jjU2dK
 qYHa+2Fvw/lpZ3ulIsOsM8npM5Hb1+nGXGJQrW7xBsU4ExckIbw1kIrswsGxOh5CMsIZTQljhDa
 LPTk10NSz+YpdvdIzDlNipVjW2+vKCkJKRZLW3CIjJDFFuDqORcqSlbm9mbLiNOibbu+bOCSeGZ
 w+Lbg8rTFDfdBK+IbgewlFiqQuZwo06YhgRPHpethOTwUK9E4PtVbfKg2q70iJyA4ppYZvuKIJL
 04wjA+s8X3Do6xnss4aaitRo2FVeG8z72hbmQBFH/3uIY02QCax58+ja6fMf8ZmWkAv0m95ukFZ
 h/55Agtn73OjjhcwK6Z55Zq/lZyvjLel3FeOo2BgTeG1/AuIk0bvEsqx5NHt5JRrqkusRMxduc9
 jnGpuBYJINVgOYC3qMcE3c+x8krNV0jE
X-Received: by 2002:a05:6808:4f65:b0:503:8f9d:f11b with SMTP id
 5614622812f47-57f20831665mr1159128b6e.43.1796366313866; 
 Thu, 03 Dec 2026 22:38:33 -0800 (PST)
Received: from [198.18.0.1] ([2604:a00:101:c:216:3eff:fe2e:ad51])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f6ae158sm966683b6e.10.2026.12.03.22.38.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 22:38:33 -0800 (PST)
Message-ID: <e9786434-4f92-47ae-9bc1-9575c41cc7d2@gmail.com>
Date: Fri, 4 Dec 2026 14:38:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau/intr: do not unmask hardware interrupts while
 unarmed
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich
 <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 nouveau@lists.freedesktop.org
References: <20261129053008.70733-1-cyan2254650260@gmail.com>
 <b59b4034927ee1a67529b4f952e0e9fb3b66a9e6.camel@maintainer.cc>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <b59b4034927ee1a67529b4f952e0e9fb3b66a9e6.camel@maintainer.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lyude,

Thanks for taking a look! If you haven't pushed this yet, could you hold
off on v1 for a moment?

After sending it, it turned out that the two extra changes in nvkm_intr()
actually have some issues (flagged by the Sashiko bot): calling
nvkm_intr_unarm_locked() when !device->intr.armed can hit BAR0 MMIO on
a shared IRQ while the GPU is suspended in D3, and can also race with
nvkm_intr_dtor(). And returning IRQ_HANDLED in the storm path would
defeat spurious IRQ detection on older cards that don't have a .block
callback.

Neither of those two hunks is actually needed to fix the TX2 IRQ storm
anyway. Only guarding the allow/block register writes on
device->intr.armed is enough, and I should add a Fixes tag too.

I'll test the trimmed-down v2 on my TX2 and send it out soon. If v1
already went in, no problem at all, I can just send a follow-up patch
to revert those two bits.

Thanks,
Pufan


On 12/4/26 10:05 AM, Lyude Paul wrote:
> Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
>
> Will push to drm-misc-fixes in a bit
>
> On Sun, 2026-11-29 at 13:30 +0800, Pufan Jin wrote:
>> During device initialization in nvkm_device_init(), nvkm_intr_rearm()
>> iterates through all legacy subdevices and calls
>> nvkm_intr_subdev_add(),
>> which in turn calls nvkm_inth_allow() -> nvkm_intr_allow_locked().
>>
>> nvkm_intr_allow_locked() directly writes to the hardware interrupt
>> enable registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
>> the
>> subdevice's interrupt, and nvkm_inth_allow() then restores local CPU
>> interrupts via spin_unlock_irqrestore().
>>
>> However, at this point, device->intr.armed is still false because
>> arming
>> is performed only at the end of nvkm_intr_rearm(). On platforms where
>> the GPU interrupt is level-triggered and directly wired to an
>> interrupt
>> controller (such as Tegra GP10B using GIC SPI 70), any pending
>> interrupt
>> assertion immediately triggers the top-level interrupt handler
>> nvkm_intr().
>>
>> In nvkm_intr(), because device->intr.armed is false, the handler
>> bails
>> out early and returns IRQ_NONE without reading, acknowledging, or
>> masking the interrupt source:
>>
>>    spin_lock(&device->intr.lock);
>>    if (!device->intr.armed)
>>        goto done_unlock;
>>
>> Because the interrupt line remains continuously asserted, this causes
>> an
>> immediate, tight interrupt storm (100,000 unhandled interrupts),
>> leading
>> the kernel to disable the IRQ line with "nobody cared":
>>
>>    irq 142: nobody cared (try booting with the "irqpoll" option)
>>    CPU: 0 UID: 0 PID: 361 Comm: (udev-worker)
>>    Hardware name: NVIDIA Jetson TX2 Developer Kit (DT)
>>    Call trace:
>>     ...
>>     handle_fasteoi_irq+0xe0/0x180
>>     gic_handle_irq+0x3c/0xc0
>>     _raw_spin_unlock_irqrestore+0x18/0x40 (P)
>>     nvkm_intr_subdev_add_dev+0x6c/0x88 [nouveau]
>>     nvkm_intr_rearm+0x138/0x1f8 [nouveau]
>>     nvkm_device_init+0x118/0x290 [nouveau]
>>    handlers:
>>    [<...>] nvkm_intr [nouveau]
>>    Disabling IRQ #142
>>
>> Fix this issue by:
>> 1. Only writing to the hardware allow/block registers in
>>     nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
>>     device->intr.armed is true. While unarmed, only the software
>> interest
>>     mask (intr->mask) is updated, and nvkm_intr_rearm() will program
>> the
>>     accumulated mask under spin_lock_irq() when arming the device.
>>     
>> 2. If an unexpected interrupt arrives while unarmed, explicitly
>> calling
>>     nvkm_intr_unarm_locked() in nvkm_intr() to silence top-level
>>     interrupt generation immediately.
>> 3. Marking ret = IRQ_HANDLED when unhandled interrupts are blocked by
>> the
>>     IRQ storm mitigation logic in nvkm_intr().
>>
>> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
>> ---
>>   drivers/gpu/drm/nouveau/nvkm/core/intr.c | 9 ++++++---
>>   1 file changed, 6 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> index f31aca949..0397a630a 100644
>> --- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> +++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
>> @@ -91,7 +91,7 @@ static void
>>   nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
>>   {
>>   	intr->mask[leaf] |= mask;
>> -	if (intr->func->allow) {
>> +	if (intr->subdev->device->intr.armed && intr->func->allow) {
>>   		if (intr->func->reset)
>>   			intr->func->reset(intr, leaf, mask);
>>   		intr->func->allow(intr, leaf, mask);
>> @@ -120,7 +120,7 @@ static void
>>   nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
>>   {
>>   	intr->mask[leaf] &= ~mask;
>> -	if (intr->func->block)
>> +	if (intr->subdev->device->intr.armed && intr->func->block)
>>   		intr->func->block(intr, leaf, mask);
>>   }
>>   
>> @@ -172,8 +172,10 @@ nvkm_intr(int irq, void *arg)
>>   
>>   	/* Disable all top-level interrupt sources, and re-arm MSI
>> interrupts. */
>>   	spin_lock(&device->intr.lock);
>> -	if (!device->intr.armed)
>> +	if (!device->intr.armed) {
>> +		nvkm_intr_unarm_locked(device);
>>   		goto done_unlock;
>> +	}
>>   
>>   	nvkm_intr_unarm_locked(device);
>>   	nvkm_pci_msi_rearm(device);
>> @@ -215,6 +217,7 @@ nvkm_intr(int irq, void *arg)
>>   					nvkm_debug(intr->subdev,
>> "intr%d: %08x\n",
>>   						   leaf, intr-
>>> stat[leaf]);
>>   					nvkm_intr_block_locked(intr,
>> leaf, intr->stat[leaf]);
>> +					ret = IRQ_HANDLED;
>>   				}
>>   			}
>>   		}
