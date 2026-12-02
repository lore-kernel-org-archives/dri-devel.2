Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3B8606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a3XGLsRG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF8D810E62D;
	Wed,  2 Dec 2026 20:48:34 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08CA61124E1
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 20:48:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6479DC0133A;
 Wed,  2 Dec 2026 20:48:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 071226075F;
 Wed,  2 Dec 2026 20:48:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2B70E11EA1BDE; Wed, 02 Dec 2026 21:48:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796244500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=0ZEIK4RNnNKVupMmvpkM5OctAh5Z578I2NqId+NYOF0=;
 b=a3XGLsRGS2YxEXWAL3zc5IfWqBkjXv2Lgw9Qmn4sGysZVpTgWwnt8SdvShHdgnQ9cixr69
 qbdjNNARMTrpdtBlTbX1oLgbYgXdDf0p8U2Jxt45W28Dq2LOO+GqswPCZVVCDs8q8ML29k
 3wWy3d24KdEVcjcZZIO+gJZEJZkRh+wH1sltLHqYnm/LPSPSXCwCNOINZHwHHthPbTwN2X
 MQF+KjKh7YDtuiAu/7gQhXOYsNaPDbXfCXieUfjaIS+vj/XIOB4nz/36GwWvmPAA4dai45
 t0ECtIXiH2cwDi9WJTWGGSid7Wt2yGJ+vh3l6wiCXtSRnZBdY0Y+fdQYRjS+Pw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 21:48:10 +0100
Message-Id: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
To: "Sasha Levin" <sashal@kernel.org>, <stable@vger.kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove
 now-redundant call to drm_connector_attach_encoder()"
Cc: "Andy Yan" <andy.yan@rock-chips.com>, "Thomas Zimmermann"
 <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Simona Vetter" <simona@ffwll.ch>,
 <dri-devel@lists.freedesktop.org>, <linux-rockchip@lists.infradead.org>,
 "Sandy Huang" <hjc@rock-chips.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Samuel Holland" <samuel@sholland.org>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261129232003.1013697-1-samuel@sholland.org>
 <2026-12-01-1-daily-reply-0008@kernel.org>
In-Reply-To: <2026-12-01-1-daily-reply-0008@kernel.org>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Sasha, Samuel,

On Wed Dec 2, 2026 at 2:48 PM CET, Sasha Levin wrote:
>> As a result, in v6.18.65, the connector is never
>> attached and HDMI output on RK3588 is broken.
>
> Queued for 6.18, thanks.

I hadn't seen this earlier, sorry about that. Thanks for reporting and
taking action.

However I'm not sure reverting this commit is the right thing to do. Here's
why, and the alternative I'd consider.

First, I wondered why this commit has been added to stable in the first
place, being not a fix. Because it is a dependency for applying a following
fix, I guess (0259bf47f8f78297777c12f10e11c869fef51616 apparently)?

The reverted commit comes from a series of 41 patches [0] where:

 * patch 1 adds a call to drm_connector_attach_encoder() in common code,
   to avoid the need to call it from 40 different drivers
 * patches 2-41 remove the same call from those 40 drivers, one by one;
   the reverted patch is one of them (patch 30)

So this means there are 39 other patches doing the same oneliner change,
potentially needing to be reverted as well, in case their drivers have
similarly conflicting fixes.

So an alternative option would be instead taking patch 1, aka commit
dcad6dd16e87 ("drm/display: bridge-connector: attach the encoder to the
created connector"), so that any of patches 2-41 won't regress, if applied
to sable branches.

In other words: all of patches 2-41 do depend on patch 1, even thoug they
apply cleanly without. So when taking any of them, I think patch 1 should
be taken as well.

I'm available for any further clarifications that might be needed.

[0] https://lore.kernel.org/lkml/20260423-drm-bridge-connector-attach_encod=
er-v2-0-2ae6ca69b390@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
