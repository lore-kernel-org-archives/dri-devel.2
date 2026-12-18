Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52339606A696
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoD1BEPO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EDDF113599;
	Fri, 18 Dec 2026 10:52:16 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE3B7113591
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:52:06 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso375950f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797591125; x=1798195925; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
 b=FoD1BEPO0Fxf8qvoUoO6GMxc/iX2KEVx5ivsNUhOTQ1bI2PQNpjIbcO8nkMFkfIw/G
 1MLHWWmjSih1kZg5d/y3mudpDbI+MSLzbNqnZwB+oNjEi6ejVuhZw1lDkn3Kf0vEiEHY
 vfhoYi/0yRHkvAaVmLIwUwfOTJ5zZLTXK34jbjwCTtg8w1gsnYkmPLNVXjZGH6Lmtdub
 I8K6bjCWq2nUd1E/8L8hI+1hMt2DDcvQixHc/0Szmo6vK+rQVxy5wgbIgLqw+4la+QiI
 A12aeQ9swQgQ0c8lfnaaJTSvIumaEdhxZvXKtQbV9ied7kr4V3Rw8fBRZo8MrQh7i4Of
 M5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591125; x=1798195925;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
 b=JRpeAoMJwku/Vekh6q1NwVIahWg9tq/Uqv4nEYmgvPgubXhVnYIf5Qp5MBeSIrxH+t
 mIdT5KVOsQKNfO/0/aHY2hdpDZamw+7U39GAHzzWrdMW0us7GIN0PGrnE0xJBeGNu4+n
 CwUFV0VTi7X8eStV35QeYEAXXskPJMA213KVfsKGdHmBBv6Rm/j9VUcQ/E37zy/V0Vmr
 gSUwsRi7gu0M++TEqR+ayrUYzyIH1yJdxAimyQ4qgr9oH9F4iOe1nUll5VDHc5j3JTJY
 AfXllizhjBTILvhXtdSgawe+dXWeXUUqrsNB+Tp4V8NzB/R5YTdArhKw5e6cgbkGlTRu
 Z1ow==
X-Forwarded-Encrypted: i=1;
 AL+hErFrEV6g+ezbmNyPIqOgRpS5hamq8qnT2vEd4FufdF6mHpXh9g7Yy/VRLs25pzdTfSm2a9b9v2Uz0QY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLQUMYPalo72U1ZhYAFxaFz7+y0/+x0QhcA+XZFcz9LqEDHIhS
 XmHnoe98WYXF1Ji4xJN/YYMyG/j6YoFdpMRkbaSusru9SxSI3zSNjJU4
X-Gm-Gg: AZFdTZeAxiSMCyjGcIKZyhCRgwzNR/x7ixkfdVyUAwbUbXf88qegpdcnRv9JWn7VXu6
 5OMFVRMp75UXZFBznTuYxiJGHx1cOncNuLoL6SppWQR31Nq+sdGWuPgvDAvPuqkZcbl+f2gTwL7
 NYN4FaxTQBofQECeNx1ymnkpuT3qu+V7FqfaVJBhW5g2Mm8P4e+ItaAfrYrHr4iAPF7ZeFb2yyW
 5rQKXMwmkQpPuJUghZMBWztPvDUyVqOgPsbjbFtvDWBnvb/NQH6aIs/GQR1kGNgQSlK2W2A4pey
 7dVSNliD+eKdxbvskBURZ58DaGsbMn02mhfxkFy8NL3/pjmMtXELCW8aHg5KG2UVJWdiHzu+0S9
 yoaA0z3N2dUEe/lg34IttxCDMCBdvzmyYjueEkurjoBqbevPJ7GXXQurrYJqIkwouX0lR/2tzGs
 uMRPBQZwKJ6pi2ofzCmCUCcCCLIpSAnBiKkP1uMwDsewZPz8mJNpnXMMhMs60hg7kyHwvjFCLGA
 yoqaVCHMlkUFI09ShalL3aso+Y5KznaA1bRHBcJ/jT+AtKCtD4qKmEBhvNtlXzLfk2cFk5O6w8N
 oM9DNLfE3KC0GXsTn33nXCS3gvB2Qvc9UcF+zOXoXmK7o9ZIQ4EAO/ra30j1t8IMrgXainZNdUJ
 lHw==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id
 ffacd0b85a97d-4eb83cae112mr13118230f8f.10.1797591125107; 
 Fri, 18 Dec 2026 02:52:05 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:52:04 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ard Biesheuvel <ardb@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Helge Deller <deller@gmx.de>,
 Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, Sam Ravnborg <sam@ravnborg.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, dri-devel@lists.freedesktop.org,
 linux-efi@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-embedded@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v8 1/6] drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with
 tabs
Date: Fri, 18 Dec 2026 11:51:55 +0100
Message-Id: <20261218105200.1179158-2-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The body of DRM_CLIENT_DEFAULT is indented with spaces, unlike every
other entry in the file. Use tabs, so that the next client added to the
list does not have to pick one or the other.

No functional change.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/Kconfig b/drivers/gpu/drm/clients/Kconfig
index 6096c623d9d5..8d8bc37ec9f2 100644
--- a/drivers/gpu/drm/clients/Kconfig
+++ b/drivers/gpu/drm/clients/Kconfig
@@ -114,10 +114,10 @@ config DRM_CLIENT_DEFAULT_LOG
 endchoice
 
 config DRM_CLIENT_DEFAULT
-       string
-       depends on DRM_CLIENT
-       default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
-       default "log" if DRM_CLIENT_DEFAULT_LOG
-       default ""
+	string
+	depends on DRM_CLIENT
+	default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
+	default "log" if DRM_CLIENT_DEFAULT_LOG
+	default ""
 
 endmenu
-- 
2.39.5

