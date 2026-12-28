Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57113606A68F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=V99Qy2fp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEE5910F3B3;
	Mon, 28 Dec 2026 22:49:06 +0000 (UTC)
Received: from mail-vs1-f100.google.com (mail-vs1-f100.google.com
 [209.85.217.100])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D928510F3B3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:48:56 +0000 (UTC)
Received: by mail-vs1-f100.google.com with SMTP id
 ada2fe7eead31-7dd7673d449so2487126137.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498136; x=1799102936;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
 b=KwcHKM0cY8ZLqBCAbRQ+2MW8MHkh3OPE42qzFuLHeL2GukvwI49fdcMv9RO0VOD/F7
 Q8XMk5rkcO4b8+CmdRKneYaRX9P07sTLzl0KiVZQDPw+ZqqsCQFhxxGq8EmRixC/UA7n
 5SEMs+2Rd5cZTUq8SDvlW3N34gK750FP/W9LRpaccTzZ6zv42iB77HBeB9G5c4M3uH/y
 W2T2G+mfwhHo0s5PBrhjfiSo9k3ocJIquYocwC2tjrtAJhliB7nVgw6o7TYwJLsdNMfZ
 BgT+HR+0kcH8uU9xBbFnOw/Mc7Az2fv3Iam7Odg+rDVgNXFzg/pdovZrUojL/5GEtKAx
 VplQ==
X-Gm-Message-State: AB4q+uFDiHhVOWJ0dTUv6Bbml+G9kgqB3X0eOYstGRhQm50VGk8DcYNI
 /fcgBSl/tVsQKp2OpdnXDx8mA78iSCNh1cfPsYz2iEG3cjym3Sb/Mel/86s/ydc0e2f9zJXv0QM
 D4f4kLJlMpyV4Le4rccVMse1JjDmnKqyXdltyPUcExCNwD9stDQOYsCO2nUrXH1aWZ1LY3/yfJ7
 K1kOQNPmY4smyBOyKun5KYKDhkxKrL/LtR38ej084aoH65EzKipfj1gWc6iYtqTZLyO5ptWJpMi
 XRtvTd8IHlZYrOulgBn
X-Gm-Gg: AZFdTZcZPvsUyW0/kEiKPA2mj3LnBZ+SWJT1ijNc47bxex3X8s+Yge9rpy6hmtsGQz8
 cUwJ/lgAT0IViifxUVH1tCEMa1Z3Re4cXnSepOQbF8zvz2mFQ0nrIi9pqoDOXn8FsLqGk8KN7KG
 nN9x3tuEsKzSxwowvLIZ8CPX7i+ig2Z6KErwWvBnBbcqGLRv1ZXeCIiKgR9278K45JwTpOpYzm9
 CUN1BsbD3oi38cyqwMx48W1T5LfWXpTBRTVQu5Xl3F8+Jjd+uWYFrft5Y0moj+WNOQTgZihtIxv
 rFFgGCeVW/qqIK5X9Lf7Hl9/i/oDhCwS1AI7U4Ows29jc8PpmrCYhk/hHRYpDEYFq1ZGtZr0WE5
 ydFhCPPUIgFKSO1hIgWpZDzvQZ0LBqd42gyghwOwpZMYc3ZgDOqT4E7XCZ3Babk/AhGetmvulnH
 vhVNpZhvtnnCqb3J3F9FZir7a2eL2as3xFzO+teL9WnH6arw==
X-Received: by 2002:a05:6102:e09:b0:7db:1890:ba70 with SMTP id
 ada2fe7eead31-7ddc00363b8mr7057697137.9.1798498135514; 
 Mon, 28 Dec 2026 14:48:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 a1e0cc1a2514c-9a3592404fesm1578337241.5.2026.12.28.14.48.55
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:48:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9249c29e094so97721006d6.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798498135; x=1799102935;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
 b=V99Qy2fpIIBmAYoKtwPDVMKf1XUJDrUEh903wXJS2g6IKV01eJoyFM8pYfVe+wLuiX
 TGJrlYY0W91l9FSy3UunWpxkbuuync7gGgn/ECR/6x0ZaHMBo8whZ+nKUp+dGk4tiG2E
 1PQvf73cfWS3nmiORCBwJOW/UJF0aF89B/L4w=
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id
 6a1803df08f44-9249fccef6cmr351537156d6.32.1798498134755; 
 Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id
 6a1803df08f44-9249fccef6cmr351536866d6.32.1798498134256; 
 Mon, 28 Dec 2026 14:48:54 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:48:51 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org,
 Zack Rusin <zack.rusin@broadcom.com>, stable@vger.kernel.org
Subject: [PATCH 2/2] drm/vmwgfx: Check the new plane states for the implicit
 framebuffer
Date: Mon, 28 Dec 2026 17:48:46 -0500
Message-ID: <20261228224846.1197321-3-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Legacy display units all scan out of one framebuffer, so
vmw_kms_check_implicit() has to reject states in which two units have
different framebuffers. It checks the current plane states instead of
the new ones, though, and skips units whose CRTC is disabled, even
though their primary plane can still have a framebuffer.

So it accepts a commit that gives two units different framebuffers and
then rejects every later commit that keeps both enabled, including the
fbdev damage updates. lds->fb, which holds no reference, can also be
left pointing to a freed framebuffer, which vmw_ldu_fb_unpin() uses.

Check the new plane states, and every unit with an attached primary
plane.

Fixes: 9d9486e43728 ("drm/vmwgfx: Fix up the implicit display unit handling")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
index fed844ccd789..0a93897ee20e 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -909,14 +909,18 @@ static int vmw_kms_check_implicit(struct drm_device *dev,
 		if (IS_ERR(crtc_state))
 			return PTR_ERR(crtc_state);
 
-		if (!crtc_state || !crtc_state->enable)
-			continue;
-
 		/*
-		 * Can't move primary planes across crtcs, so this is OK.
-		 * It also means we don't need to take the plane mutex.
+		 * Check the new plane state if the commit changes the plane.
+		 * Otherwise use the current one, without taking the plane
+		 * mutex: every commit takes the locks of all the implicit crtcs
+		 * here, and a primary plane can only be on its own crtc.
+		 *
+		 * Don't skip disabled crtcs. A primary plane can keep its
+		 * framebuffer on one, and its unit is then still active.
 		 */
-		plane_state = du->primary.state;
+		plane_state = drm_atomic_get_new_plane_state(state, &du->primary);
+		if (!plane_state)
+			plane_state = du->primary.state;
 		if (plane_state->crtc != crtc)
 			continue;
 
-- 
2.53.0

