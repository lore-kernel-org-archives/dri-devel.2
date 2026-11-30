Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EC4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oUHGl6iR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A621710E5C3;
	Mon, 30 Nov 2026 09:53:49 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF48910E5C3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:53:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id AC84FC2AC64;
 Mon, 30 Nov 2026 09:53:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9AE6D6007C;
 Mon, 30 Nov 2026 09:53:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E4D4B11EA0D19; Mon, 30 Nov 2026 10:53:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796032420; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=eNndQFfKuUi0Dj2y37lK1QQiIaY2ULQcZq372Uqz9u8=;
 b=oUHGl6iR3Y4n4NbElzERxzZ2naBwkFpTAIds8DMfkHp85+/reaIDwJSx0eFVF+WhkjR98P
 KhMNBYM7rRlDZqi2+9MMK6/1FhmImfn97hP4IyYGSsrsQV904EDIojCaCtOPa8lSgvVzfC
 haW+4LpcvZiBdwh0aoi0GyuGVEzfzKE/MketqU1QNGPkyFQlpY3Fkm/wQmWj/iRiyAIABE
 E/zU/hHln3xt1Bxq+VpuXh4xFC1wOpTs/HszB2uCmcz0Lkuxs6Ne6+pTeiPUa0mQXrFK60
 wFLwKEe1FPZRx2jVqsIPVpQ5LkS+gP2wpfDD/+SlBDKE6eCNs5rjZDg0yl4xGw==
Message-ID: <80f86f05-c12c-445d-a7ad-e75888562081@bootlin.com>
Date: Mon, 30 Nov 2026 10:53:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v4 1/4] drm/komeda: Use the bridge connector
To: Luo Liu <Luo.Liu@cixtech.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Liviu Dudau <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>,
 dri-devel@lists.freedesktop.org
Cc: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 cix-kernel-upstream@cixtech.com, Wuyi.Shen@cixtech.com
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261130025520.766762-1-Luo.Liu@cixtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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

Missing the cover letter?
Also please send fixes separate from new features. This won't be merged 
in the same tree.

On 11/30/26 03:55, Luo Liu wrote:
> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
> 
> Convert komeda to that model, so it keeps working with bridges that
> have moved to the new one. The bridges komeda binds to in mainline
> support connector-less attach, so boards using them are unaffected.
> 
> Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
> DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
> display helper is enabled.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

