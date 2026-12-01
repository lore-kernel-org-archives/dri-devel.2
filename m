Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EC9606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tWlJmAC0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFC1B10FB3F;
	Tue,  1 Dec 2026 17:24:33 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2297C10FB3F
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:24:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 00B7E1A18AB;
 Tue,  1 Dec 2026 17:24:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BE38F607FC;
 Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 89CBE11EA27B9; Tue, 01 Dec 2026 18:24:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796145859; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=2lTTW55AZwn5qzO48m5Oxv4ocH+tJyqKNFzvLa66Twg=;
 b=tWlJmAC0zNgxb2O/OBZt21OCjr0goOQmWRnI8VTtaVCqdaLycESs7GWLi/eBD6siDjt0Fx
 p1tFv78EguL356CsaN5HTVwBLKDl693TS79AVfBHJEOhEtIqwxV1r5PeGMgWXk0ELT2/8p
 sGnqwspQq8EUqIL9hZK4uQ4TRnjt5xCfUVGDA/W5EiGPko1F/n2iRISafw1Qq21iGozdIC
 irmb4vmcxgnfpjez4b2el/HJbMrtWkpHgJVqEdwRoWf8VBtrmPuUNErkBiOc0c/ci+F9nC
 FSw4qIt6oRipFCUys335zMfpCobFzTUXIsrwWxlVsRruVagXdC0ReyYIHEQ4VA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 18:24:05 +0100
Message-Id: <DN9KKAHI2OOA.3U08E3R4PJ4UW@bootlin.com>
To: "Damon Ding" <damon.ding@rock-chips.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Heiko Stuebner"
 <heiko@sntech.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant
 plat_data NULL checks
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Marek Szyprowski"
 <m.szyprowski@samsung.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Sandy Huang" <hjc@rock-chips.com>,
 "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <linux-rockchip@lists.infradead.org>, "kernel test robot" <lkp@intel.com>,
 "Dan Carpenter" <error27@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 10:43 AM CET, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
