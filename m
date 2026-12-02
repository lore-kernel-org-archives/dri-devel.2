Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC93606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=abEiG8D0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA2E910E4BB;
	Wed,  2 Dec 2026 01:40:08 +0000 (UTC)
Received: from mail-m9335.xmail.ntesmail.com (mail-m9335.xmail.ntesmail.com
 [103.126.93.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED84B10E4BB
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 01:40:02 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 56bec7b4e;
 Wed, 2 Dec 2026 09:39:58 +0800 (GMT+08:00)
Message-ID: <551837f7-b500-4bb2-b0ff-419c1ffc4122@rock-chips.com>
Date: Wed, 2 Dec 2026 09:39:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Tim Surber <me@timsurber.de>
Cc: Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>, Andy Yan <andy.yan@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Daniel Stone <daniel@fooishbar.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261125204511.2867433-1-me@timsurber.de>
 <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
 <20261201224240.28157-1-me@timsurber.de>
 <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa23468941003a7kunm7fdba0b915aac34
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk5PVkMYTR1CHxpPQkMaS1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=abEiG8D0ahGDJOuZB0I3x4V0MmqVcta/nagv4S2HxfXUeGyF+PZOCk/M/9SB9sevGNKTTb5P7Rg3kH/w6avI5/wbAGsdKKXZllLdrvNKioGZcvdsnMy3ZsQcqomVWKLZBOXpFsQ2VDlz0BuPwefsugQ/LWJZCICjpy64Ky8XLd0=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=fICrCvkL78pg5JlQwcvAh57xMRMHU5bq8Jnp2iVBgx4=;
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

Hi Tim, Cristian,

On 12/2/2026 7:29 AM, Cristian Ciocaltea wrote:
> Hi,
> 
> On 12/2/26 12:42 AM, Tim Surber wrote:
>> Hi Chaoyi,
>>
>> On 11/26/26 03:15, Chaoyi Chen wrote:
>>> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>>>  static void vop2_disable(struct vop2 *vop2)
>>>>  {
>>>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>>> -
>>>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>>
>>> This looks great. But what happens if you place
>>> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?
>>
>> That works as well. 
>>
>> Would you prefer it this way?
> 
> I also verified this approach with over 500 cycles of Tim's reproducer script,
> as well as with manual modetests, and didn't notice regressions or visual issues.
> 
> I'd prefer it for keeping the reset in the disable path as initially intended
> and leaving the enable sequence untouched.
> 

Thank you very much for your testing. This confirms that performing
a reset before IOMMU-related operations may corrupt the IOMMU's own state. 

@Tim, could you make the changes as Cristian suggested? Thank you.

-- 
Best, 
Chaoyi
