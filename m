Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386A3606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sESH+eWG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7261B10EA41;
	Tue, 22 Dec 2026 16:25:14 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61A0010E955
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:25:05 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so312522f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956704;
 x=1798561504; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
 b=sESH+eWGr7ZXz7+khbYmar44oxTswlRPvXah7BmlLmR+VzvVFX+MYr6TejH+m6raxy
 cZOOyFAOTdylZerJcmTzZO5o96A814FM4T7FanuQhX96F4hUiA+92yMfz8mtQUgMY3eJ
 DupTrHh04cXvj/6l6xwL9mhd+4E8GAZAjxmPeevTfbhEkN3hSoNUHFxVE3udBglBspsz
 bG5pPqRG8+EcviXYPr896qtzSNMTzen4rgyEq2ErYmGLcYaQFyA3tCgChB74wB8fzq12
 KGmmxqIs6aWvzI7TmL69F+WX/8KIaBkIXaRwA4ZXuJFHrLkRX4AqLut2DkN3SvoSRSkJ
 P2NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956704; x=1798561504;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
 b=Ax8hcVXwdhgLs+OvA1uosBFfglNR0SnyiJwP3QC0B5SlW6tS+piVw+oFWE43mtPFSM
 sh+9pPFSYKBhqx/B+LtqfOwxZmlfMTB9P09j+cLiASrD3vt31+pF+jR7nY6niDi4GQfa
 MFOWp3ZCztYT15e4yrDkdjKMS7HcOcTlTvGf1TyySZ8BC5lHupz1frfdE+ytolMfe8A0
 plwAm0D1cN17u11udxYXVmAFsyPgV+U1BHR/815/K4nwM2nXWw/PJvZZE17od4sNWcBV
 f1grnS0cEmz0Czbtj3BIMxN3u8ggSnNJ0jj4lgkEW4CAU9JP38p1jX2AHGwmWZGyWl+K
 1l9w==
X-Forwarded-Encrypted: i=1;
 AL+hErGPqLUibgFUywOouL0unKBdTm6IXc/Bz7kA9N09fn3UexGM47Go5Fm0rOx0zj2fvl+pTFfJY9aSRVI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHHmTe0c10hnaR1wkpnQppZR+DrJCacFp7ml9NqO5/11P2pPHD2
 L1HHV5yKAlY0nUx7wr5pmsLCXSVkpo/yBs3zEM6kLz8g+hao5yJcGYDv2bezGQZt3NY=
X-Gm-Gg: AZFdTZc7NljVETXtdpJJWw1v/Pc3z6Ohi7gl6fn7aDRoRGGe1RNeqTnzI24kkvnPaNA
 7k9oma+hvrYk63HJxrU+oh22ZTL7TG5I+VRGBBkg7BL1U1DkDrwsx77uP6yo9/1iOhGilUzQyPf
 ehitIP1dRDjf5MwMQE1O50eYD0Z/eg/3lTr4Je5UxxWlq6RFJqGcWO1V50XbgYB1+jkJxuxRhbK
 hSoNY2mflpv8OxQnc6JdeNkZXSQTM6T64BM549+8Wq2Ym1eF/F+D6anIocMX0xy80JRqyCMBPEd
 b0WKaUwggs7O/3yalzVEcPK0b5U46wT7JvT8xpeJsOOoonyQAxY5ObW0fRV9Puy5nh0io9PJME7
 TVFpUCLeA6Z3+auF7sAvsAtpimcVvCG2Nf9ahNCA0cIgwkdtlk2LnmXc4TWodZFJTCdh6/gysBV
 nfwHg2eI7FVK8JEmPp3UcEjS4hEj1kjonX9WQWwuQi/ncjihJBYTletT89zYpqoJhEeAqaRDtxa
 bvwSoaYM1ScB53aThlJN+qZ/aBfj0UsaAka/yREiSrz7RegbfkY1RoUjBX0o7gag6PrNvRyANGm
 uXpzaHdwsRTVKfOQfUkIkirfz8Qr0/HQxcQ9Pgao6do1X5iYCvW3q8wdliPz/6BsrKynM89zyIb
 0Mw==
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id
 ffacd0b85a97d-4f005f071fdmr5261869f8f.24.1797956703654; 
 Tue, 22 Dec 2026 08:25:03 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:25:03 -0800 (PST)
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
Subject: [PATCH v6 06/10] drm/locking: print deadlock backtraces with
 stack_depot_snprint()
Date: Tue, 22 Dec 2026 16:24:47 +0000
Message-ID: <20261222162451.986282-7-matt@readmodwrite.com>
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

From: Caleb Kan <ckan@cloudflare.com>

When a modeset lock acquisition returns -EDEADLK, DRM saves the call chain
and prints it if the caller later attempts another lock or drops its locks
without first calling drm_modeset_backoff(). This diagnostic currently
fetches the saved stack through stack_depot_fetch().

Later patches compress the frames of persistent stack depot records and
remove stack_depot_fetch(), which cannot return a pointer to them.
Use stack_depot_snprint() to format the stack. Keep the PAGE_SIZE
buffer and leave the warning text, existing indentation, and backtrace
unchanged.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index c8efa89c69daa..43316687f7f8b 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -94,16 +94,13 @@ static noinline depot_stack_handle_t __drm_stack_depot_save(void)
 static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 {
 	struct drm_printer p = drm_dbg_printer(NULL, DRM_UT_KMS, "drm_modeset_lock");
-	unsigned long *entries;
-	unsigned int nr_entries;
 	char *buf;
 
 	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-	nr_entries = stack_depot_fetch(stack_depot, &entries);
-	stack_trace_snprint(buf, PAGE_SIZE, entries, nr_entries, 2);
+	stack_depot_snprint(stack_depot, buf, PAGE_SIZE, 2);
 
 	drm_printf(&p, "attempting to lock a contended lock without backoff:\n%s", buf);
 
-- 
2.43.0

