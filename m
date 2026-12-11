Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D15606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U1++u5PC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF3B610E85D;
	Fri, 11 Dec 2026 07:50:31 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9829910E85D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:50:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1514FC026F3;
 Fri, 11 Dec 2026 07:50:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E587D60223;
 Fri, 11 Dec 2026 07:50:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 99F0911ED0856; Fri, 11 Dec 2026 08:50:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796975416; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=yHvWYskdARglUDNsRMMud+l1361A83DmJk8Ckxog4lI=;
 b=U1++u5PCkdbI0c4bLcRPgd1CMUj4HU+hNsFvNcajOEmKRH/jzxsU+W4Gflu13+562PpTsu
 ct8BpdEHETvOXgCi+dT0wJs+7COm8hNZkRTM2Z8B7aOXpWsCCRo36rOh1S2tYaRZaktuv3
 Vf7VBgbm6VQncJ+cu+fVpMZtAh1EKsWhOu8TJrcKWnMV+3cz4swk1j55m2YsvQnIsWA6bV
 4eV+PRykb91zqcEH/DBHqLYLhFirEkqhkSnJc2LIP/t/de6Hnu/ys+JgLEykGxMGraWjfK
 Gz1SY8VoOmIMZddQ8DxQ7kjKi0s8DhLHo6hKtBJVGv5sMOXiDLPv2X7R4mTUwg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 08:50:10 +0100
Message-Id: <DNHQMAZ8U1N2.119Z37027AKVJ@bootlin.com>
Subject: Re: [PATCH] drm/bridge: ti-tdp158: stop using deprecated
 devm_drm_of_get_bridge()
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: "Archit More" <architmore303@gmail.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261211064810.26387-1-architmore303@gmail.com>
In-Reply-To: <20261211064810.26387-1-architmore303@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 7:48 AM CET, Archit More wrote:
> Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
> as deprecated
>
> Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
> store it in bridge.next_bridge instead of next in tdp158 struct,
> so the bridge reference is automatically put.
>
> Drop select DRM_PANEL_BRIDGE from Kconfig.
>
> Signed-off-by: Archit More <architmore303@gmail.com>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
