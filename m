Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2D8606A33C
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=roX+fX1H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B5C810EA3F;
	Tue, 22 Dec 2026 16:25:03 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 054FA10E924
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:24:57 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ef97ca265dso554302f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956695;
 x=1798561495; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
 b=roX+fX1HONiGKvBZyE3IhfiKKyl6dGW6FeFSU4XUrDqm90RrNyTOfMM0DpFFaOnPx4
 PKpI8PKGZkC2Z86StAaSS/zC7f5PH1OMYW694pQMryiQ4BW14k0lCg6+R6vfr66DQfuJ
 4DYcIbkcgmGZb/dPWCopbHYRL4BA0IJxWMgwQFSkKuVh70og93saF6KpD4ebTicmY36y
 A4F8NzP3Dr+meojMxTNpmmhwWWKSwEQzslnp6XMsAA7Xajj2vZ3hfoC83VNcBCrlTM+X
 6/Sd9x9CpZbtVvkv9Cdlnpn37PqzOYKQAwn6VO3HYV6t14yIuOKuXIO6SX7tRDYdPVcn
 9OEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956695; x=1798561495;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
 b=wPBZKA58JsBVHOWi0A2khYdcHJFAABtkW5CRbyKt/6DmNXklZcCaz+ya7/ckJhih2T
 WgXh2BL7kLOIpzVH0IrcS4w57JYcUBW+ZnTf6wh6d5BEUpJhA7uz34ESiK/HR698CkAz
 ffxGeYmk3fY3jhmmuNEkz5pN8F5I4qN+QMCTxE48C9FXlZHXmS1/4juAjaBBfgv4PdKn
 p/YU1t4EJS9IGY3DdTNLsWs37bnh1wHMaw/mBTOOlbDBQ77f5BiDQGRJsQMNEF1VKh89
 UTxcBgfobvwxk8zJKBL2mvK4Ji7epnA2nfBaZ075hFclqZB9fEY5WIXeaGFqIKA9xq1S
 OahA==
X-Forwarded-Encrypted: i=1;
 AL+hErFlkbyEDfgM8rkHswD5VIsOvPpk2j4wycsMFUiZZthltdD7t7uG7OIEBjKBW4dr6FJTO3B5qbFEUwA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGh65L6JUoh+gI1JK19HtLJvo63H2hS8gHXaXN8HMWfwwMx3FZu
 BuAjx3i2c49rd1Rx6/UstWObe/3Yh5C04DhfVvLLIkqyu36xgL34TtNtB58kc0z1/k0=
X-Gm-Gg: AZFdTZdyVDPLICDTrvd2gwiRanoDkIlub1kUSYvXFIaAaFq+DCHfEkRe9p831ui3b1Z
 nrIPd6/v5mJPXGDMbWhZ7ehKiwPwIFQ4MxLLxEvoIKZrvNu2lnkaYJ7xQkSCbbK2NdHPbXW/con
 DhsXvYrBEE0JdAWLyecdw21ox+aBL2mm0mQhvHoImHoQVXHKYqL+zK1kCPuD/mJVV+LIY/xZGJ4
 cu2G7NnsMErYa9wNHjYZDYaH8zwYdvG+IfPdJt9WkTr637oqrszhOxGFbYFT2+M0tqpAqBmQW4R
 MNl8xNUsDKqSbxhRV+BS8obkASW8HpNlszfQekb6D+xeKIU4NfBC666AuBf200cIab6+m3QHdWv
 2chknCdUxK102vOkLaBSqvLBsVVuX4GUkE8SZRO+w+RiD8wtv8qpDzW58GIy+Rv7sj0T0fs7vzJ
 zsGBFRnU1gCfuODGsoAwfzUGpRg1QlqnrE8du8bjj88iFUB9MNYQwiyyg1C00uHLLMBVuIxdea+
 H4IE7jjPtYtRwQ4HxlY1SXjcYmVcvBTtRKt+kMmM7hDJ4pAUVuskyCmKJC7Xkld6Q2W9IgrBc9d
 SElzTFr15sc7KQcqSdFYf4OXjWqRTDUgjbm9BcO6hhvQDefVSEOovVCNEzC4frB7uqd8i6wjRxp
 8xrk=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id
 ffacd0b85a97d-4f00dbfd842mr5320152f8f.18.1797956695414; 
 Tue, 22 Dec 2026 08:24:55 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:24:54 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>,
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>,
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>,
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org,
 kernel-team@cloudflare.com
Subject: [PATCH v6 01/10] drm/locking: Zero the contended lock backtrace buffer
Date: Tue, 22 Dec 2026 16:24:42 +0000
Message-ID: <20261222162451.986282-2-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

__drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
stack depot save failed, the handle is 0, nothing is written to the
buffer and drm_printf() prints uninitialized memory.

Allocate the buffer with kzalloc() so a missing trace prints as an
empty string.

Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended locks without backoff")
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index e14814c30d8c0..c8efa89c69daa 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -98,7 +98,7 @@ static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 	unsigned int nr_entries;
 	char *buf;
 
-	buf = kmalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
+	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-- 
2.43.0

