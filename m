Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A673606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CIWQS6Lb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E1CE10EA91;
	Tue,  1 Dec 2026 23:29:08 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F20E910EAA4
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 23:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796167741;
 bh=+gAcc7E9T8wEYSuYeUyD2nm2LCTmkEUhFLhY+gVTgWg=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=CIWQS6Lbq9ARZxzroESf4rx2D/C1xiPYi/0smFy+G5z5I1WiId4h88frOmWBDGtRx
 jtw4RI0ZMNTHGGb7bBmhLUzafYit+7Wwg32I6iGu/FwkDFdwaVVG4kHA4j93XbTDkN
 5b8Bj7vKc8DtNVMOliFSypiIj9CHVeyUDlK5CGLHLtoqZLnzxiYoCVpnFn6sac1MU0
 2gVoFAvn3D3KgMYuG9YOI3EfVMIZHGSvAETgMyX7hJA+McNZ2QgWPeseqc/A6t/U9+
 lbrgMf61hg2LXLGn9iocC/Ig04tE0+0VV00XvU2iz5Bl77Hw/jrti4jODZZO6XQCOQ
 an8jXNzGhMUXA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id AB0C217E0564;
 Wed, 02 Dec 2026 00:29:00 +0100 (CET)
Message-ID: <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Date: Wed, 2 Dec 2026 01:29:00 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
To: Tim Surber <me@timsurber.de>, Chaoyi Chen <chaoyi.chen@rock-chips.com>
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
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261201224240.28157-1-me@timsurber.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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

Hi,

On 12/2/26 12:42 AM, Tim Surber wrote:
> Hi Chaoyi,
> 
> On 11/26/26 03:15, Chaoyi Chen wrote:
>> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>>  static void vop2_disable(struct vop2 *vop2)
>>>  {
>>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>> -
>>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>
>> This looks great. But what happens if you place
>> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?
> 
> That works as well. 
> 
> Would you prefer it this way?

I also verified this approach with over 500 cycles of Tim's reproducer script,
as well as with manual modetests, and didn't notice regressions or visual issues.

I'd prefer it for keeping the reset in the disable path as initially intended
and leaving the enable sequence untouched.

Cristian
