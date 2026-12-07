Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067BA606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hYsbypUa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A2CE10FC50;
	Tue,  8 Dec 2026 15:44:39 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E6DD10F357
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:14 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso32282975e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650693;
 x=1797255493; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
 b=hYsbypUaFbexIgld9y+g36f8zH6LUTAUa7rXQtC7nNyH5jWx6NcA3Slr1ZhaYLnhTv
 ajwC0hFcbe8oAxd1wM0dqSExaeID1AVTxZTuixZLC3zWiPYY1B5611/KCApkaRCyu6A4
 Cb/SgFb6tAdyNkcMjmm2aKafedh+b5bmFS6qov0bOlc97wYqMNDNzGMn9O1YyiHe3uES
 2hV86T0a7cAKiYnRI1klyMdhQLHq3XrwjLUatjEHjueLI743tJgQq0Iaw8xQO/e7RdNG
 59GVWpk0dHW2kw4b2WcDT06WKvNcV5e+E4nYswnCe4aU8uIqLt01lAIeiC9Nc1vfJaTm
 /QJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650693; x=1797255493;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kkY2GNiiDeEVC9Tqszs3s3sEMkdxRzo/Lpes8GdTcyY=;
 b=AcqTRjcwEgUwAbTV9K05Aug4T4vW7XoT3w8KPJ2zS5lleM9/HUciQSa9Aa2J839gid
 02nAYKaVcWTZ3SAi2nBB5LkfQu1kD8AW1hlUdJT179X2PFx8Dt45N2hIltdgQdkVNV/a
 y4b1ZsATTmeV0k4XD6o4qqtdL+t039qNkD/6xA7OiJxgR6omagvomR7d7GpRm/CPVbSe
 jtlCPqM4S6zCAH5DUgurcX2tbZl5GEd7P/zg0XkHDy0gNkYUrJ5ACmMSbGeP7ir30t76
 2vuZJngXQUPvTtEQc8dUqUwf+gW5+NvUaXKKc+DqwbAD2O9cEdiG1Fl3z0xDsGFODGn/
 GoFw==
X-Forwarded-Encrypted: i=1;
 AL+hErEJuPqeI968vD9Yw7PUV4UmRQFQlR7feHo918hPmTpqN1b4A4BnB/KxMQ6QOnvj7woMOh328NQUoZc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9OBrp1JR6b42JLCMJwSxjIDA8SQhs+k1UUFjO14/L5pilzhZMb
 d0kl1FpbuDm98+B7d/ZBy+CrAaEv7BJBb9/Hxtzn9WGOXOpFTVsWriX/qdU6fw5TN1o=
X-Gm-Gg: AZFdTZeur2dWf7y51ChjseYdIGAzPgz/w6lgr6Yny8Tf0Ms/ZsD04JLfDkGJYTSb10A
 ROkw2+/35cYHi08RZos4rJ/8kBQDfkGN59CCcYJMpKNO6PnplQOMuabG1hvGhtfVtHLLsY4OwaJ
 w39Ks8qvRYsLceJxyJ4REzABj6iVl4Y2mbzMhIuFQ5AN0hKxsXou7j5RePHk/6Z1i/VpZl0wt6x
 ef+SUuzBfzlEzGknIgtcJzA6pwwgZfwzXfLAXeCMKxcfgCgtqWmMdAwOyBjjLv4Q/gcL/d/TQrl
 vzadXliDeJmvqWTgWz34Dn4Tr1tZ0fRl9qdzOXQ+lTwRdTPG9whFFopzh4u8RIzTK6WIulP70mZ
 9beR/NqUuv5kqgC2i31tZkTJTgC5VlxDZpp5qiucNIjmXHXwmKKWmbj8iTpYqChGEdRdwZZdB2V
 4od+jDfzjIrKLzlf/9N+g18vtI8fMi0NuGUxcczmbkHoxbrvGr1xceFqbWH2kboYMJmlhxI4Ivn
 Dxp6Zx5CFbIy6pRd2PLXWXsoEad46FG6orpLNxSt3lG1wzj9l95uvunBNNLKhdl0rcDKvEoDgQK
 2Jy0qVIXNuiV5uiIKn0frbqnSn8kfSQ=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id
 5b1f17b1804b1-4bbfb139c57mr78263075e9.7.1796650692565; 
 Mon, 07 Dec 2026 05:38:12 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:11 -0800 (PST)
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
Subject: [PATCH v5 01/10] drm/locking: Zero the contended lock backtrace buffer
Date: Mon,  7 Dec 2026 13:37:58 +0000
Message-ID: <20261207133807.3175503-2-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
---
 drivers/gpu/drm/drm_modeset_lock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index e14814c30d8c..c8efa89c69da 100644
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

