Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADDC606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix/bkcE3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED18010F38A;
	Fri, 25 Dec 2026 09:34:42 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA4AF10E02D
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 19:08:40 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1165713f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798052919; x=1798657719; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HK0fin5RrICFFXt6PW8ntMpFDXFm+D4SQ7wUKmF7jPw=;
 b=ix/bkcE3RX7wd5dmQA6ACAENggdB+8vYhvY89VN1ROMMP+PZb+rj2lIqZlrvMicKpP
 BtK5bz3W3cBEU4e5J3u5o0Qhrhta/0MqnhI3KKNWFxQuq39XlatLfOD1h+JosDPrer41
 eFU+N52LbtFJKRBm3EcpRqBsMaht57smWcYl6Qfn98A9fum/+cjX4m5xMYleDgecJN7h
 oFue2DhXNymtkb6VZD2llsxM+vQ5Q7lB/KcuWgVTGq8JRqnyRIu/Df/mzuYKpyubUNHu
 QHad0AiP+RRg+ztE/LY9OWAbn52SKse6Gh4zm7u70IxOT6jeCeKdZ+h0ygZWQIEdAg2g
 0Kcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798052919; x=1798657719;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HK0fin5RrICFFXt6PW8ntMpFDXFm+D4SQ7wUKmF7jPw=;
 b=LKcbqDMbAqx/P3TXoXiJFhuBSFNXWXz/lABwAGknd62IA6F11uycDBfLuV8RWRUJC5
 OVePIN9WKwztWIjkl0JkGq7LcfxVjcv0uuoy+qoc8+z8wFkddOHhQjqX2p3eHqlEZC5S
 Drm9B4o1a8hef+VDpJnb1mCesJ973Q5/xN4Av05aJ/IUx7lE0HCO/mdDIMPUxk/+qtMj
 nVNxJLCMaKGOkrr5AOotsdx/Eb2Gg8+efrWs03cQlrSQ4hy6i8U6IM1uSvQYu/NMczDR
 tZ08yIu83efIQ0rPn3iQzhXo9RyjFBNvJlHqXjVHNMbtqC7fMMN+RIFygSeBZYmbmz8a
 TmyA==
X-Forwarded-Encrypted: i=1;
 AL+hErHIN5Jzc46+yOHbBoWEyunkzfagFBwnw7k35MphNuOyKNkLqZeYWR+zfds1V5rJl4eYPSjsfwGQWz0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzBZf4Yn21WHzKNQNwXqqPlvFBiXh7Sxf9C08yhKZkXb6AhKTO
 nvOlAYA80HxjfMA6Pjvl11iUEA4izb6s/TYmFePrCJ4oLwvw1q4Qc9JO
X-Gm-Gg: AZFdTZcIcq0hXHTREoLkQmwuRudpc3UaI2lzW47ZPd7La7nV928sSwFHc3iJDAX7EmW
 xQjQeUHoclch4TLL9+NSPtn67n97LVlWshsZqe12GKD74iAEWwL6dZfzd7BbcU1pgalz2LzXsOj
 5ocoOFHiC/Fj+SlKpJFPe/YYbIVAtDh93QQuNKXtpWmfcsk9z7OoZEAnbZgbHuuu12rSBYn11ii
 /3FX26rmwo3NEw4p5/CAOmenKD+fFo62LJI2IlYGHw59WOttCBvmWyAP083xBXtXBEQhF+MdtPV
 7u/myKHULb+kJqogs0s7h1H+NepN8+VtU+uLa2bzJaXFz6sP3STIj2bW36a06U4lzGfBP+Nmye8
 vFjTWCcNS2b6XJLjIVdzoXhX+WSfJlPbfNRWYqzNcJpFcw0KxTk6zqak1+fB9kLQa1rtqWTJzeg
 5FQ7vbON3NylUQQch0WF4QEzH8JA1JtjI2pTFRF4ze/1Dno1P8cOx4e+/D9NOhmGcw7uPYj89DN
 s0HrsMQ3LFgHQG6Zkww/uRB8hftDLcexzbiZRnkkHSDotsX/fqKKomA65ZfPE8OMIV/UPiO/5KM
 gP7cvhjycTKo5Nm7LaJ52bOgq/j4wTuJivRZY3I+K6ISrw73d6oGjxL3y/cQWy3GxsPS4o6EadP
 dZq6spBy4BTGHwhJQdUfWrPY9S+wW6tHQ
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4f00dc052a4mr9954546f8f.30.1798052919009; 
 Wed, 23 Dec 2026 11:08:39 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at.
 [217.149.162.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e47cc58sm7632121f8f.36.2026.12.23.11.08.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 11:08:38 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, dri-devel@lists.freedesktop.org,
 linux-doc@vger.kernel.org, Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] Documentation/gpu: todo: remove completed
 drm_simple_display_pipe item
Date: Wed, 23 Dec 2026 20:08:34 +0100
Message-ID: <20261223190834.102319-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All DRM drivers have been converted away from

struct drm_simple_display_pipe to regular atomic helpers. Remove the

completed TODO entry.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index a437ae5c71..e6d36f8da0 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -29,23 +29,6 @@ refactorings already and are an expert in the specific area
 Subsystem-wide refactorings
 ===========================
 
-Replace struct drm_simple_display_pipe with regular atomic helpers
-------------------------------------------------------------------
-
-The data type struct drm_simple_display_pipe and its helpers were supposed
-to simplify driver development. Instead they only added an intermediate layer
-between atomic modesetting and the DRM driver.
-
-There are still drivers that use drm_simple_display_pipe. The task here is to
-convert them to use regular atomic helpers. Search for a driver that calls
-drm_simple_display_pipe_init() and inline all helpers from drm_simple_kms_helper.c
-into the driver, such that no simple-KMS interfaces are required. Please also
-rename all inlined functions according to driver conventions.
-
-Contact: Thomas Zimmermann, respective driver maintainer
-
-Level: Easy
-
 Remove custom dumb_map_offset implementations
 ---------------------------------------------
 
-- 
2.53.0

