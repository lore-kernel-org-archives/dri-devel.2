Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5417B606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ot1d5ydf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99BE610EF28;
	Thu, 17 Dec 2026 18:03:40 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7A2210EF1A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:03:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id AB8AB1A1B0F;
 Thu, 17 Dec 2026 18:03:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7B7AC60439;
 Thu, 17 Dec 2026 18:03:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 32BB0103C1285; Thu, 17 Dec 2026 19:03:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797530611; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=7P1OxhlmFGvZRMt2/2KDlBf2KYLOI3GulI+U5Iv9YzU=;
 b=Ot1d5ydfOVOGFXfUDE0AeNiqJkaH/Gf4Nh3fxTI8+sfMd8SHDMjg+pQOSxuNUe9N7nmaw3
 5GcfOuKAfuEUQCMvjkF5YQ+oz+4Q9Dxua1spQJmNKhR5QuSFQpsBYU/uZcTaMlqbjo6g5j
 H7lxDzeo9EbbQ0SWKuPuCdc6X18pccqd0H+01Id7AETTdlKFiUqhDj0xJDocbaO56zRc59
 ZkOC1EtBR/sAbYG5pFd9CRJcrlG+rB0q8sCBAnhI2XLsqQ5HK7fciOQKCeqiIUJiiGAXNG
 IStrr5XDxZrlyY7wBXG1UjcFwDuWNdqT/OTg0iVsPkedxInUT6yn0BnFG3yVxQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 11/24] drm/connector: Fix comment in
 drmm_connector_hdmi_init()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056176.816964.2875101421285055443.b4-review@b4>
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

On Thu, 17 Dec 2026 15:08:44 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> The comment related to the computation of maximum TMDS character rate
> refers to a non-existent caps->max_tmds_char_rate, a left-over from the
> early stages of development.
> 
> Update the statement to reference hdmi_funcs->supported_tmds_char_rate.
> While at it, replace the incorrect "determinate" with "determine" in the
> same comment block.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

