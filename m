Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184CE606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZgmG3Xx4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E9FE10E315;
	Mon, 14 Dec 2026 16:05:05 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45DD010F797
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 16:04:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id CCA5FC0A2BA;
 Mon, 14 Dec 2026 16:05:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7020760223;
 Mon, 14 Dec 2026 16:04:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E2887103C1B8B; Mon, 14 Dec 2026 17:04:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797264291; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=CB9GMhKPHVETMnVGYA/Y+IRPc/EJPHTl09EaOQ5OML0=;
 b=ZgmG3Xx4HLNkNLNYEXB6LqHRIjXjunEJ6/ldp2oB4Fnsqg8VN33zmM/qH9n33zdpT1hbl5
 /qRFJzUMqh+N5qB+i4A3/KmP+typyKAZxLg9nZ/a+7oAZrVamnlfq/ZTtKgYMsYzbsVcx4
 CMQtVJN66GeNyBkIMIRr2vAHav4bo/IKBZVySMw1Sc10Ui2IksAg0GmDYflnLDvPjOlaEw
 bnVo5kZsToJofOHVY+ouQgwI6Ho2eWSudhx/H7bdDsq0XypwpnU4Fu1kp7Fx4gyBh2UYiT
 qRQFTBP/SH5zwN3smV2rJOs7jgGrujcVdXEcI+kcpsjaaINOMgbPGXFcCv55SQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Damon Ding <damon.ding@rock-chips.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Andy Yan <andyshrk@163.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant
 plat_data NULL checks
Message-Id: <179726427760.265303.6101639863784816913.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:04:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 17:43:46 +0800, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.

Applied, thanks!

[1/1] drm/bridge: analogix_dp: Drop the redundant plat_data NULL checks
      commit: 4838cc2c41b5490b9c4e53fadba28fd946097495

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


