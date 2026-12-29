Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4637606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PTFXQ93G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B6A510E7D7;
	Tue, 29 Dec 2026 09:57:44 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F30610E7D7
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:57:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 729D51A1C90;
 Tue, 29 Dec 2026 09:57:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 46E7E60772;
 Tue, 29 Dec 2026 09:57:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6A12A11550051; Tue, 29 Dec 2026 10:57:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798538255; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=nLzPzEuFaVidT3a707oqXbIx7bVefcvidDlyOmXxseI=;
 b=PTFXQ93GYKbvNaAsEdt8R6Vgee/bDvJd60fRfm6svv8mqEUeLfUA8INi++jkJ0i4vk6uVo
 G1O0HDGLHnZTewhZgf8L4kyn+fS1xEPM/ZY+PQchmRfAWlRp1TwzMdYO3qUml4PljLioEd
 w05Wi8RhvY6TG0Angml9UyOs0PK1u1JqUV/Q2Dk11MWZElh74WcQa88W8Z2kC5b6OOG5wr
 RoiSHSgpcid2iapt+UCqb06cKGKKM58ysk4jZW/jYDagcmEHNFCgaQt1PiBo1RJUMTyn7Q
 sXXb7512Ah/NfI91KEvqqOH0n4J39lumg3y0ctL+qPHR+UpUc7wigzRnw1Z+vw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 10:57:28 +0100
Message-Id: <DNX4LL453RUB.1ZVM9P9WPUATI@bootlin.com>
To: "Dominique Belhachemi" <domibel@debian.org>, "Andy Yan"
 <andyshrk@163.com>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Dmitry
 Baryshkov" <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 "Robert Foss" <rfoss@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per
 I2C transfer
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Michal Wilczynski"
 <m.wilczynski@samsung.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261214202652.12746-1-domibel@debian.org>
In-Reply-To: <20261214202652.12746-1-domibel@debian.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 9:26 PM CET, Dominique Belhachemi wrote:
> The segment_addr and ddc_addr fields need to be reset per I2C transfer
> to avoid stale values. The reset wasn't required on simple displays with
> only one segment, but modern displays with two or more segments end up
> with corrupt EDIDs.
>
> This was found on a StarFive VisionFive 2 SBC.
>
> Signed-off-by: Dominique Belhachemi <domibel@debian.org>
> Reviewed-by: Michal Wilczynski <m.wilczynski@samsung.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
