Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE796606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b3wzWC8D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C2FE113420;
	Fri, 11 Dec 2026 14:15:53 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 101A5113420
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:15:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E76F9C000A4;
 Fri, 11 Dec 2026 14:15:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EE93B60223;
 Fri, 11 Dec 2026 14:15:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 50C3211ED00A6; Fri, 11 Dec 2026 15:15:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796998543; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=NOjB+kywbHtZ/a0BobiZo4XqWTH6YSpWtAvCHUiYgQ4=;
 b=b3wzWC8DV3I3+3OKZcm4gB7el9+gdX+atdiSZBL+R5h3SBt8igjriaEhlYlTKFXUsbgpWg
 oHBT82zQXMlKHH6jRmSgjXCuXw96r1QBd8pNBCJHuuiU/SiGOEpE9trRcfYZkpfwfqhdaI
 tfBqEenwsTfbRjUfuxVmErlMEUIKdYjWfJkbzdoQo9J95MLGrDadW6uBYb4mEXq5hkXb80
 qXJjIGQTYzUmkTlDauaM99qdgR59q2j8QODslMpRnsKEvo4QlbrnDMsqLANapzJslIyHiR
 CbgJ1I9qLzKFFQnV5hrWrU+alwRehdgR+2nKdKwvEopOOUTrCU2jeX4FL4fVvQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: dri-devel@lists.freedesktop.org, Karthik Sarvan <karthiks1mail@gmail.com>
Cc: tzimmermann@suse.de, melissa.srw@gmail.com, simona@ffwll.ch, 
 oaroraetimis@gmail.com
In-Reply-To: <20261107090238.18181-1-karthiks1mail@gmail.com>
References: <20261107090238.18181-1-karthiks1mail@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: Set preferred_depth to 24 for XRGB8888
 default
Message-Id: <179699854186.1336590.11917647005852405982.b4-ty@b4>
Date: Fri, 11 Dec 2026 15:15:41 +0100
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


On Sat, 07 Nov 2026 14:32:38 +0530, Karthik Sarvan wrote:
> VKMS defaults to XRGB8888, which has a color depth of 24 bits stored
> in a 32 bpp container. Setting preferred_depth to 24 reports the actual
> depth to userspace (such as Xorg) via DRM_CAP_DUMB_PREFERRED_DEPTH
> rather than returning 0, while keeping the fbdev default intact.

Applied, thanks!

[1/1] drm/vkms: Set preferred_depth to 24 for XRGB8888 default
      commit: 588d1f7a3bab76685804278dd95352f3ef9b8ac7

Best regards,
-- 
Louis Chauvet <louis.chauvet@bootlin.com>

