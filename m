Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD931606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zPHIxnHY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F46F10E90F;
	Mon, 30 Nov 2026 17:30:52 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F04110E90F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:30:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4E9DFC2AC70;
 Mon, 30 Nov 2026 17:30:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 257C06007C;
 Mon, 30 Nov 2026 17:30:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A935311EA03E0; Mon, 30 Nov 2026 18:30:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796059835; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=8ildEHKLk37jxdu4vVwe/0MNzTIJIzywbvPX9fZCG0A=;
 b=zPHIxnHYfj6lr39VmLYxqSsaDDfHSajAX3PuK20+/2+XYrLEG9j4u7xBZ3+NjHK3ltkW+d
 3eycpG7Q1vuXZV6QkipnLxA5oYXefwVJPvYRS2V5VCJvR+jt6XnIXCLzyluNfqDHyWQbeZ
 5q1X3qXAcUdAR2mWdDdsy/3GD+FzLJMhzfKKHKUNNsnRH1Q5VrR5lDYS45nkZ78MUb2QWg
 byHItUyyJscYZagt+y3lIzRunQbgh0526dmphuNHoRL8H3Muj6hqELy7xjWv0sRzivMlS2
 MK6i6Za8hwIsfKV7VixJ2HCncOxY86CjpWE+EMBx0GF5oVQT8ibIN84AbMRpIA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 2/2] drm/komeda: Use drmm_mode_config_init()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Liviu Dudau <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>, 
 dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, 
 cix-kernel-upstream@cixtech.com, Wuyi.Shen@cixtech.com
In-Reply-To: <20261130115213.843515-3-Luo.Liu@cixtech.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-3-Luo.Liu@cixtech.com>
Date: Mon, 30 Nov 2026 18:30:14 +0100
Message-Id: <179605981489.15431.6597478078060426403.b4-review@b4>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> drm_bridge_connector_init() creates the connector with
> drmm_connector_init(), which does not allow a ->destroy hook and registers
> its own cleanup action instead. Calling drm_mode_config_cleanup()
> explicitly drops the connector's last reference, so drm_connector_free()
> ends up calling a NULL ->destroy pointer. That happens on the
> komeda_kms_attach() error paths, and on unbind as soon as no other
> component holds a connector reference.
>
> Let DRM release the mode configuration: switch to drmm_mode_config_init()
> and drop the explicit drm_mode_config_cleanup() calls. The managed cleanup
> is registered before the connectors are created, so it runs after the
> connector cleanup actions and finds an empty connector list.
>
> The mode configuration teardown now happens after komeda_kms_detach() has
> returned, so komeda can no longer rely on drm_mode_config_cleanup()
> detaching the encoders' bridges before komeda_kms_cleanup_private_objs()
> walks mode_config.privobj_list - the bridges are private objects there as
> well, and finalizing them a second time when the encoders are cleaned up
> would corrupt the list and free their state twice. Since the komeda
> private objects belong to the pipeline components, finalize them by
> walking the pipelines instead of the shared list.
>
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

Based on your description, it looks like patch 1 breaks something and this
patch fixes it. Shouldn't the two patches be swapped, with this one first
as a preparation step before switching to the bridge connector?

Also, this patch does not apply due to a trivial conflict. Please ensure
you rebase on top of drm-misc/drm-misc-next before sending feature patches.

Otherwise looks OK.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

