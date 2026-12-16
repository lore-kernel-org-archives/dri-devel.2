Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34863606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZRrVru+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 682ED10EE8F;
	Wed, 16 Dec 2026 19:47:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D07BE10E6F0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:47:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A6C2745C3F;
 Wed, 16 Dec 2026 19:47:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797450444;
 b=VHZDcQSW+2zPpWUbK2bzzEIlycVfHYKZ7pCbDN53AhLOhn1Xvl08SI1BlJ5UwDFS9d8A
 FA84JIkn+GaPzihyt0Mnk8d2nIHnh2v4vAdoAv7d8uPdy/dmkdioh+2kDu0Fdyhle30no
 V2z7b+OPuxZ49Q8etQJsIsRWiird4mJ4Z+bGBOmAc6JPsL/uHVEXWqAN1ou32b1qhAQNG
 RrP4YCPDSgVh/Y0yCS3v4yzuF3mRymMLRTg/rXXnr5IBv6tyGRNwygHZ73lCq6hCGHIZS
 u3/p9oA+hIbf/6hGCnaMDIOc85lUXHvcYs2CYsAa8OwtbqRpdwKAxUdfovXWl4kafNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797450444;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=wQ+m92908kg3OG4OgCDuD6g0Q3mApzraq1sFZbYk4iA=;
 b=qGaLDtJcyY6FepgPXghDTI4GJr0rAHjBuAwjpRV0Zx31G+nH+g995QuCFpxi9lsNRXb9
 dBeMvALBY9qFnYsxzEzt6QFic7H/j6KSOC7gDyY9aCLFPccdKK2QyTd8a6lU1WAgpINFq
 bgOS2Dgjrhtx71UFLjn1g5NUD8C/xRZgNDbjV/f3O/kzJPwB//g2VvIuDppkmpqGPhZgq
 iAwKms3juGL0tYlD2fH4CcnhiwS7GutLU5O7zsvp2lK1VJU66ss5tG30k1jmfxb/n7S5m
 ZGUb/qgkMwWCgmeMs9TSAABbX2Iyi3HagQuzVjSzU+yxhQwBvfJBLlzeH1q70pO5Ghw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A79461F01567;
 Wed, 16 Dec 2026 19:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797450444;
 bh=wQ+m92908kg3OG4OgCDuD6g0Q3mApzraq1sFZbYk4iA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=oZRrVru+4NoSGkd6mwDZoOM4B1ru1BJQXCdVQDZd/LBLOCCYlIi/NzmaZgtp5qBOM
 7B2WOU10CQLsA936Xp+SJaqgzPJ9eOuJEvxemIyNHQKUJJGQsn9rYvUGbcRYSLbjqp
 PVP9ss7+0i80JuvYQnzwcqH7lwPojVR/+KUugf031fy3nJ5SwDW6Ok/C4bQCItXgdW
 VkjkK1yd9FVKc6rd7iv4elZxxdZzbFunW2PKvqN57Rt3g73N9c1m1alrZPM3IvCVVw
 bM1HQ3AVNGCWsjmE5C75UH3jW4u7pDxGMXr6of8dC01wdYTflYTDTqPsALM+h7H0um
 /+CnK3CHl7BxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 37B20548AB;
 Wed, 16 Dec 2026 19:47:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 12:47:21 -0700
Subject: [PATCH v2 1/2] drm/print: Mark __drm_debug as __read_mostly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-print-rd-mostly-v2-1-64906b347d03@gmail.com>
References: <20261216-drm-print-rd-mostly-v2-0-64906b347d03@gmail.com>
In-Reply-To: <20261216-drm-print-rd-mostly-v2-0-64906b347d03@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jason Baron <jbaron@akamai.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797450442; l=1854;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3CJh5H40k2UA4qz7vujQVTX1nL94xb4Jf8Eo2y+W760=;
 b=FHKQHiANpuIUzwKyWvhFKu0TGxQi8RsNctjOhIP8fg98vlteYdDo4LqKR8la5CcA8siEMOFJt
 W/xGs49sfRVC6P0B5UXsSIoSICfoT8iWC/pGbXL3KcX0wYb085cxiMs
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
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
Reply-To: jim.cromie@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jim Cromie <jim.cromie@gmail.com>

Under a multi-client workload of 12 concurrent vkcubes on AMD iGPU,
__drm_debug is read at ~83.3 kHz across multiple cores.

But __drm_debug is written only when userspace does:
  echo 0xff > /sys/module/drm/parameters/debug

In built-in (CONFIG_DRM=y) builds, drm-y links objects alphabetically in
drivers/gpu/drm/Makefile, and ~15 intervening objects contribute no
.bss globals. As a result, .bss symbols from separate files
(drm_global_mutex in drm_file.c, drm_lease_idr_object in drm_lease.c,
drm_class in drm_sysfs.c, and drm_debugfs_root in drm_debugfs.c) pack
into the same 64-byte cacheline as __drm_debug — which is not obvious
from inspecting drm_print.c alone.

Mark __drm_debug as __read_mostly to relocate it to .data..read_mostly.
In CONFIG_DRM=y builds this places it alongside other read-mostly globals
(such as edid_fixup, dp_aux_i2c_*, and i915_modparams) in
READ_MOSTLY_DATA(), isolating it from writable .bss neighbors and
future-proofing against new writable globals added nearby. (In modular
CONFIG_DRM=m builds, scripts/module.lds.S does not cacheline-align
.data..read_mostly, though it still groups __drm_debug with read-mostly
data.)

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 drivers/gpu/drm/drm_print.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
index 86cef1a37678..50cdeb1b15e2 100644
--- a/drivers/gpu/drm/drm_print.c
+++ b/drivers/gpu/drm/drm_print.c
@@ -40,7 +40,7 @@
  * __drm_debug: Enable debug output.
  * Bitmask of DRM_UT_x. See include/drm/drm_print.h for details.
  */
-unsigned long __drm_debug;
+unsigned long __drm_debug __read_mostly;
 EXPORT_SYMBOL(__drm_debug);
 
 MODULE_PARM_DESC(debug, "Enable debug output, where each bit enables a debug category.\n"

-- 
2.56.1


