Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123A9606A693
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MPUUolQ+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 621DC10F011;
	Thu, 17 Dec 2026 18:06:11 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58AD710F011
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:06:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E927F1A1B08;
 Thu, 17 Dec 2026 18:06:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AEA8A60439;
 Thu, 17 Dec 2026 18:06:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6ECF7103C1126; Thu, 17 Dec 2026 19:05:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797530757; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=o72b6E3xTrzsyaG9uTV8y7YrEEu3WoS9VCew5j1QOiQ=;
 b=MPUUolQ+efYs9d4RuwJMGWRFZXw2VG07Xto3gkD07HMMcBuIFy8dz/LoWIOa+2sWNTNvzk
 SiZg/kw08cAymAyV1Q1izhJBTjs06BpwavSLug+0hDM1m4RJh8PWj2kCSpcjotzfmf368o
 wd8c1q7Ns8+Xo7cvy8j7tTW+wv1HWCpZ5hZMFOXTOxP8lyFrnyoZIaI1WMDgTL7D6osDaE
 wdDzckqKWQMF7ErKpw2+IzgHuhKPWLopOIMSx9JubIIyVS20euGvCzfG61xkWnl5shEhIW
 +fdrDTsdwdcCA2aB0+0yHCUmtms7DycLKYjMX4LqjHnSAJlH1a6VBORJQZ34Pg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 19:05:45 +0100
Message-Id: <DNN7GWGWVQ9U.2RVJH0YD8D4TH@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v11 68/74] drm/connector: Remove drmm_connector_hdmi_ini2()
Cc: <kernel@collabora.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-sunxi@lists.linux.dev>, <linux-rockchip@lists.infradead.org>,
 <linux-fbdev@vger.kernel.org>, "Diederik de Haas" <diederik@cknow-tech.com>
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dave Stevenson"
 <dave.stevenson@raspberrypi.com>, "Dmitry Baryshkov" <lumag@kernel.org>,
 "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Chen-Yu
 Tsai" <wens@kernel.org>, "Samuel Holland" <samuel@sholland.org>,
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, "Raspberry Pi Kernel
 Maintenance" <kernel-list@raspberrypi.com>, "Raphael Gallais-Pou"
 <rgallaispou@gmail.com>, "Sandy Huang" <hjc@rock-chips.com>,
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Andy Yan"
 <andy.yan@rock-chips.com>, "Algea Cao" <algea.cao@rock-chips.com>, "Daniel
 Stone" <daniels@collabora.com>, "Liu Ying" <victor.liu@nxp.com>, "Phong LE"
 <ple@baylibre.com>, "Helge Deller" <deller@gmx.de>
X-Mailer: aerc 0.22.0
References: <20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com>
 <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
 <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
 <61fd4422-0cd1-4bbc-9ad2-a30d773ccae5@collabora.com>
In-Reply-To: <61fd4422-0cd1-4bbc-9ad2-a30d773ccae5@collabora.com>
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On Fri Dec 11, 2026 at 6:43 PM CET, Cristian Ciocaltea wrote:
> Hi Luca,
>
> On 12/11/26 4:30 PM, Luca Ceresoli wrote:
>> Hello Cristian,
>>
>> On Tue Sep 1, 2026 at 8:51 PM CEST, Cristian Ciocaltea wrote:
>>> All callers have been converted to the new drmm_connector_hdmi_init()
>>> signature.  Remove the transitional drmm_connector_hdmi_ini2() function=
,
>>> its declaration, its EXPORT_SYMBOL() and its kernel-doc.
>>>
>>> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS,=
 Rock 5B
>>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
>>
>> Any news about removing the old drmm_connector_hdmi_ini2()?
>>
>> As of current drm-misc-next it is used only by tests, so I guess the tes=
t
>> need to be converted to the new _init() API first. After all, testing a
>> function that is unused outside of testing is pretty useless, isn't it? =
:)
>>
>> So I was wondering whether you have a specific series to do that.
>
> Yes, this is handled in [1].  We could merge the first 20 patches if Maxi=
me is
> happy with:
>
>   [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject connectors lack=
ing HDMI funcs
>
> The remaining 5 patches are just tests that need R-b/A-b, and some of the=
m have
> a runtime dependency on a couple of commits from drm-misc-fixes that have=
n't
> been merged back to drm-misc-next yet.
>
> Now I'm wondering why b4 didn't pick you among the target email recipient=
s. The
> only bridge-related changes in that series are for
> drivers/gpu/drm/tests/drm_bridge_test.c, so I've just done a quick test:
>
>   $ scripts/get_maintainer.pl --file drivers/gpu/drm/tests/drm_bridge_tes=
t.c
>   Maarten Lankhorst <maarten.lankhorst@linux.intel.com> (maintainer:DRM D=
RIVERS AND MISC GPU PATCHES)
>   Maxime Ripard <mripard@kernel.org> (maintainer:DRM DRIVERS AND MISC GPU=
 PATCHES,commit_signer:7/10=3D70%,authored:4/10=3D40%,removed_lines:114/120=
=3D95%)
>   Thomas Zimmermann <tzimmermann@suse.de> (maintainer:DRM DRIVERS AND MIS=
C GPU PATCHES,commit_signer:3/10=3D30%)
>   David Airlie <airlied@gmail.com> (maintainer:DRM DRIVERS)
>   Simona Vetter <simona@ffwll.ch> (maintainer:DRM DRIVERS)
>   Luca Ceresoli <luca.ceresoli@bootlin.com> (commit_signer:5/10=3D50%,aut=
hored:2/10=3D20%)
>   [...]
>
> So you are not listed as maintainer, and b4 seems to trigger separate
> invocations, and both exclude non-maintainers:
>
>   scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-pengui=
ns --norolestats --nol
>   scripts/get_maintainer.pl --nogit --nogit-fallback --nogit-chief-pengui=
ns --norolestats --nom
>
> I added you manually to the recipients list in the cover letter so you wo=
n't
> miss the next revision(s).

And indeed I got the v3 in my inbox, and reviewed it. Thanks! :)

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
