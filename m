Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C59F606A333
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Vu3Vn/A6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD0BC10F30B;
	Sat, 19 Dec 2026 15:38:37 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8573D10F2D4
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:38:31 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b9b78c0fffso297107a91.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797694711; x=1798299511; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xT5vwytJ8krIwHRSIpVcfQMlkgVBvbYbblDweJAi1o0=;
 b=Vu3Vn/A6eFIrXdw/ks+r1f40XSfYNZSzuQ691KnHqrze7HrO5eMRcqxcNdhqObrHGV
 XJMINxpgMIl9GNvQ+k/j2aKtg7FH4ti7Trni3eYNQ6OCTSjhsKWWCA5D8er/0QDyFkmC
 LgvpTkHQn/WCSlek2N8jZ3aB+CYtCZepCtCj4rVgBc4cyeZVN7nQ5dYY8/tytc07FEYv
 Lc4svBNCkdyDMFrfm7fz5/Ym+xUQVfvUR3aHja2x6d6mBXWn5TJEFMfXz7fQVd5H2vzZ
 fCZN74JUiAC8SbmX7YixRwU0uQ8hpslVYFdrY9phH7w5D4HrbmiduyMDC8H+TKLU+8NZ
 l7YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797694711; x=1798299511;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xT5vwytJ8krIwHRSIpVcfQMlkgVBvbYbblDweJAi1o0=;
 b=eGvGCk8x+kcaue5fiwYf0E0yAgt3zNCJkjK+fhxaHIgipMp4NwrYN+eYq6VHTVYfGO
 xayyrz8ynnUiyw6XZzfvBQHpG8doFbUdUGQBC/OVDtYJNOHY9aHDOpTagPbewGR0F9mJ
 jmZiLmSnWnCp8KCKcL9bZKoagoAQas1/XmUzDM6i6g47VfxWv9EkhC8Pz1koxEXLXXBc
 GrIKMZcdUfoxjQgPtmioy8y2Y5Dc/deY9oT6JbzIYPNGTpP6TotuxemUC75cHKlS/4oL
 xsm8U0HcXCwn+ZUowhipSUphRcgYWmO51c17ktHbtZWQuaFm7u6sjUZDGUW20PugC5CC
 ZMzQ==
X-Gm-Message-State: AB4q+uFpcoDMGp/h9he7Fy6bGMEPG2odizznXgKEkklc/Eztj64tFX4P
 rWP1HSEW8WX4PXiBitHrocGfonJowrWN2Fn+bl4YicdWqbk5/QzAJRqQqGvj8Az4IQE=
X-Gm-Gg: AZFdTZet7DFqJPYspxvcGwUoj2wbb2gjdkgpgLGzrW1/5+GC3vAXrP1CfHDeIiS+T9N
 RYgXfC3gwEkbqTlLmX0yqI29Z29p1w2LtsNu4t9jRIPBG6wlmd4aPLqM1I6lWaEwRBDjJI9dzUT
 AJcfE5zAM9hXXStQTkgkIOef0bP2BtqLHX0Y9j30OL4VHbN4AdVWbujh1JoIwfiF3JWsKh123rf
 +oIMCt8x5QuvFPWYid8xUSB0416e4OvQiNPonIeF4ghVeii+i1q2qyeGTkXGxCD/lE5YVWLpens
 olnZp8Xua3tVg+Qd6igZ1PsxWe5NkiMivWx1JWgtPKFI09bIzEk+RxpRC7tFvIx9oTWzFwXKnDQ
 Af7oa19MrC2RVbWDGj7hkwi15gpCG77nq7rvw/5/9G3egjkt1bWzgDKFV1KnQOAFKpb7IhjS/7g
 xx1bzYa+qet47ZVRc7PV/5BIAWtVn+/O87jLCGhoNs4wYhzKJuMnYEU+2KHt5mUpoRrbut0igAB
 4JNrNw1M/k7SqZMi/+Ij7Aoa5nR9tt7th80IvZve6QO5521jGjk9YMVZh8Fn9eEnwINPAiHEUgH
 FDVcnQCi93E2AnKviQPyNjjLituvptFyWjVGSDuEQC5dXnKOOsnAJhetk+VYGbleZDZw93xz5N1
 o0b32P0oSu6yTFmO7L7cRIKbwETRNC+1ywpNNWpooWLVUY2CR08uv5Vjy6+4syBR6PutVkY3MPA
 GtSn6QL6KGz9yw3zM=
X-Received: by 2002:a17:90b:4485:b0:3b4:fcba:8f7d with SMTP id
 98e67ed59e1d1-3b9b3af6ceamr1641572a91.29.1797694711037; 
 Sat, 19 Dec 2026 07:38:31 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au.
 [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246097ed7sm1512881b3a.7.2026.12.19.07.38.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 19 Dec 2026 07:38:30 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Dave Airlie <airlied@redhat.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] drm/ast: Do not use a slower mode-table entry than the
 display mode
Date: Sun, 20 Dec 2026 02:38:14 +1100
Message-ID: <20261219153815.78015-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261219153815.78015-1-8@tle.id.au>
References: <20261219153815.78015-1-8@tle.id.au>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CRTC is programmed from the VBIOS mode tables. For a display mode,
ast_vbios_find_mode() returns the entry of the mode's resolution with
the highest refresh rate that does not exceed the mode's refresh rate.
A mode with a refresh rate above all entries, or in between two of
them, is therefore accepted and then displayed with the timings of a
slower entry.

A monitor's 1920x1080 mode at 120 Hz passes mode_valid and is displayed
at 60 Hz, while userspace assumes 120 Hz. In the same way, 640x480 at
67 Hz from the established timings is displayed at 60 Hz. On a 4K
monitor, the 120 Hz mode even comes first in the connector's mode list.

Only return an entry with the mode's refresh rate. Allow for a
difference of 1 Hz, as some entries are 1 Hz below the refresh rate
that DRM calculates for the same mode. That's the 72 Hz entry for
640x480 at 73 Hz and the 84 Hz entries for modes at 85 Hz. Modes
without such an entry now fail the CRTC's mode_valid and no longer
show up in the connector's mode list.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/ast/ast_vbios.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/ast/ast_vbios.c b/drivers/gpu/drm/ast/ast_vbios.c
index 0953e6dd3..36c53b3d7 100644
--- a/drivers/gpu/drm/ast/ast_vbios.c
+++ b/drivers/gpu/drm/ast/ast_vbios.c
@@ -237,5 +237,16 @@ const struct ast_vbios_enhtable *ast_vbios_find_mode(const struct ast_device *as
 			best_vmode = vmode;
 	}
 
+	/*
+	 * The CRTC gets programmed with the timings of the table entry. Don't
+	 * return an entry that is slower than the display mode. The mode would
+	 * be displayed at a lower refresh rate than the one that userspace
+	 * selected. Entries can be 1 Hz below the refresh rate that DRM
+	 * calculates for the same mode, such as 72 Hz for 73 Hz or 84 Hz for
+	 * 85 Hz.
+	 */
+	if (best_vmode && refresh_rate > best_vmode->refresh_rate + 1)
+		return NULL;
+
 	return best_vmode;
 }
-- 
2.56.1

