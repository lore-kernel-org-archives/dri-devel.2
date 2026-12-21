Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BD6606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUbFFrAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C86E10E240;
	Mon, 21 Dec 2026 11:00:34 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19B5D10E240
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:00:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0CDA71A1B82;
 Mon, 21 Dec 2026 11:00:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CE8C460360;
 Mon, 21 Dec 2026 11:00:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F19E5103C1824; Mon, 21 Dec 2026 12:00:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797850824; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=NH5T72aU9ur7vjqx4KwHxDH5vtTfAshNMHGyRZhif1k=;
 b=HUbFFrANzHXjLSqMgiUjtevvFu8xEaFfgsuMbypl9B2n3iouG34ky5enFF1V+MmlpujbYl
 94oc1zyMtsSBeQxlLh6d5AcdzimiyO1S+1aj29AmsFJmO1H2rShWrlzLQAF7fVlO5b4mZR
 DCpPmCi66oecwKi/Vrd6NVeie+FsbxR1eh/g9abo5xBbcFyimfxJbzoRidYklQSLVl6BaL
 tl7rTA2sA69Oqezy6nmfcFmsT0pJRLUxEwiuAWPKJW3GoQ/eKmYAWl5puhJdQb2P2NHIKN
 /gW7hggZtqYh8okS2c4DAGcvB74ITcpOlPa0zD0IVT3T3LClfE0HkHlNtUKfnQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drm/tests: bridge: check the bridge chain callback order
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Daniel Stone <daniel@fooishbar.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
References: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
Date: Mon, 21 Dec 2026 12:00:16 +0100
Message-Id: <179785081686.13337.481693083408829197.b4-review@b4>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 14 Nov 2026 20:32:02 +0100, Oarora Etimis <oaroraetimis@gmail.com> wrote:
> drm_atomic_bridge_chain_pre_enable() and
> drm_atomic_bridge_chain_post_disable() document the order in which a
> chain's bridges get their callback called, but nothing tests it. That
> order has been wrong before: commit e18aeeda0b69 had to fix both
> directions at once.
> 
> Add a KUnit test for the example those comments give, and for the chain
> where no bridge sets @pre_enable_prev_first.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

