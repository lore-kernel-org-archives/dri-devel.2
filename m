Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E105606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6FpBDvU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECF8B10E9AC;
	Wed,  2 Dec 2026 19:51:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54F00112499
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:51:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 015DD437DD;
 Wed,  2 Dec 2026 19:51:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796241105;
 b=r+Oc5MnLbuo9de46kHymAl87xBaG0dbcBH7RH9Y5nPPx44zBLFhpe1DEBtK6yTaAwtli
 +SKOtsPOSU/oYkwXWMgbF/uihZOMVf9hHVA0Bl8OKw5vDuvik06+PgRv2CttOG9hMfWS9
 3o5B5K98jNolSuiVO8chZ1Wv8QKyVax/ME+54SPpI1hg7VfEyxsIFZqK1jxr+aAkFiAGj
 IASK4LoUZr8dglyFcUrMh95yk6JvIHm0tAzYG3yoh80nQp4IZnCTa2ffCNOMm8vmZgF9n
 0KNHyejvvYupuYr24r0xFcCc9P9AC6N3RsBEgbkkKEIqbSCDa1WoRnRse5/4ryUh6UQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796241105;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ZsbPHKqziU723B9lk0idAI+eulS1u+whZ3e93FZcuhc=;
 b=o19I7ZhqswUJF90WxhubLpXeDOXfAGw3AmaDhSVS5c0bUlFuXDYgGvwpPbTjKOuQAfVR
 V3WVN6lintwdoGHZq1zAwMPv5kcBVfwL04MQD89ojeHyJB830vdSgr678ixwUikCyXNep
 rQ7MC3wiW7ms4IaSa2CP8uZCKZmbDdKdKNDDRGSCsR+Sus2VbsNQYQpSkEBGb2gv2NrUY
 1htB39lvKUUw/f1ycqJzzTbXVRoRos66nu/UicheCTUu9WcqKdEkKNpsRVq5AOCMUrjMj
 1w9BBQnYvykC+VQY5XHCACdA5+Gr46akmUSTlwFBUUBHwSdIoKQLrT+nnoT2a0MVSHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C5FB41F00893;
 Wed,  2 Dec 2026 19:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796241105;
 bh=ZsbPHKqziU723B9lk0idAI+eulS1u+whZ3e93FZcuhc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Q6FpBDvUJE4EEWfghNcD2A3TOCjtRMECgXJuSYCyr6VAoeN8SscyGLHQazuDPFYVS
 ZlGrWCkcBAY6kaNTjOZAFHFfe1THj0Om4+17tGKcZog0t1ujtHLpT6fXpRx4xYi7Ql
 jr7w9Ssqi1g3G3b/+pZqaiTJ27/+xze4k00JmM2cbH0QOrITwbddYz8klZCPlKGZZW
 rrYGvyeH0BkeQ1gWNdLR/bNpSQkdQZQB78mRwRQQzmvkfcsYjLHGICk+Wlr5FMzvy0
 +qSMVrBbbboHRk6bHHIteQpni5yPAdQYgjY7CEKyR+/vbvw4VGAyuNlmPnQWqf33eY
 lXgOid/JQ/DyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 55EB44F432;
 Wed,  2 Dec 2026 19:51:44 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:21:43 +0530
Subject: [PATCH] drm/panfrost: fix kernel-doc of the shrinker init/fini
 functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-fix-h2-panfrost-shrinker-doc-v1-1-7a54a0986f4b@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM0QrCMAxA0V8ZeTawRnHgr4gPNU1tFNqRTBHG/
 t2qjwcudwUXU3E4DSuYvNS11Y6wG4BLrDdBTd1AIx0DjXvM+sZCOMearfmCXkzrQwxTY5zowCn
 EKRMH6IvZpPe//fnytz+vd+Hl+4Rt+wBka+u8gAAAAA==
X-Change-ID: 20261203-fix-h2-panfrost-shrinker-doc-724cd1a7f2c1
To: Boris Brezillon <boris.brezillon@collabora.com>, 
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
 =?utf-8?q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241103; l=2892;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=hIKsNBNuKiw1BsZo4A8+2fVaF6N8pPhDxFiyWzzwmEE=;
 b=bKc3H5F9S0fT2GVt95gtqDDYka5M7Tkc5O0djZvmY4/RmxwH79swR63gwmWxl7OCwKM7UXs2B
 o6qyJa3vgt4D0z8KldMhJtvfS8tfwq2GFgOn7EfMC7pJhSXh07//b+W
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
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
Reply-To: bobmcd@tuta.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bob <bobmcd@tuta.io>

Commit 80c4ff19d938 ("drm/panfrost: Move shrinker initialization and
unplug one level down") changed panfrost_gem_shrinker_init() and
panfrost_gem_shrinker_cleanup() to take a struct panfrost_device *pfdev
instead of a struct drm_device *dev, and renamed the latter to
panfrost_gem_shrinker_fini(). It left the kernel-doc comments behind, so
scripts/kernel-doc warns:

  function parameter 'pfdev' not described in 'panfrost_gem_shrinker_init'
  Excess function parameter 'dev' description in
    'panfrost_gem_shrinker_init'
  function parameter 'pfdev' not described in 'panfrost_gem_shrinker_fini'
  expecting prototype for panfrost_gem_shrinker_cleanup(). Prototype was
    for panfrost_gem_shrinker_fini() instead

Document @pfdev instead of @dev in both comments and use the current
function name in the second one. While at it, add the Return: section
that "scripts/kernel-doc -Wall" asks for on panfrost_gem_shrinker_init().

Documentation only, no functional change.

This issue was found with scripts/kernel-doc by an AI coding assistant
(Claude Opus 5.5), which also drafted this patch. It has been checked
with scripts/kernel-doc -none -Wall (no warnings remain for the file),
and compile-tested with W=1 and smatch on x86_64 allmodconfig without
new warnings. Not runtime-tested (documentation-only change).

Fixes: 80c4ff19d938 ("drm/panfrost: Move shrinker initialization and unplug one level down")
Signed-off-by: bob <bobmcd@tuta.io>
---
drm/panfrost: fix kernel-doc of the shrinker init/fini functions
---
 drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c b/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c
index 72cd7a165e6d..6766ee985033 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c
+++ b/drivers/gpu/drm/panfrost/panfrost_gem_shrinker.c
@@ -91,9 +91,11 @@ panfrost_gem_shrinker_scan(struct shrinker *shrinker, struct shrink_control *sc)
 
 /**
  * panfrost_gem_shrinker_init - Initialize panfrost shrinker
- * @dev: DRM device
+ * @pfdev: Panfrost device
  *
  * This function registers and sets up the panfrost shrinker.
+ *
+ * Return: 0 on success, -ENOMEM if the shrinker could not be allocated.
  */
 int panfrost_gem_shrinker_init(struct panfrost_device *pfdev)
 {
@@ -114,8 +116,8 @@ int panfrost_gem_shrinker_init(struct panfrost_device *pfdev)
 }
 
 /**
- * panfrost_gem_shrinker_cleanup - Clean up panfrost shrinker
- * @dev: DRM device
+ * panfrost_gem_shrinker_fini - Clean up panfrost shrinker
+ * @pfdev: Panfrost device
  *
  * This function unregisters the panfrost shrinker.
  */

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-h2-panfrost-shrinker-doc-724cd1a7f2c1

Best regards,
--  
bob <bobmcd@tuta.io>


