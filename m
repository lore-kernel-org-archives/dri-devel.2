Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2DB606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rqMo5oKt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C91010F2E1;
	Mon, 30 Nov 2026 17:39:08 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F41E10F2E1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:39:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E4F601A17B5;
 Mon, 30 Nov 2026 17:38:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A8C0E6007C;
 Mon, 30 Nov 2026 17:38:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0AF9611EA0579; Mon, 30 Nov 2026 18:38:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796060334; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=mAp9WXXjMc7rbkpEa0VuDrFMDDxRWc9qUAjPHyRkIr8=;
 b=rqMo5oKtbWQoICTXIjE99VyHMtUZyRlE6a6Gq7SlKDe6kARbOh4uTgW2MUjI0R+I+YC6kJ
 sCy9otOUVPF+JIEQPUNvWWcsv9K39vFN2xKfwVfnITJOB77WdEr2VfUQ3jcDmgOX+g0vih
 2i2Y7WSMBSZHntCf8pHZNzJqsVkKqWnQvg1/GqwsHCfpfhzDKw/KllA58/kJe7Kbr3/bER
 7AKlQY+xe9d+yanY4oKKwREgmk5G3hLaRb/CvUXqb/CTYAeJICk7ycHNbkIHMSzJQdRrBC
 tAgVqGGZ5r7qkDvLdYLSw8t6Iaosa2bpXT6qg403XNf+YO6/CXB69cu3B6gZjA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 18:38:46 +0100
Message-Id: <DN8Q8ZKMYOXM.HQ5VXL2J3EZ@bootlin.com>
To: "Luo Liu" <Luo.Liu@cixtech.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Liviu Dudau"
 <liviu.dudau@arm.com>, "Russell King" <linux@armlinux.org.uk>,
 <dri-devel@lists.freedesktop.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 3/4] drm/komeda: Free the IRQ before clearing
 dev_private
Cc: "Ayan Halder" <Ayan.Halder@arm.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Kory Maincent"
 <kory.maincent@bootlin.com>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <linux-kernel@vger.kernel.org>, <cix-kernel-upstream@cixtech.com>,
 <Wuyi.Shen@cixtech.com>
X-Mailer: aerc 0.22.0
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <20261130025520.766762-3-Luo.Liu@cixtech.com>
In-Reply-To: <20261130025520.766762-3-Luo.Liu@cixtech.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 3:55 AM CET, Luo Liu wrote:
> The interrupt is requested with devm_request_irq(), so it remains
> registered until the device is removed and its devres resources are
> released. komeda_kms_detach(), and the komeda_kms_attach() error path
> taken when drm_dev_register() fails, clear drm->dev_private before that,
> while komeda_kms_irq_handler() still reads mdev from it. The interrupt
> line is shared, so another device can raise it in that window and make
> the handler dereference a NULL pointer.
>
> Free the interrupt explicitly with devm_free_irq() before dropping
> drm->dev_private. free_irq() removes the action and synchronizes with
> any handler in flight, so the handler cannot run afterwards.
>
> Fixes: 2cfb1981dd0d ("drm/komeda: Make Komeda interrupts shareable")
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_kms.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gp=
u/drm/arm/display/komeda/komeda_kms.c
> index 37388d45b31f..4fabe1aba25f 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> @@ -334,6 +334,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komed=
a_dev *mdev)
>
>  free_interrupts:
>  	drm_kms_helper_poll_fini(drm);
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  cleanup_private_objs:
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private =3D NULL;
> @@ -348,6 +349,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
>  	drm_dev_unregister(drm);
>  	drm_kms_helper_poll_fini(drm);
>  	drm_atomic_helper_shutdown(drm);
> +	/* The handler dereferences drm->dev_private, which is about to go. */
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private =3D NULL;
>  }

I understand this is a simple and quick fix, so it's kind of OK.

However dev_private is deprecated [0]. Would you consider improving the
driver to use the recommended practice?

[0] https://elixir.bootlin.com/linux/v7.4-rc2/source/include/drm/drm_device=
.h#L126-L136

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
