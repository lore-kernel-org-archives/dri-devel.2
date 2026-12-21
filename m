Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B276606A69A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HwvbLKGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABD3310F56B;
	Mon, 21 Dec 2026 11:35:42 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43CBD10F56B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:35:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9ED5E1A1B82;
 Mon, 21 Dec 2026 11:35:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 73C7E60360;
 Mon, 21 Dec 2026 11:35:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6F4EE103C196E; Mon, 21 Dec 2026 12:35:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797852933; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=6LTOQo6InoTzT+hM9jNckBBbDTjyfBY+J+0wRQw0uZU=;
 b=HwvbLKGyitm8xURrHcV9uzTFO/99BLL712VB1/W4P7DcEEpL300OQ9bStcf/aUC8JECaXl
 nxxtQE2OVUAjlDPoFQ4sQSyFGzP7c5d9ftkVMii0CrWdNuju/zfdorpZYBeBgP1j2NVqWu
 3e7HdnMGZH8mK1yqtzzZ8JlNDkwFdAQBU9VI9UntKZEinbKfyNLCgRmeD1jc8T9oz2TEZ/
 +s2FbcmMeQcjMKp25hrDVwcgllEauNfLWxgxEyB7465u8Q4w/LZkGE3vwAvtmPVNDQd5Hs
 FVUM0X3QkDEqjbS5+SVxLHvMfgFiAQNzvASHjxI7bA2hEKZZoANKda091CZpxA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Kory Maincent <kory.maincent@bootlin.com>
Cc: thomas.petazzoni@bootlin.com, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
In-Reply-To: <20261208150657.357452-1-kory.maincent@bootlin.com>
References: <20261208150657.357452-1-kory.maincent@bootlin.com>
Subject: Re: [PATCH] drm: of: Fix drm_of_get_data_lanes_count_remote()
 return value documentation
Message-Id: <179785292924.107986.14413595413518664688.b4-ty@b4>
Date: Mon, 21 Dec 2026 12:35:29 +0100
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


On Tue, 08 Dec 2026 16:06:56 +0100, Kory Maincent wrote:
> Update drm_of_get_data_lanes_count_remote() return value documentation
> to match the drm_of_get_data_lanes_count() return value documentation.
> The drm_of_get_data_lanes_count_remote() is only a wrapper around the
> drm_of_get_data_lanes_count() and therefore returns the same error
> codes.
> 
> 
> [...]

Applied, thanks!

[1/1] drm: of: Fix drm_of_get_data_lanes_count_remote() return value documentation
      commit: 262cdc0d60f0f12083f457a639e25d89cd1e2409

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


