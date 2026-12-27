Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988E0606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=ironmail.dev header.i=@ironmail.dev header.a=rsa-sha256 header.s=s978436 header.b=V7V0GXjk;
	dkim=pass (2048-bit key, unprotected) header.d=ironmail.dev header.i=@ironmail.dev header.a=rsa-sha256 header.s=dkim header.b=jYp6K7ku
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02D2A10ED58;
	Mon, 28 Dec 2026 08:26:33 +0000 (UTC)
X-Greylist: delayed 86425 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 00:47:29 UTC
Received: from a3i392.smtp2go.com (a3i392.smtp2go.com [203.31.37.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 663B110EACE
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 00:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ironmail.dev;
 i=@ironmail.dev; q=dns/txt; s=s978436; t=1798332437; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=0PnQDxYmwwGfQeFzgeM6YXTfzn6k/4Ea5x3VrbzIOBs=;
 b=V7V0GXjk+6QPxG0FqEJQLXURSZNQ6XzR83sOtbq8eJwxHgcxq9gRCY2+9yz+6KO11Kpoe
 vRIWewIDfs2Y2k2jW7/qnG5+W9Qe37XyRCh2pe+9oeXJwx0wVwo0HPIvvAoXBhGzGFTvkv5
 EOdpZJffUVzbIK3WYk2D0CLZTuuHRRSO5+9TGhj3f2yVyehmRyYOqwz71e0oxBtsh7El9/O
 kVWY7di8b36Ocgi6NnPas7OouifYnOFBDlX40m2EhfJNmW6peeyM4QqEw8L7JZEW2A0TzOW
 T19mKPRUSv2Zo/YW12WRaIy2dXEGiqcQdQ83b1C4kNM/hbaYRQwcy7L6cZ5w==
Received: from [10.76.246.148] (helo=mail.ironmail.dev)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <matt@ironmail.dev>)
 id 1xhcPZ-FnQW0hPp4mX-Ly62; Sun, 27 Dec 2026 00:46:57 +0000
Received: by mail.ironmail.dev (Postcow, from userid 0)
 id 4037F1A3304; Sat, 26 Dec 2026 19:46:53 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ironmail.dev;
 s=dkim; t=1798332413; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=0PnQDxYmwwGfQeFzgeM6YXTfzn6k/4Ea5x3VrbzIOBs=;
 b=jYp6K7kuoSxdgs06C+Pcj+zSLN0i2OCfu51ygMf9iiR9rGF7wPGt1e5SFAGFGn5x9ju+58
 vGX8HklVHFLpoudQW139Wce7tieHDZIIweuKd3DpjQpypSxs0wytvNqNbJas7QOBdUyqSm
 RuxFSJ8utKnZwEqygnZyCDy5/e86qTInrLLatkK3OJnhJaJBfU20seWpUTZk4tfiXbC25t
 qOHkMkqvG42Ru4Fun+QXNqy3+NTcJ6n7aXsA9m3dz56rDqw3JRc7WFekmRatx/wK077Mvj
 icmK2ExZNB29ZXC1iBsXHzgNJ5UWJEqD1W4ehyUlj89JIjnfmAoLa44UvDtMHQ==
Authentication-Results: mail.ironmail.dev;
	none
X-Mailer: git-send-email 2.56.1
X-Last-TLS-Session-Version: None
X-Spamd-Result: default: False [1.40 / 15.00]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; MIME_GOOD(-0.10)[text/plain];
 FREEMAIL_TO(0.00)[linux.intel.com,intel.com,ursulin.net,gmail.com,ffwll.ch]; 
 RCPT_COUNT_SEVEN(0.00)[8]; RCVD_COUNT_ZERO(0.00)[0];
 RCPT_MAILCOW_DOMAIN(0.00)[ironmail.dev]; MIME_TRACE(0.00)[0:+]; 
 ARC_NA(0.00)[]; DKIM_SIGNED(0.00)[ironmail.dev:s=dkim];
 MAILCOW_DOMAIN_HEADER_FROM(0.00)[ironmail.dev]; =?utf-8?q?DBL?=
 =?utf-8?q?=5FBLOCKED=5FOPENRESOLVER=280=2E00=29=5Blocalhost=3Ahelo=2Clocalhost=3Ardns=2Cironmail=2Edev=3Aemail=2Ciron?=
 =?utf-8?q?mail=2Edev=3Afrom=5Fmime=2Cironmail=2Edev=3Afrom=5Fsmtp=2Cironmail=2Edev=3Amid=5D=3B?=
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 LOCAL_OUTBOUND(0.00)[]; =?utf-8?q?URIBL=5FBLOCKED?=
 =?utf-8?q?=280=2E00=29=5Blocalhost=3Ahelo=2Clocalhost=3Ardns=2Cironmail=2Edev=3Aemail=2Cironmail=2Edev=3Afrom=5Fmime?=
 =?utf-8?q?=2Cironmail=2Edev=3Afrom=5Fsmtp=2Cironmail=2Edev=3Amid=5D=3B?=	TO_MATCH_ENVRCPT_ALL(0.00)[];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Queue-Id: 4037F1A3304
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 978436m:978436aARQoHY:978436so5iYL1Oa_
From: Matt Deiter <matt@ironmail.dev>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Uma Shankar <uma.shankar@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: intel-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/i915/gem: Revoke mmaps when converting an object to phys
Date: Sat, 26 Dec 2026 19:46:53 -0500
Message-ID: <20261226194653.2432316-1-matt@ironmail.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-smtpcorp-track: EfJYjuc9aWBt.K-uCJCZozPUc.lcULGQbV6Q8
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915_gem_object_attach_phys() releases an object's shmem pages but leaves
userspace CPU mappings of them in place. vm_fault_cpu() doesn't take a
reference on the pages it maps. It relies on the PTEs being revoked when
the pages are released, and only __i915_gem_object_put_pages() does that.

The released pages can be migrated and reused while userspace is still
able to write to the old ones.

The modesetting X driver runs into this on hardware that needs a physical
address for the cursor, up to 945GM. It maps a dumb buffer for the cursor
once and draws every new cursor image through that mapping. On a
MacBook2,1 (945GM, 1 GB of memory) the cursor image ended up on top of
dentries and the machine froze:

  BUG: unable to handle page fault for address: ffffffff1afffffc
  RIP: 0010:__d_lookup_rcu+0x4c/0xe0

Revoke the mappings before releasing the pages. The next access then
faults in the phys pages.

Tested with a mock selftest that maps 512 objects, attaches them and
compacts memory. Before, all 512 mappings survived and 24 of them pointed
at free pages. After, none survive and the next write lands in the phys
pages for all 512.

Also tested on the MacBook2,1 with the modesetting driver and the
hardware cursor: 4,695 cursor changes in 3 minutes while memory was being
compacted and reused. X's cursor mapping stayed on the phys pages and
dmesg stayed clean.

Claude (Anthropic) was used to find the bug from the crash, write the fix
and test it.

Fixes: cc662126b413 ("drm/i915: Introduce DRM_I915_GEM_MMAP_OFFSET")
Cc: stable@vger.kernel.org # v5.6+
Signed-off-by: Matt Deiter <matt@ironmail.dev>
---
 drivers/gpu/drm/i915/gem/i915_gem_phys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_phys.c b/drivers/gpu/drm/i915/gem/i915_gem_phys.c
index d53129eb5..7612ff0fc 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_phys.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_phys.c
@@ -12,6 +12,7 @@
 
 #include "gt/intel_gt.h"
 #include "i915_drv.h"
+#include "i915_gem_mman.h"
 #include "i915_gem_object.h"
 #include "i915_gem_object_frontbuffer.h"
 #include "i915_gem_region.h"
@@ -203,6 +204,12 @@ static int i915_gem_object_shmem_to_phys(struct drm_i915_gem_object *obj)
 	struct sg_table *pages;
 	int err;
 
+	/*
+	 * The shmem pages are released below, so revoke any userspace mmaps
+	 * of them first. The next access faults in the phys pages instead.
+	 */
+	i915_gem_object_release_mmap_offset(obj);
+
 	pages = __i915_gem_object_unset_pages(obj);
 
 	err = i915_gem_object_get_pages_phys(obj);
-- 
2.56.1

