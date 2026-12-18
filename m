Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7216C606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AUAXQHvW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB4CC10E7A7;
	Fri, 18 Dec 2026 19:17:20 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5A2510E7A7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:14 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-5365f9a04c5so27038271cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621434; cv=none;
 d=google.com; s=arc-20260327;
 b=OQ2dONimuHTs4f6rjxlgN484mIpeloBtEEQtaIae2TVAWdsnb5gIke3AER7KYiTMJ3
 Vr5+vMnANdqBDXOsqt0BR10HBX3auTd4t32ZUwvs0s9pRO24J59laEl9ResVMuG0aIu0
 L96Vdt+Rz5YWOgOKnDcZ2s7Gb9rSDYjj35fsEE0jYWJRFzP7B88hZKIJbcXdZDm3BHII
 34bYt7bEeWHa/k2c6wGnQzUJ2WKEoeVNZ7iumlcoKrED60AhEYEnY4sdtZmk0V1GxwH5
 z7zd/Y/ri71Zx5P8vlaCEuprUyAw9uO0n1UfRii/NQBhLRIcvtWcehs4cCSDOZN4xp8n
 2CXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
 fh=wCDP3XJA3U7V0mQreecmABaGu0S9shOVD3RRwBjkcDA=;
 b=l+RdQZ3j5P6BSyGWamwmqpFE9Tm6AI6sLVz9KkJcenO3INryzr4/IAV1vldXBG5dRW
 ohWxfeQOQceC3+YpKSCxIwj42PXp/R1FLxpZ/fDZ5rlzWdYCJ9GFzzTiZQL+mjyNo9gU
 oR7XkhmTzgMUbNCNeaBGgcZguLseLAjSwa9GQVTJgu8pMk3ffnEeJE66kCCAcEOEE+K+
 /sevNePWd7sew7LiDUuj2C65vinLmA974anfTocvx41TCu7HJ/hJ6cOGZfX+0d/c3f7S
 0ei4afPFyzbq2UYqPecQJH0KAUX5xHLpHLQErHtOKFnqXcblTcnm4/mjH/Y9RguUBjSF
 5udw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621434; x=1798226234;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
 b=AUAXQHvWCplwY6o6ewi9fACrOzwcBUbejoJcyT2R/dSd3kNRz9MXS/srcDsTdQunJT
 dtoUCUw10BmOIb38pDUu2nk+rkFCAZE7LltnKAF0m2y12DqkiEY//y7eIOUnLd9cq1xP
 GWyII74grB1oksZ/9Ep3xL4TXk+fWSvew62kXvVbLZo0tG0Q6oG1rau7nGR3OSYIC+00
 GQfVZLOgY8XhE26p0ZJZ5w3QQB2RTH2UZYYJ4Kw6jA8R7bz8xWiwgqOOqf9pIQeSPwn5
 r0woUWqLIT6R6IgYRnPvbfR1Y15Fe1xEh2ngwpN9hsG3jZl8SWcCK4LqE2jzCoseHyKc
 b/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621434; x=1798226234;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
 b=DykuONr5eMyM2TdsQ71OPUh7T/sY4+BBpbwKgy1DahgAOIXO7GuT/SC77m7cd8oeej
 q72/uYPTx19TpYdSrsRcrk+GaSrNa50ZDHVxqBTjdDl1HMu/Llakfk6be41VKyb3+WgT
 GhNsnucoU8AsO12gTrxTltFY3rVaaEUU85X2dhhdpZhjZNyHRjagv4zAolsU0KQRj3wJ
 QdCDfDIVpHe5+SgIsyyeUwyevPifCUnu333rEocLrlR6w7Vo1yfVD2J1l7R/X0wIG/74
 3hcMMoj8wLZR13QpESJ38clLmZLee57KVnoYrDD4jTywm+00ukW3S6NGstVmHWdggPMo
 1WSA==
X-Forwarded-Encrypted: i=1;
 AL+hErGxbXqpKG29gr1PmZf+3FtHi9xuypxiZykqmJYXwYnFKXdFoQ8Z7bUDkvfTx2gGgnXBJP06sh4m0BU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHMwf1OKo/TJjgzxfC4bcJKi9YCE2A1QOEz869yHYcYGeXA/gP9
 4gleTsFrHG5byyJC7y57epanf6mwLCaUgNuK4tHRs0NH+cHjVH7K33i54lRp8yvv8/vJ1sLlW7Q
 kSw1FZOFr6USKj1uZqNxhjAAr6/FGrbTMlS0j8DPe
X-Gm-Gg: AZFdTZc3gvhoMPEMtCHu+j+rKxeUJy6P9QxE/vWech5kbnq8gZrp/4W375aaOzYbVN/
 dL0N55JwZBArpNBeHS8lp8DIfFCV0L/ULjO4qkZko056+eR1/CqeDC9Ekby1ktjoL8cVvdY1B7F
 hqCvrpgPp3scG2gYlxKTA91+ogx2p+EbqFlY/h+fosWlNPXnr2rmDMDhWfJdaDgfqkySXE3IV+0
 TMgXw3MBGQo28qpOBTdqQj3Ido7VKaXIU7BVt4nY+8GiyTWdhij9PZe8pj5XjBmQ9UYaJuPdN/u
 lg/zSC9p3FyuJKBLzrLX/AGAecc9P0l9aKCluQxWAEfS/9iWRnHEOfyjB+TeNeEZQBZVfsIt6wc
 57k98X6EWM82Ccb+XfD25/jjrr9psXlBu0svNt/J1CMKCydUPQ0aRso02Ubg0eYgpJrd2b8Oygq
 O96VQcNcIn3cxZCRWdb3N94rBMdHOBG0U=
X-Received: by 2002:ac8:5e0d:0:b0:560:52f3:4896 with SMTP id
 d75a77b69052e-56052f362a9mr105899581cf.18.1797621432621; Fri, 18 Dec 2026
 11:17:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:11 -0800
X-Gm-Features: Aa3M54rJEtOxIORyELmpfY8SqH-C-cRbSkeI_4ZF9M14r4zukzxQcJYQW_bv62A
Message-ID: <CAC0gqY6bKx1cKgLnsAi70yi-uAaPZFvMook-wSoW=3G4na8qvQ@mail.gmail.com>
Subject: Re: [PATCH v8 21/42] drm/vkms: Introduce config for plane color range
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:10 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +bool vkms_config_valid_plane_color_range(const struct vkms_config *config,
> +					 const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if (vkms_config_plane_get_supported_color_ranges(plane_cfg)) {
> +		if ((BIT(vkms_config_plane_get_default_color_range(plane_cfg)) &
> +		     vkms_config_plane_get_supported_color_ranges(plane_cfg)) !=
> +		    BIT(vkms_config_plane_get_default_color_range(plane_cfg))) {

Same validation and error-handling points as on patch 19: reject unknown
upper bits and check `default_color_range < DRM_COLOR_RANGE_MAX` before
`BIT(...)`, and check the return value of drm_plane_create_color_properties()
in vkms_plane_init().

Also, could we assert the default color range values in
vkms_config_test_default_config() alongside color encoding and rotation?

Nit: the four new getters/setters in vkms_config.h are missing kerneldoc
comments.

Thanks,
Mark
