Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5729606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KA7SLxQR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BA93112285;
	Wed,  9 Dec 2026 13:28:35 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A50B1112285
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:28:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 430194E4192C;
 Wed,  9 Dec 2026 13:28:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1634B601DE;
 Wed,  9 Dec 2026 13:28:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5827C11ED1754; Wed, 09 Dec 2026 14:28:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796822902; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=U25yEiNij0lfuhVglGKeJZXWJpcRypzb0piOWdpKaxQ=;
 b=KA7SLxQR6xqccWAFe4vHXT5Y8Imh92iDq5eld63poVaX1QTb0vyekdE1iRwbi0MFXch9lJ
 99ACUwg6pI5AkwvT5A2fpLGUebGfBShMZpKff7VMGvweRcYTayoKaWU9tdrk/s6xb8Tezq
 94Pu6H5U2IYsL9+vFJt+TIiAkHbddVBTUXdM1fwp8MFxRvDId5kovG/8bg0QcJQY5eAg58
 /pzgwb29EhqJZuMM2/iBWkp7OvXLfXKCkyuNQPTkgenY/hPXBccMty6+3XptWKoO8hKFWo
 1yU2stQysxnfwnp9MK7FbHBTYJ9gcg5+6R+s9Dv8uO0eFg+PSzPoj7YNBj5Scg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209090712.478143-1-oaroraetimis@gmail.com>
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
Message-Id: <179682289807.2752957.14542667601623158033.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:28:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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


On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
> drm_vblank_init() registers its drmm release before vkms_modeset_init()
> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
> canceled. An in-flight commit can re-enable a CRTC after
> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
> then runs on freed memory at the final drm_dev_put().
> 
> Call drm_vblank_init() after vkms_modeset_init().
> 
> [...]

Applied, thanks!

[1/1] drm/vkms: init vblank after modeset
      commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed

Best regards,
-- 
Louis Chauvet <louis.chauvet@bootlin.com>

