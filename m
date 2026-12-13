Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D2E606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=TJw+WnML
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF4D810F8AC;
	Mon, 14 Dec 2026 17:24:50 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F200610EA7C
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 03:31:34 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f0414c1062so12332525ad.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 19:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=markrose.ca; s=google; t=1797132694; x=1797737494; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pBxycX1dWYiw1MN4M7G1+00hja9rYU0OkacxUm13s44=;
 b=TJw+WnMLOg5ztsp/5QCXZNdSVSmzaHH2N8VScFPrS52qUF1o1ZYkEDurW86Z0Yhv5k
 ZpzUyj7iL7Q2+hW+RRMrJ/eMkO9Paf4mdJZ6egdZmt6TtRsAj8gsvJwSrpYS4jUvHlb6
 2IsIlbaOBU1hvCUKP8cTELyVhOcRA80CyaUp4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797132694; x=1797737494;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pBxycX1dWYiw1MN4M7G1+00hja9rYU0OkacxUm13s44=;
 b=G5XRPEJT2SbmgiomwFYS34nzEYTkS1Lb0NgriLvxoejzD6Abl17Aqt8UO5OGOy7JeT
 AwxpI3UPbDH5zrK1bIxodxTIOeEjixk0RUc3ZrQ54DV8rzQpyyG/RY9hxE2qHu6rlqHO
 ttA4bqkRt+8e8Pn5tQoYW+UaMwUrE8KOodyQ7nA3l9NMgCJOTApJ0IJ2rNGdLIqm084r
 VH1GxFISjcOUfUK5TYLaYafcMD1RRmnCZ1xQdiWh1Qhr0V/fbyB7UVuSy/e8VyNZI1Z2
 Js9LjgmJDYuqNgA/w2/1ETJdbStXrKU4RK5dfFGRRDpm34VYQfny0HDQ047rs5uA037K
 NsIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZtJPRqr9cEnqhE7XzBtxqfjbV+hCeyFM7e2HO3Km7Dz69yJA294DSisj3ttrAnVbcUaM9GF7Rg/4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGCI8XRiq/XPFVRgShMlUw86fBIwQt94PhaPn/72EcLWRj8V0If
 23d7S3Sl4/1kPqEpZLS4BRhdCCrEXz1YPafghGLfjOUprFwV81MVIY21A9VEFkQG4mw=
X-Gm-Gg: AZFdTZeU3UjUNvgelAtIGRb1XaMuV6m6b/qAEeOaMPUdv90k2fPom9nCyItxwMq9+yP
 pgHvdsbgd2ZbfgP/DkFUbl3kj2819c6LmC/aOEpaZWLSYdWD4Yhvm2ZX20GZmUFmlBdphFl4lzI
 T4HPx5AVHN5ovEzfJ9o95+zj6IFnIZ+TQgc5mEiWZG++VOWeYKSLINu11hkUw8SYOY8QQS3BTtr
 LUt1Udf7YuykP7NjkEool2569R2EBG+l2xRpI//VvZab4oDmCwSWC/j+UeaMbYCEkddzQTdDrW5
 9LA55F0jeBF2ezBwFxUTpesRJX1qIwccZXm09eyTZ6cGGw4tWlsk3FsNKgxf29zjkBX93vo2Vy3
 YRMgRq1CBQ3ucNFuqZGwoYz7jKgSYrRYYxlPwNMMh3fu3OMCxooNxWBCxouCPOX5AvktOoBiRev
 MFbNxjbjkUxrEA04VgiVszVLX2dMnJN41NAiYqy+9urbYadyLrSdeJhZ4901Ga/tveJvlubpumq
 5z22VryAxVYj8wn+f3feIBhYPtctPCae8j+hNMP+i4FgqXpSR04GblbfYB3LP2vFBrHU7JtExWF
 /G+oMQ0bRnRVVfS9gQqYpnq8mM2YhjbJHvo9G4zrPIYTNTOe/jgveTM=
X-Received: by 2002:a17:903:3d0c:b0:2ef:e9df:2432 with SMTP id
 d9443c01a7336-2f49f585d39mr24849885ad.68.1797132694427; 
 Sat, 12 Dec 2026 19:31:34 -0800 (PST)
Received: from mark-precision7750.localdomain ([44.32.181.45])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307b73asm11192785ad.15.2026.12.12.19.31.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 19:31:32 -0800 (PST)
From: Mark Rose <markrose@markrose.ca>
To: intel-gfx@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/i915/gem: Unpin userptr pages if submit_init fails
Date: Sat, 12 Dec 2026 21:31:30 -0600
Message-ID: <20261213033130.12160-1-markrose@markrose.ca>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

i915_gem_object_userptr_submit_init() hands its pinned page vector to
obj->userptr.pvec and then drops its page reference with a bare
decrement. If ____i915_gem_object_get_pages() fails (the object was
marked I915_MADV_DONTNEED, or allocation or DMA mapping failed), that
was the last reference: page_ref goes back to 0 with pvec still set, and
nothing unpins the pages again, even after the object and the process
are gone.

The next execbuf also spins: submit_init returns early because pvec is
set and the notifier sequence is unchanged, userptr_get_pages() returns
-EAGAIN because page_ref is 0, and the slow path retries until an
invalidation hits the range.

Any client of the render node can trigger it with I915_GEM_USERPTR,
I915_GEM_MADVISE(DONTNEED) and an execbuf using the object.

Use i915_gem_object_userptr_drop_ref(), which unpins and frees the
vector when the last reference goes.

Fixes: b4b9731b02c3 ("drm/i915: Simplify userptr locking")
Cc: stable@vger.kernel.org
Signed-off-by: Mark Rose <markrose@markrose.ca>
---
This was found by an AI-assisted review (Claude) of the i915 driver; the
assistant also wrote this fix. I reproduced the leak on v7.4-rc6
(Comet Lake) and confirmed the fix.

 drivers/gpu/drm/i915/gem/i915_gem_userptr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
index 043095f93a..e20785d62a 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
@@ -294,7 +294,7 @@ int i915_gem_object_userptr_submit_init(struct drm_i915_gem_object *obj)
 		ret = ____i915_gem_object_get_pages(obj);
 	}
 
-	obj->userptr.page_ref--;
+	i915_gem_object_userptr_drop_ref(obj);
 
 out_unlock:
 	i915_gem_object_unlock(obj);
-- 
2.56.1

