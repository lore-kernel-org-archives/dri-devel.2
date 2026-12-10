Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0D6606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=fbHYvxBG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53E87112C28;
	Thu, 10 Dec 2026 15:55:42 +0000 (UTC)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1FF6112C2F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:55:35 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261210155534euoutp02dd684eeca1dd8690c7a5355c5325f0d0~v74XImt5n2592925929euoutp02q
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:55:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261210155534euoutp02dd684eeca1dd8690c7a5355c5325f0d0~v74XImt5n2592925929euoutp02q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796918134;
 bh=fs0NE4km7z0sO9WjuqqvVJSa8mYnyHk+8L1/YPEApS8=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=fbHYvxBGqP60Q/uXJ+rd3Qna1+jgX2Eb+1K5eitPndW5DVM5yegSzmN4XwWOIbcAH
 MuuchqOptzMD7Sbhr+rI6uysn0c8jhf1SAhocvNC1h922aZ/P8ASHN9MXm6loufAv6
 LjycVVbsgVFZGm8HKJTKHK2AtQ8FpYaa3Us5YHsw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261210155533eucas1p15e1786a1acf4fd9eb752ceac7d6f6670~v74W51E2h0292202922eucas1p1W;
 Thu, 10 Dec 2026 15:55:33 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
 eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261210155533eusmtip2ff3a07b715115b35a7cd13410989436e~v74WUD7il0383803838eusmtip2T;
 Thu, 10 Dec 2026 15:55:33 +0000 (GMT)
Message-ID: <e3260ebe-e469-4aab-b003-c4a858762d26@samsung.com>
Date: Thu, 10 Dec 2026 16:55:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/panel: Create connector state in
 panel_bridge_attach() when missing
To: Maxime Ripard <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org, Neil Armstrong
 <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <axq-LARQE7pal48N@houat>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210155533eucas1p15e1786a1acf4fd9eb752ceac7d6f6670
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4
X-EPHeader: CA
X-CMS-RootMailID: 20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4
References: <CGME20261210142651eucas1p16fcde34fa37cf060a398af4293a283b4@eucas1p1.samsung.com>
 <20261210142645.374219-1-m.szyprowski@samsung.com> <axq-LARQE7pal48N@houat>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 16:00, Maxime Ripard wrote:
> On Thu, Dec 10, 2026 at 03:26:44PM +0100, Marek Szyprowski wrote:
>> panel_bridge_attach() only initialized the connector state when the DRM
>> device was already registered, relying on the driver's initial state
>> setup (drm_mode_config_reset() or drm_mode_config_create_initial_state())
>> to do it otherwise. That is not enough if the attach, which is called from
>> the panel driver's probe, runs after the initial state was created but
>> before drm_dev_register() has set the registered flag. The connector then
>> has no state at all.
>>
>> This race happens rarely on Exynos4412 based Trats2 board. The connector
>> state stays NULL, which triggers a WARN in
>> drm_atomic_helper_connector_duplicate_state() from fbcon, and later
>> makes userspace (i.e. modetest) crash the kernel with a NULL pointer
>> dereference in drm_atomic_connector_get_property(). Adding a delay
>> between the initial state creation and drm_dev_register() makes it
>> reproducible on every boot.
> That sounds like we should address the source of this instability then.
> If the state was never created then we would have a 100% crash case but
> the race you're describing suggests that there's another issue going
> on.
>
> I also think, and this might or might not be related to your issue, that
> we should call private_obj_init before running the attach so that
> bridges are always attached with a state.
The state isn't never created, only in one of three orderings. The attach
comes from the panel driver's probe, which runs concurrently with
exynos_drm_bind(). If it runs before drm_mode_config_create_initial_state(),
that call creates the state. If it runs after drm_dev_register(),
panel_bridge_attach() creates it (registered is 1). Only an attach between
the two leaves the connector without a state. On Trats2 the panel attach
lands within about 25 ms of the end of bind, so the order changes from boot
to boot, and I see the failure approximately on about 1 boot in 20-30.


Adding a 2s delay between drm_mode_config_create_initial_state() and
drm_dev_register() makes it fail on every boot. This patch fixes that case.
I don't think there is a second issue behind the instability. The panel
bridge just has to cope with every ordering, since the DSI host attach
isn't synchronized with the component bind.


I tried your second suggestion, moving drm_atomic_private_obj_init() before
the attach hook. It doesn't change this failure: the connector state and the
bridge state are separate objects and the bridge state is created in
drm_bridge_attach() regardless of the registered flag. I still think it's
worth having, so I'll send it as a separate patch.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

