Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91C0606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CA9RH4Ke
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AE0310EA04;
	Wed, 16 Dec 2026 18:55:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F08FE10E9D7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:55:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A939946838;
 Wed, 16 Dec 2026 18:55:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797447332;
 b=lPqTYIdXVjRA0Gn5jjB+ETkKcQ7vH+DgM8uOuXbcMlbYJlS6qzwe3KQaetMuAHlWOVmv
 o+01Rpwzq+Zo+EZcDqRH0lg1ea7ttNwoyQn3ZsPFfsuE4IT2BZPoja4f5cVlraAl3WTL2
 LioDC0C67xS4lTvhCcjs5PIfhw6KqN+uRV9Q8GtDbZiBtXjaaqhmfhupFUDAjkd1C365H
 YBZsRoyIbWglb2iejKX64i5dsPwkpAq/Lkz06J17ktsW2+sDev3ZcK26yTrbDJoJgXJ50
 VapYW0wW4Ofab+DdWl1QyOQYL+A4/82U1+Pq9L/LWKyJPKWNTOIVrLNfw9uFcjyoaEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797447332;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=wWnkuILCmixl3lIaJviwn2svQeZV050mPBjUOrpyVKQ=;
 b=SSIPsbRVZdEvwoz3XuzkfCkAkJQ+s09Onw5aSOXduQoXoroKAucKu04rPnEcM98/Tt7O
 K1rMM7dIfqFUWLs7fWD3Tl8eCffw+ehSKhMWBuPiMzOOPXj/LIufUMDyIrHdbRUc7xp33
 iFYvJnLkbtqhfea9X99pYEvhIwteruAmiK7NDsc7hTZhC8wdXg4Z3WkbPWHTzyKgvNryU
 T3pCqy1rR7TuPTzVRsWfVadGXdh9jPK1u4VilgJJbISLlIeFnR+HIz36AMs2cuS8y7e8s
 VbU81VkI8hMVzJfb6krThV9Q3R/GPmoWGP6TBV+m0bzIA3C0B/TwNVPbhPdjFlEdH1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EF5501F01565;
 Wed, 16 Dec 2026 18:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797447332;
 bh=wWnkuILCmixl3lIaJviwn2svQeZV050mPBjUOrpyVKQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CA9RH4KeP7hwZs2V3Js3+oyosltSsszeG9ptbMD3pU2234H0AnL14BwU997DtpCao
 jKbL4yQl/XNavM6nZkvmR9T1KmfQqnjKmV5U4u/nXocTBsvIsI6rdb7PFN/GaFzn4T
 ophiCWZg3b+r0c5hAvMK2c+U/8O0nvlfti12AuxBSOxZhk1IeoRaA+a3vadam4bI02
 Ja1uyEmMtZYT+MvMRfa6yuzjcuSBbRWcF+XHwDfrS/4QOakYKL2LbtJ5APVZsAEYOP
 39v+8yIg7wff2zc7MueQ3L323zZBqjAugdP2KgNLrwSf3B57Qtjse3nGTGwqCJ4K+o
 KowEWMhrR01Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7B80454856;
 Wed, 16 Dec 2026 18:55:31 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 11:55:23 -0700
Subject: [PATCH 1/2] drm/print: Mark __drm_debug as __read_mostly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-print-rd-mostly-v1-1-14000622b0d5@gmail.com>
References: <20261216-drm-print-rd-mostly-v1-0-14000622b0d5@gmail.com>
In-Reply-To: <20261216-drm-print-rd-mostly-v1-0-14000622b0d5@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jason Baron <jbaron@akamai.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797447330; l=1157;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=y4/MM2lBWndRORYX7hxwIpBPi/jb44H9cj8KL2K34cg=;
 b=Y26PQRuf0i84r2xTmMyFVJzBCxWB4OkEXBRtgtRxNJklc6jJTMeXluqMMFQBm6jIKZDF4yp9w
 zC3oh5FqrazCAPv94ho2qKrlKBLHF9sLI8TYkW6SrF68kf1zQ/I9uDP
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Content-Transfer-Encoding: 7bit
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

Currently the linker packs __drm_debug into .bss adjacent to hot
structures: drm_lease_idr_object, drm_class, and drm_global_mutex,
causing unnecessary cacheline invalidations.

Mark __drm_debug as __read_mostly to relocate it to .data..read_mostly.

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


