Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5698606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Z9lOXZdP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AEE0112E5C;
	Thu, 17 Dec 2026 09:21:26 +0000 (UTC)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com
 [210.118.77.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 944EB112E5C
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:21:19 +0000 (UTC)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217092118euoutp01e06ee39f68d0cc100c59dd7a96e5ae25~yABHpJV560236302363euoutp01K
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:21:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261217092118euoutp01e06ee39f68d0cc100c59dd7a96e5ae25~yABHpJV560236302363euoutp01K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797499278;
 bh=oIMGqNYET1DfnEdCAkn+Y3gFGjvIlc1I+FYK8PgZuXc=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=Z9lOXZdPn5lCD5MsbPlt3SsEnzVRgQeZGtSnqhCUP2wM9kBXJpRHau+OBh9Jq4J2I
 470kmyPQRolw2FWbqroPsi08IXS5br2/8Xpx/RNbLXr2NxDI94Fjodwe0wWHM2ol5r
 R+D8n5eutD5IUhhba56qbU81DGmgt2Jgp7WAB55I=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261217092117eucas1p21c6af41d73b6533db96946061aaa876b~yABHUDlro1226012260eucas1p24;
 Thu, 17 Dec 2026 09:21:17 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261217092117eusmtip1c1fe6516cbfc53151b68828125759166~yABGv6L9S0154801548eusmtip1J;
 Thu, 17 Dec 2026 09:21:17 +0000 (GMT)
Message-ID: <c8b1e238-0d18-4356-a6e6-1a9af21b7b63@samsung.com>
Date: Thu, 17 Dec 2026 10:21:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/bridge: Create the private object state before
 calling attach
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: dri-devel@lists.freedesktop.org, Neil Armstrong
 <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, Luca
 Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261211043623.GB1693850@killaraus.ideasonboard.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261217092117eucas1p21c6af41d73b6533db96946061aaa876b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7
X-EPHeader: CA
X-CMS-RootMailID: 20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7
References: <CGME20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7@eucas1p2.samsung.com>
 <20261210160647.410525-1-m.szyprowski@samsung.com>
 <20261211043623.GB1693850@killaraus.ideasonboard.com>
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

On 11.12.2026 05:36, Laurent Pinchart wrote:
> On Thu, Dec 10, 2026 at 05:06:45PM +0100, Marek Szyprowski wrote:
>> drm_bridge_attach() initialized the bridge's private object, and thus
>> its state, only after the bridge's attach hook returned. An attach hook
>> that triggers atomic operations, for example by sending a hotplug event
>> or by attaching a downstream bridge that does, can therefore run while
>> the bridge still has no state.
> Is that allowed ? Aren't bridges supposed to send hotplug events only
> after their .hpd_enable() operation is called ?

The event doesn't come from the bridge's HPD logic, so .hpd_enable()
doesn't gate it. On Exynos DSI, exynos_dsi_host_attach() calls
drm_bridge_attach() after drm_dev_register(). The panel bridge's attach
hook (panel_bridge_attach()) then calls drm_connector_register() because
the device is already registered, and that sends a connector hotplug
uevent (drm_sysfs_connector_hotplug_event()). fbdev and userspace react
to it with an atomic commit while we are still inside the attach hook.
The commit walks the encoder's bridge chain, which already contains the
bridge, but the bridge has no private object state yet.

So no bridge is signalling hot plug here. The core does it as a side
effect of registering a connector on a live device. Because of that, I
think the bridge needs a valid state as soon as it is reachable through
the chain, whatever the attach hook does. v2 does that, and the commit
message now says where the event comes from.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

