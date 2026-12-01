Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256D160A382B
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jcofFuiP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BCE010E252;
	Tue,  1 Dec 2026 03:11:55 +0000 (UTC)
Received: from mail-m158223.netease.com (mail-m158223.netease.com
 [47.251.158.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D9F710E252
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 03:11:47 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 569ad8610;
 Tue, 1 Dec 2026 11:11:42 +0800 (GMT+08:00)
Message-ID: <2148a630-6aec-40ee-9c82-3541c65e87bc@rock-chips.com>
Date: Tue, 1 Dec 2026 11:11:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
 <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
 <1c5a8286-d61f-4c7c-b2ff-33aac9018abe@rock-chips.com>
 <20261130020431.487169-1-gahing@gahingwoo.com>
 <9FA73405-B940-488F-8070-8243C3FC012A@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <9FA73405-B940-488F-8070-8243C3FC012A@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22f9633ae03a7kunmf9812cd5147b414
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhlDVkgdHRgaHU9IGElPTVYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=jcofFuiPDcv2yLvJ29jWtBwCR1PDbUO25MgKiU7cx0cpARCiI1OzM5K6Kf/UB2wWzSSmngOT/L7y3aYcmmv3WrcgGjvK15d3JncMjNgRYcuhb2NNIWBgw2KFNpeJbHqxDMp6m45wcRkxqtL39+wq+CIM5IcD4oZNkKAiNxWIvs4=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=GcXr+P6LcF8GiCLSeoBiMmrUrbciqzxNICyL1SulK5U=;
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

On 11/30/2026 7:13 PM, Francesco Saverio Pavone wrote:
> Hi Chaoyi, Jiaxing,
> 
> Chaoyi wrote:
>> Why not just use iommu_map() to establish a 1:1 mapping?
> 
> I tried that on the ROCK 5B+ with v7.4-rc4. It gets rid of the errors
> here, but it takes two mappings.
> 
> The stall timeouts at 0.23 s come before the DRM driver has a domain.
> The VOP is in the default DMA domain by then. So there are two changes:
> 
> 1. rockchip-iommu: .get_resv_regions = iommu_dma_get_resv_regions, so
>    the core maps into the default domain a reserved-memory region that
>    the VOP points at with memory-region and that names the VOP in
>    iommu-addresses;
> 2. rockchip_drm_init_iommu(): map the same direct regions 1:1 in the
>    DRM domain and reserve them in the drm_mm, before the first attach.
> 

The rockchip drm use its private domain, and when you enable the vop,
rockchip_drm_dma_attach_device() will make vop iommu switch to its 
private domain and then enable the iommu.

The client off/on here essentially advances/delays the timing of DRM's
first commit, so in my view it is of little significance.

I think you could send three patches:

1. Add .get_resv_regions to rockchip-iommu
2. Add memory-region to the VOP binding
3. Reserve the memory-region in rockchip_drm_init_iommu()

> To test them I added a node for the EDK2 buffer to the board DTS by
> hand (0xe6810000, 2560x1440x4). Boots with rk_iommu errors:
> 
>                              fbdev client off   fbdev client on
>  plain v7.4-rc4              10 of 10           -
>  1+2, node removed           7 of 8             -
>  1 only, node                0 of 2             2 of 2
>  1+2, node                   0 of 6             0 of 2
> 
> "Client off" is drm_client_lib.active=, where the first modeset is the
> compositor's. With the client on and only patch 1, the timeouts at
> 0.23 s are gone, but the VOP faults on the firmware buffer at the fbdev
> modeset, 0.39 to 0.40 s:
> 
>  rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read
> 
> and again at 14 to 15 s, together with the two timeouts. So the second
> mapping is needed, and the window is still being read long after the
> first modeset. I have not looked at why patch 1 alone is enough with
> the client off, and I do not know why one of the eight boots without
> the node was clean. With the node and both patches the picture stayed
> on the TV through the boot, with no black screen.
> 
> Jiaxing wrote:
>> On EFI boots the address would have to come from screen_info
> 
> As far as I can tell there is none to read on this board. It boots
> EDK2, then GRUB with a DTB loaded by GRUB, and no efifb or simpledrm
> comes up, with the TV on or off. I have not found out why. So here the
> node would have to be written by the firmware, and I only know the
> address for this one mode.
> 
>> the 1:1 mapping has to outlive the initial modeset
> 
> I keep it until the domain is freed.
> 
> Still open: the VOP bindings do not allow memory-region; with
> IOMMU_DMA=n (32-bit ARM) both changes do nothing; and only the first
> VOP is asked for its regions, which is wrong for RK3399. If this is the
> direction you want, I can fix those and send the two as an RFC with a
> binding patch. I have not tested with the clk sync_state series.
> 
> The two patches were written with Claude (Anthropic). I ran the boots
> above on my board and checked the logs quoted here.
> 
> Francesco

-- 
Best, 
Chaoyi
