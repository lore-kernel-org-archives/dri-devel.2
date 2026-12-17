Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0464606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IGZY6pVd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15D3410E431;
	Thu, 17 Dec 2026 18:33:55 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE86D10E431
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797532427;
 bh=DuJz13r90PpQj6co2et72iliMpaxRe5nelrNQg7YEeg=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=IGZY6pVd2TfzjO+a4nHiMh0TQgGTcKgrtmwm0P3NmZhyQ0cz3ZRI/1sIVH4pdrs6T
 gjwb86QkOwdtHK8Bx8qDvr5InShuctF6AQtOCgRsyAkoOjDN/wcrplO21KsH8oo1tn
 EFAC1OKz38MMVSl+0mpLH5sMP0lMJ2Pg8mgDgjXcAYqUVmjF6+SPfgzPDX+w1dzAI5
 2Y5OS8rwgF3BX3f2zokxAGMKgTY7nNfxUSvIN5xgGTGoNLNUTPnEJihZ9oXvxXtLlt
 w5lRf9vrvXnSS2rbQuPbGUk6us7ribiX9fr/iWXz15WTXDcHENrFAneyahwLWFSfIE
 /js4sQRxiK7+A==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3BCD617E0183;
 Thu, 17 Dec 2026 19:33:45 +0100 (CET)
Message-ID: <fa65db7a-1752-4ef7-8618-97f7b88b11d9@collabora.com>
Date: Thu, 17 Dec 2026 20:33:44 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 68/74] drm/connector: Remove drmm_connector_hdmi_ini2()
To: Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Raphael Gallais-Pou <rgallaispou@gmail.com>, Sandy Huang
 <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Algea Cao <algea.cao@rock-chips.com>,
 Daniel Stone <daniels@collabora.com>, Liu Ying <victor.liu@nxp.com>,
 Phong LE <ple@baylibre.com>, Helge Deller <deller@gmx.de>
Cc: kernel@collabora.com, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org,
 linux-fbdev@vger.kernel.org, Diederik de Haas <diederik@cknow-tech.com>
References: <20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com>
 <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
 <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
 <61fd4422-0cd1-4bbc-9ad2-a30d773ccae5@collabora.com>
 <DNN7GWGWVQ9U.2RVJH0YD8D4TH@bootlin.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <DNN7GWGWVQ9U.2RVJH0YD8D4TH@bootlin.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luca,

On 12/17/26 8:05 PM, Luca Ceresoli wrote:
> Hi Cristian,
> 
> On Fri Dec 11, 2026 at 6:43 PM CET, Cristian Ciocaltea wrote:
>> Hi Luca,
>>
>> On 12/11/26 4:30 PM, Luca Ceresoli wrote:
>>> Hello Cristian,
>>>
>>> On Tue Sep 1, 2026 at 8:51 PM CEST, Cristian Ciocaltea wrote:
>>>> All callers have been converted to the new drmm_connector_hdmi_init()
>>>> signature.  Remove the transitional drmm_connector_hdmi_ini2() function,
>>>> its declaration, its EXPORT_SYMBOL() and its kernel-doc.
>>>>
>>>> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, Rock 5B
>>>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
>>>
>>> Any news about removing the old drmm_connector_hdmi_ini2()?
>>>
>>> As of current drm-misc-next it is used only by tests, so I guess the test
>>> need to be converted to the new _init() API first. After all, testing a
>>> function that is unused outside of testing is pretty useless, isn't it? :)
>>>
>>> So I was wondering whether you have a specific series to do that.
>>
>> Yes, this is handled in [1].  We could merge the first 20 patches if Maxime is
>> happy with:
>>
>>   [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject connectors lacking HDMI funcs
>>
>> The remaining 5 patches are just tests that need R-b/A-b, and some of them have
>> a runtime dependency on a couple of commits from drm-misc-fixes that haven't
>> been merged back to drm-misc-next yet.
>>
>> Now I'm wondering why b4 didn't pick you among the target email recipients. The
>> only bridge-related changes in that series are for
>> drivers/gpu/drm/tests/drm_bridge_test.c, so I've just done a quick test:
>>
>>   $ scripts/get_maintainer.pl --file drivers/gpu/drm/tests/drm_bridge_test.c
>>   Maarten Lankhorst <maarten.lankhorst@linux.intel.com> (maintainer:DRM DRIVERS AND MISC GPU PATCHES)
>>   Maxime Ripard <mripard@kernel.org> (maintainer:DRM DRIVERS AND MISC GPU PATCHES,commit_signer:7/10=70%,authored:4/10=40%,removed_lines:114/120=95%)
>>   Thomas Zimmermann <tzimmermann@suse.de> (maintainer:DRM DRIVERS AND MISC GPU PATCHES,commit_signer:3/10=30%)
>>   David Airlie <airlied@gmail.com> (maintainer:DRM DRIVERS)
>>   Simona Vetter <simona@ffwll.ch> (maintainer:DRM DRIVERS)
>>   Luca Ceresoli <luca.ceresoli@bootlin.com> (commit_signer:5/10=50%,authored:2/10=20%)
>>   [...]
>>
>> So you are not listed as maintainer, and b4 seems to trigger separate
>> invocations, and both exclude non-maintainers:
>>
>>   scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nol
>>   scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-penguins --norolestats --nom
>>
>> I added you manually to the recipients list in the cover letter so you won't
>> miss the next revision(s).
> 
> And indeed I got the v3 in my inbox, and reviewed it. Thanks! :)

Thanks for your quick review!

I'm preparing v4 addressing some (minor) findings from Sashiko, and if there are
no objections I'm going to merge the first 19 patches (the one mentioned above
has been dropped).

Regards,
Cristian
