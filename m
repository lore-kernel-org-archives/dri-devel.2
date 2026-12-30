Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12FD606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZFE4yXiE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A68A10E26F;
	Wed, 30 Dec 2026 08:44:39 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 812B710E26F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:44:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 176BAC1602F;
 Wed, 30 Dec 2026 08:44:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BE0D4604C9;
 Wed, 30 Dec 2026 08:44:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 59A1D11550051; Wed, 30 Dec 2026 09:44:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798620268; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=tYNQ81d9fscnggTu+laQsetkJSyGHpJgVGoE8fhj1O4=;
 b=ZFE4yXiE6WZHKOQbnINT3Hs4lX98CFN/UeJ31I5SwQZg9/3rgC190J3xqY2e5FJtbLKwpD
 PU7mik7N96RN9mzZ5QTj6reBXqGycMPTGgFF9v0L8zaNb2gLvT2vKR55Gs9Tyr1Ac0zbrL
 dq9RnJdb/QBTAcF+jimUyQRR++MUkKgHy5MsdtTpkZWNTwEUV+ZpQTj9KkQ6JOMi+OXT37
 1Gj1PyodjdftY1Z0CIWDgVowH9HzLbL5Q6glBuhrfF2+Gi7VYy6CR3pIzPNtfFw7DWWc0w
 HKGp4WrLtTf4KCVPb2NYmu9bmrlnfZgxj+CWVdr28B9GJ/4lwuULBDkRHuoD6w==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
In-Reply-To: <20261217085405.1680893-1-m.szyprowski@samsung.com>
References: <20261217085405.1680893-1-m.szyprowski@samsung.com>
Subject: Re: [PATCH v2] drm/bridge: Create the private object state before
 calling attach
Message-Id: <179862026328.388268.4581307431048594771.b4-ty@b4>
Date: Wed, 30 Dec 2026 09:44:23 +0100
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 17 Dec 2026 09:54:04 +0100, Marek Szyprowski wrote:
> drm_bridge_attach() initialized the bridge's private object, and thus
> its state, only after the bridge's attach hook returned. An attach hook
> might trigger atomic operations, for example by registering a connector
> on an already registered DRM device (which sends a hotplug uevent) or by
> attaching a downstream bridge, which can therefore run while the bridge
> still has no state.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: Create the private object state before calling attach
      commit: 24fcdd33b72fbad4f4f0c479771d171d401c309d

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


