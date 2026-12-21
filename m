Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72996606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AGYybFof
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D12AC10F5FD;
	Mon, 21 Dec 2026 13:05:52 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CB8910F5FD
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:05:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4299AC10B72;
 Mon, 21 Dec 2026 13:06:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id ED11C60360;
 Mon, 21 Dec 2026 13:05:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5F013103C10BC; Mon, 21 Dec 2026 14:05:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797858342; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=zdrW1SD2WnDt6fX4sjhhOU6botgM3XXvYscOvpQOKyE=;
 b=AGYybFofAKlbaCMXmJZ7DK10yyesDPiL83ffW977LJdKLPVfU9CWvt0cMGvLiZkFNr8hKs
 8Jjy8r6f3bJPi4qUJU4Y9AwhfOKFXOgLb6mBTDmgFMUuOeL40P/MZ8W67B6eKxj9gVSG40
 UAU2mIgsea3aOKxMORbWIdTzmc/H+koNK+p8yN8tHdUtgspCNqGpF4d5MDWDdNJV8mcuXv
 NSU/wZdr++0kp+A89n6k9jhaxoR7U6NcB3XiGwKEkVh7hSIesySTULU2MuiCzmF4zymYfc
 5GcHx4IgmSC9ntgKRfGBTUHa35gxcNczl6cyeo31KA21Qe5GTs6AUL8iqjghSw==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit More <architmore303@gmail.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211064810.26387-1-architmore303@gmail.com>
References: <20261211064810.26387-1-architmore303@gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-tdp158: stop using deprecated
 devm_drm_of_get_bridge()
Message-Id: <179785833791.209239.7171464894740135361.b4-ty@b4>
Date: Mon, 21 Dec 2026 14:05:37 +0100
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


On Fri, 11 Dec 2026 12:18:09 +0530, Archit More wrote:
> Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
> as deprecated
> 
> Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
> store it in bridge.next_bridge instead of next in tdp158 struct,
> so the bridge reference is automatically put.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: ti-tdp158: stop using deprecated devm_drm_of_get_bridge()
      commit: f05233fa66468635cbc88fcd024bedab199f7e96

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


