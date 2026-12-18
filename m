Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC5A606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3MONE9f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19B7311359C;
	Fri, 18 Dec 2026 10:52:26 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E473113593
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso14417855e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797591133; x=1798195933; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
 b=f3MONE9fzin53qrnLQJlmo55ZnnNbimTpFeFvrKhV0Zehy6eW22nro3dC95D31/g6z
 4t2nDYSCH7tSbsKi3ezpP3IVgQ8HdJIwf7pw9YZ+fRxYZXz9t+FBw+7Vh7xVAAi8efGW
 MEawtrM+DxrSvY2fflO1Kl8+RiI0X+GJWsBf28IDbIlfIz5rc1DNhkANUkYH2K9+/qV6
 4FOV2OgOkTw+hadeRGMWXsjPUR2WHxmodVARUlQSqXBcY9PkfuMD/0lwCQbLyfkJqD+z
 yZYhIFHijc/J4tB3vW4ICeJrmmbfV+DwpUnA/F8sSQWePhm/hyxMhwG9nuLIy3DmGPiP
 xawA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591133; x=1798195933;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
 b=qpE/dvVkzZv4mPdpje7U9/ugL/RMbAtZq2om8o841dTigxL0vm4Krktp6DH2p5Qhif
 GVEoonsYGaEC8sxmAOR+Q59BB1Zl62YeI05OZN2mZ7ck/lkb9X/3j16M1+VmqJX2NxKP
 ONoopdy/Zv2h8j3+AIMO1vZ9z6ZBaa8AoARIHQFFeHgyf6x5vriqqf80ZhQ4GK8sA9bc
 4HklNC7h+s6u7zhuh3AslC4n7/ly9DLZ63MG2Gj41M6btlJm2KGwr5eYMFB9+wEPv8jg
 PEbBn8IJMhaQteUkDkMZ+3Cxkslww6+9kAQYLJWfB4F6OAk+KbuFhHFIa5e76xd3KbYE
 LtAA==
X-Forwarded-Encrypted: i=1;
 AL+hErH/8Fs3eAmqZ+1kDJKnndJnoFwIO5lAidlOZoS6JDgqOePcm5qvKdgO1H1YDC9IhZSsrN+uz5YndVI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGF5rHdkchJZqsvGb2npfr3g5sVSxsB/pfHBNmyvVBaRZKSTQjH
 VjCup3iYzcyMaUK5ScsZkvq3mtfvMjlRxYb4o0n1QKHBiOpT6fSgHmyu
X-Gm-Gg: AZFdTZeqMYRTZtACyyY9VhP06vFBGypP6BYs9lLFKSffcuxbVzIPqxotfdDRctrjSeu
 U42jWBYMllPlYLZzSFrRrBSEJAvIMv0k7uMfS3ykGt3aJzP22mBc/qdW97tc9cQxNqsE6S6ukwr
 CBH4ZrZIH03je/eg/ow7ICWZluBn3KKpXkd9CdLp2yfD70kMzThRhBO0M7HS62IoKMWWK6t12jd
 mc4wC01TdlGWOcQd6vMXkaT9vZvN42q+OlQii0VwnojsV6W0K9dmhqAoUYGpg2ASgLGloX8vjP+
 dDbrsb34yei05b89bANNX7fw4dc63BuCzDO8BEZDrbQmRpB9EmLO9CkFDibrwsKtQDen6TWm0UI
 KAn25e8jdRGvPKOaZAMCZw4QusihNJeCzEcTWUK+dmV+fsU+U36L3mJJY5tVR20okSqUIm8J+oP
 USbdooPR9YjYca0bPf4p9akPtxL9aviHzr54R0LiqWmmXPu1+isSdzs8cEjpmQCygE8m3dqAkQt
 83H5yb+LWbm9+4FT5d6yDaFFyMV7LsOnZuwxqpxt950FSDLOpPqf7xq406PsATVhIY35BQh12Wx
 rN5U/l7hY5mJva8pVYBjl/M8+OO6k6JwiMBBZzPDWHUfI1AHkHRRzRpxjplVFHh+WE5xETQhYJu
 e/A==
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id
 5b1f17b1804b1-4bda5f6a0f7mr25207265e9.26.1797591132725; 
 Fri, 18 Dec 2026 02:52:12 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:52:12 -0800 (PST)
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
Subject: [PATCH v8 5/6] drm: docs: remove bootsplash from TODO
Date: Fri, 18 Dec 2026 11:51:59 +0100
Message-Id: <20261218105200.1179158-6-maximpedraza@gmail.com>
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

From: Francesco Valla <francesco@valla.it>

Now that a splash client exists, remove the bootsplash task from the
TODO list for the DRM subsystem.

Signed-off-by: Francesco Valla <francesco@valla.it>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index e6d36f8da086..5e987e18bfcd 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -756,23 +756,6 @@ See drivers/gpu/drm/amd/display/TODO for tasks.
 
 Contact: Harry Wentland, Alex Deucher
 
-Bootsplash
-==========
-
-There is support in place now for writing internal DRM clients making it
-possible to pick up the bootsplash work that was rejected because it was written
-for fbdev.
-
-- [v6,8/8] drm/client: Hack: Add bootsplash example
-  https://patchwork.freedesktop.org/patch/306579/
-
-- [RFC PATCH v2 00/13] Kernel based bootsplash
-  https://lore.kernel.org/r/20171213194755.3409-1-mstaudt@suse.de
-
-Contact: Sam Ravnborg
-
-Level: Advanced
-
 Brightness handling on devices with multiple internal panels
 ============================================================
 
-- 
2.39.5

