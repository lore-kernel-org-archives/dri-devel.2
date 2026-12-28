Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C97E606A68F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+xdhR0C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AEAD10E0C3;
	Mon, 28 Dec 2026 12:48:36 +0000 (UTC)
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40D8710E0C3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:48:30 +0000 (UTC)
Received: by mail-lr2-f6.google.com with SMTP id
 38308e7fff4ca-3c2bd068d25so31420741fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 04:48:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462108; cv=none;
 d=google.com; s=arc-20260327;
 b=naivspQSL1WG2tJbHjU1MDE8DWt0cAr1kFLHFkVvsA+KWhg6mTtw5NKr3P5G5evvQi
 kHs/uy9Fe0FQv7wFL1121pQbCh/eHVxvptlyEicG5PqCj1kXcz9ohM1QMl1y4Ru1nbMQ
 jVL5AfNdP57hq2W4WXFOGoARuQX8Rfz3LafJtG4ahew3vizgH1zHQC8xFwn60U/MWt+I
 dUsOi5W6m4rzAY1gW0taU/qzklOwN7xfeXCwAUkxCKOxcaV+8qvyGWrG48ML/S7eGAaG
 HCZqKnFZbKr9TCOXwmS/7iUrTQM+jdLt4NrCJCI/FAIG6CMUUJ5jurMEFjQa1F5nwUaO
 cY/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
 fh=PLjLJtqxhjpEzRvAH1Ka4E2rfuK7NNO75QLxao9z+pI=;
 b=YybHLl9ylE+xeifPSd+cCpU0gN0h5Sizyw3l02D8KJz8VmjltU5CFVsyV2325kmzT5
 kCJlhSiLXxj23EqYkSZnmllZivwNlc6xjWl5m0bhXxIN39FDLLylkB+sjtbDboiFHNPh
 PU981z90RRmP28hIBFf3kI2soEtLaMdXfW7wUje+zIU7cRUMgfMbQ30x0sfm9M/cmmUU
 DvSs1lDF5K7BLJ0RAdclBdQc4bb5d76t6EWWVv1VANfZSDceEpcVT/57ZtFnfGjhmUEj
 /q79Aq6kxR/l/jSAB/yOy6UYchA3qpzpxvOrx0Ge8lPBQjxMpGEu4hRqV9Zsk0tSdPmZ
 DLtg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798462108; x=1799066908; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
 b=m+xdhR0CtRClkPHjviyn7xKE6HqYiwc6OW869i3weJyLelsGb0i+JJ6cppyk+G8kag
 O+QgB/vhPOE2YhtQw1GJfoEk36R2zx1YcA2HVyhDupicluU1e5DQKtRMJNNDlJUXvaSe
 89ffBJ7tAHS5b9Vw6btNxAtkc4M/kRg9WDMVNzYywrYlC1KbJdsq6TQ84LW20l2gUmzn
 HZcXJ27KMtXuEAcQDqkNFr0xazU/cs2KfuEnRIFhoPHvHGbIy3U4hNOTE9oRmrhGQj/l
 WIG3vntM0Gi3d7UAuah5W1KaD54611uQyL3Grj8ib5OUbaw4+yMQHiUqvR3KKURVL4+z
 Q6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798462108; x=1799066908;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
 b=Jso6VafHDujxpbvsloKMRh3elUZ2RLNEWUJXOg9r9RPjLcQiUyEq3mh16b6trXRodL
 SXrVPRWj5dYi3rlpqavClyR0C5ODvZzyBBBW1sID15L2Lwwrz+SQnHZZ5hqhgQyMeCMx
 aCJDvqMFXM3L74RvkCpoqgQse10ydg6sFJwkZTjezg3iC7kJMkM/+69n1RgIcVZgr9yE
 BNxMZbXWCMSO6KsZIIl+vtAQcY/Fy+fWpX5zeCtMuBByM1Ab+N9oF6Ud6AH9BfjYU7BK
 Z5RblvGmfFXCJdiCbInR5dCtTrrDmIw7nf8JiUpYIvrdIpBmVWi/WzWDwu+uJYvLeC0W
 FcaA==
X-Gm-Message-State: AB4q+uFX/XmmAQG4H5d2dO3L9dbaEer7EmACJLyF96Enbb0W7WQlOWoB
 AMkPI2Zp/HfLCZF+4itqgx8iyjpAOApSR809QCAhCF74whktg1ipCS2e7VlO7fG1upp2Id0X1kO
 +VxS7J29M4ZeCzNwCQqjVmRxnsgTc8dU=
X-Gm-Gg: AZFdTZfzIKrZt7lx6wJYoj/YHJbG+FzmmvGncdJLjbJT0j0JpsBEFL4k3KhjjvjFiNH
 cDvYM+EDgC4OGaLduGNwmmQcaMsYUfE5S5huzSBjE2wDJBL/xDL8heEjtZ1zfpZBWzwZO9Ow4aJ
 sJKDBiSgAPj2D3vsD534WxwxTIo5VflSo6d9qE+oxifQQye6ukqQ9y+5ic01/s3WSJXDkbhurNH
 dPIDrfJCj+dga9ek4FmEXdtdBZ2mwiMmGVK4aOyY/OlVG4wDDpuVrm1wu0gj5YcgvC205d4gkHA
 ZSIuyPhkXLaB25+Avl+0pkGqvIg+1OFxXDebT4K7ggxvc+MwGEjoA4yIOZBMzwqmKbLSTlvTN2X
 LK+AzwU6e0ecZDIxrymDfIxcPDolId2aA1nj8lrNu05fzoyA66HXkAUXsTh17zZNFZEr3Dh0ywp
 CQ5PpCb9Yq84AWLQ==
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf8a:b102 with SMTP id
 2adb3069b0e04-5c5cf8ab477mr2479214e87.65.1798462108184; Mon, 28 Dec 2026
 04:48:28 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:48:27 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:48:27 -0800
X-Gm-Features: Aa3M54qB6Qm39YoEnPfNyturqQjOqrM8d3a07VX5BvLKdOxmcHnLiyVLnGW68e0
Message-ID: <CAKoTxXPWPjneBuwVoeD3Pp073H0BGhzjxTBXfXAeY3a-MAK4zQ@mail.gmail.com>
Subject: [PATCH] drm/mcde: use clipped framebuffer address
To: Linus Walleij <linusw@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver relies on the clipped source coordinates from
drm_atomic_helper_check_plane_state(), but obtains the framebuffer address
from the unclipped coordinates.  Use the clipped variant in the atomic
check and atomic flush paths.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mcde/mcde_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mcde/mcde_display.c
b/drivers/gpu/drm/mcde/mcde_display.c
index 57305fdbcdcc..b630289dabbd 100644
--- a/drivers/gpu/drm/mcde/mcde_display.c
+++ b/drivers/gpu/drm/mcde/mcde_display.c
@@ -187,7 +187,7 @@ static int mcde_plane_helper_atomic_check(struct
drm_plane *plane,

 	mode = &cstate->mode;

-	u32 offset = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+	u32 offset = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 	/* FB base address must be dword aligned. */
 	if (offset & 3) {
@@ -1413,7 +1413,7 @@ static void
mcde_plane_helper_atomic_update(struct drm_plane *plane,
 	 * from the DRM core before the display is enabled.
 	 */
 	if (fb) {
-		mcde_set_extsrc(mcde, drm_fb_dma_get_gem_addr(fb, pstate, 0));
+		mcde_set_extsrc(mcde, drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0));
 		dev_info_once(mcde->dev, "first update of display contents\n");
 	} else {
 		/*
-- 
2.98.0
