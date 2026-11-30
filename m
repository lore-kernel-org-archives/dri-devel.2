Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4275606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z/jigAj9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 178CD10E8E2;
	Mon, 30 Nov 2026 13:27:34 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 906C110E8E2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:27:27 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 35528169C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:27:24 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 C99163F86F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796045247; bh=z5YBqDFVRVP5okACmEPpMS57LmIv1DRJTfLYmf7QZxQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=Z/jigAj9OZZzXmloWqP3zkDIMejLxtgcSR4X5RDRNF7vndM+G6IIlhON65Ts3hW40
 zvFy1L6KZMmQRhedFwI+hJtIyiJsi8vDYWSPd8yAWhpGfDz9h6nSaxZuJK+SDJ6dCm
 a2vKtJntm9SEcrcV2rfR0d142r8Gz5auWjOCHntU=
Date: Mon, 30 Nov 2026 13:27:20 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Russell King <linux@armlinux.org.uk>,
 dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 Wuyi.Shen@cixtech.com
Subject: Re: [PATCH v4 3/4] drm/komeda: Free the IRQ before clearing
 dev_private
Message-ID: <aw15uJebkYGpkzmx@e142607>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <20261130025520.766762-3-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130025520.766762-3-Luo.Liu@cixtech.com>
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:55:19AM +0800, Luo Liu wrote:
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

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_kms.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> index 37388d45b31f..4fabe1aba25f 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> @@ -334,6 +334,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
>  
>  free_interrupts:
>  	drm_kms_helper_poll_fini(drm);
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  cleanup_private_objs:
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private = NULL;
> @@ -348,6 +349,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
>  	drm_dev_unregister(drm);
>  	drm_kms_helper_poll_fini(drm);
>  	drm_atomic_helper_shutdown(drm);
> +	/* The handler dereferences drm->dev_private, which is about to go. */
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private = NULL;
>  }
> -- 
> 2.25.1
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
