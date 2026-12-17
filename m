Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551FF606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=TPeZjO13
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC9EC113054;
	Thu, 17 Dec 2026 13:15:53 +0000 (UTC)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com
 [210.118.77.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E082113054
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:15:46 +0000 (UTC)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217131545euoutp01f0a973c55faeff083a183415029a5bf1~yDN0ZHHTC0942909429euoutp01E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:15:45 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261217131545euoutp01f0a973c55faeff083a183415029a5bf1~yDN0ZHHTC0942909429euoutp01E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797513345;
 bh=HPUj+7lhuoIoTgHkwwkudrePQxtxZW5xdYEUVbJmca0=;
 h=Date:Subject:From:To:Cc:In-Reply-To:References:From;
 b=TPeZjO13yOBWwtftVsFgeLMhBMxoyGj21u4oCpoLgxr1iaDDhAYucH9hwlur/NP2v
 zZRbxT/GSZAbQiZbmfZuhJDAl2ucAwgPL/7DL1dB19AmpjuHtT6Si0R+cgx7vhRuNh
 V4qiil+ovKlkHPwCaRxYPQOLln1OFIqPYM26E03Y=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261217131544eucas1p2ab2410c960751570bdc1d229b50dd9d2~yDN0JRoHg1456614566eucas1p2h;
 Thu, 17 Dec 2026 13:15:44 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
 eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261217131544eusmtip2720c9a559bd66d4b06f97f98c7575ff8~yDNzu4mnP1629016290eusmtip2e;
 Thu, 17 Dec 2026 13:15:44 +0000 (GMT)
Message-ID: <478755e8-bd5c-4948-b7bf-893659638117@samsung.com>
Date: Thu, 17 Dec 2026 14:15:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org, Neil Armstrong
 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Jagan Teki <jagan@amarulasolutions.com>
Content-Language: en-US
In-Reply-To: <fdeebd33-1388-4702-9ed6-0073115570d7@samsung.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217131544eucas1p2ab2410c960751570bdc1d229b50dd9d2
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4
X-EPHeader: CA
X-CMS-RootMailID: 20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4
References: <CGME20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4@eucas1p1.samsung.com>
 <20261210142645.374219-1-m.szyprowski@samsung.com> <axq-LARQE7pal48N@houat>
 <e3260ebe-e469-4aab-b003-c4a858762d26@samsung.com> <ax_zOgxXKQbFDkx4@houat>
 <fdeebd33-1388-4702-9ed6-0073115570d7@samsung.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 17:20, Marek Szyprowski wrote:
> On 14.12.2026 14:53, Maxime Ripard wrote:
>> On Thu, Dec 10, 2026 at 04:55:32PM +0100, Marek Szyprowski wrote:
>>> On 10.12.2026 16:00, Maxime Ripard wrote:
>>>> On Thu, Dec 10, 2026 at 03:26:44PM +0100, Marek Szyprowski wrote:
>>>>> panel_bridge_attach() only initialized the connector state when the DRM
>>>>> device was already registered, relying on the driver's initial state
>>>>> setup (drm_mode_config_reset() or drm_mode_config_create_initial_state())
>>>>> to do it otherwise. That is not enough if the attach, which is called from
>>>>> the panel driver's probe, runs after the initial state was created but
>>>>> before drm_dev_register() has set the registered flag. The connector then
>>>>> has no state at all.
>>>>>
>>>>> This race happens rarely on Exynos4412 based Trats2 board. The connector
>>>>> state stays NULL, which triggers a WARN in
>>>>> drm_atomic_helper_connector_duplicate_state() from fbcon, and later
>>>>> makes userspace (i.e. modetest) crash the kernel with a NULL pointer
>>>>> dereference in drm_atomic_connector_get_property(). Adding a delay
>>>>> between the initial state creation and drm_dev_register() makes it
>>>>> reproducible on every boot.
>>>> That sounds like we should address the source of this instability then.
>>>> If the state was never created then we would have a 100% crash case but
>>>> the race you're describing suggests that there's another issue going
>>>> on.
>>>>
>>>> I also think, and this might or might not be related to your issue, that
>>>> we should call private_obj_init before running the attach so that
>>>> bridges are always attached with a state.
>>> The state isn't never created, only in one of three orderings. The attach
>>> comes from the panel driver's probe, which runs concurrently with
>>> exynos_drm_bind().
>> I assume both are compiled as drivers then? Which panel are we talking about?
>>
>>> If it runs before drm_mode_config_create_initial_state(), that call
>>> creates the state. If it runs after drm_dev_register(),
>>> panel_bridge_attach() creates it (registered is 1).
>> Why would a panel driver registration run after drm_dev_register() ?
>> Every LVDS/DSI controller I can think of waits for their panel to be
>> available before moving forward and component_bind_all() would wait for
>> each component to be there, panel included.
>>
>> And the bridge should be attached in your bind hook, not when a DSI
>> device is attached.
> The thing attached to the DSIM isn't necessarily a panel: on Exynos5250 
> Arndale it's a Toshiba TC358764 DSI-to-LVDS bridge with the panel behind
> it, on Trats2 it's an S6E8AA0 DSI panel and on TM2E it is S6E3HF2 DSI
> panel.
>
> In both cases samsung_dsim_host_attach() runs from the next device's DSI
> attach, not from the bind hook. That device is a mipi_dsi_device (not a
> component), so component_bind_all() doesn't wait for it, and it can probe
> at any time after exynos_dsi_bind() has registered the DSI host (for example
> when its module is loaded, as on my test setup). The attach also needs two
> things that exist only at that point: the drm_device (drm_bridge_attach()
> uses encoder->dev, set up in exynos_dsi_bind()) and the DSI parameters
> (lanes, format, mode_flags), which come from the next device's
> mipi_dsi_attach().
>
> That has been the case since beginning of the Exynos DSI driver and the
> conversion to the Samsung DSIM bridge (see 34263c1b1593 and 934aef885f9d)
> did not change that design, but it changed a timing a bit, so the bug
> the $subject patch fixes is a bit more exposed.
Exynos DSI code predates vc4_dsi and recommendation in 
Documentation/gpu/drm-kms-helpers.rst: Special Care with MIPI-DSI bridges,
that's why it used such design.

I've played a bit with the Exynos DSI driver code and indeed it is quite easy
to rework it to match the preferred design described in the mentioned document.


Here it is:
https://lore.kernel.org/all/20261217131257.2270956-1-m.szyprowski@samsung.com/

However the $subject patch is still valid and fixes the real issue on Exynos
boards until that rework is applied. It would be also a good candidate for
backporting to stable.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

