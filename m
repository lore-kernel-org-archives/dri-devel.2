Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10C1606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3ZFIj0f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53E9810E9CD;
	Sun,  6 Dec 2026 16:41:32 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB8A710E9CD
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:41:25 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-170135e43c7so6577027c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796575285; x=1797180085; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
 b=Y3ZFIj0fdSyYNRpToJAtKgKZWfFIENhfiW/X9HTjgEZynqVlBzBCADm3i7cZYZrj2j
 i7Ha6IRDFoW14oaj7EHaQDEHIcBZdRaas4Z+tuFVZljkzHJWXN86/unjaAeHkjRPL8d8
 c57GAwa7SGZUCHPEI1lMLWbAN0g1irbEhxera5VwABwEn+B4mfq7wc036w9tZm5N1Q36
 REUXuttXrYpihOePczOvn1LOph8lisHevgcS/nAPSW2Ui77u0hbGV62eTDv+es9h6QvG
 X6Qono0xdI94vDR835lvvT+KmKEI9Ha380bDLLVxGP9Qc6H0gggCY7zuONo1s94S0vyr
 QOuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796575285; x=1797180085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
 b=ERoIjZwX0A/TGfh0NMnLFpHUv5De97Xm8LIJSNGEz1tSTL6ThzcNmdAX9wwRDkVXY1
 +NloFP+Es0x4BCO8l3IY38Hyc/25xV1+jHK6epylaTBsITEntORARxNbxAJJCTIz4s0b
 38HDM0hkAphGQlD+PpJCFzWF4gTfwVSlNkHXw/zW16cY9Xoauub9sY2xXqALSZbUsj8C
 699ZWiBAhRQivqmq5PqiComPeKDC6DeGBxMLV14wRtOUj5rdZzFFfVSaU+3PsZ7kV3ue
 E8GuyIpekThM43kPynZpKA2YDN72t9s3XXiCAY8lG3QGZValrJdkKfAp5aiJ8SXmeuvY
 YNXA==
X-Forwarded-Encrypted: i=1;
 AL+hErESlxVRruVnQHdWepXjH++Z3A/IyrCkpaLTi5vivUpWR04cgWDmQXKBCZ3oRo14Sem3siRqa2RKvDQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/W43yqfvLxCNoVLUUg2C9DzKJKwz7TfX8ummk2d1B9xGTLtrgR
 UpnACckxJ5RbTHCMBQ9QQsv+H/j9U68KdEH6+5yW4wlGMRSdsyLjfKLjNelDGXvO
X-Gm-Gg: AZFdTZdg2iBcK1162fekm6sTZz4w5OVuiWwG/7qTL5ur8IGivlaCt5sGaIOMFBWycr4
 8BLowZlW0Obuo1VwT+P99jnMBuQXR50fVNWz23fwXs/KmmcvjPOME+YagNJBsNPbtQcvSy5S1PB
 jTCYv1PcKGu8V9+48PigL/yZRiExPuLcDdzj5GdtX4Y5QHMuWlzoDXCCdpiDiNi0qx6zGmttdSd
 jKJFRwKvPPlGvzazbbpOFdceoHC3PMVkolLYMx8baJ7dAdhHUN0d/JeiDV+VYhUlpUQhvZQblJH
 WJpu3mPkqkwHM5s5aBAx5nVtDM+nPhLDa0yX2VApw1K9wut1SrgPg/ybRv6EuXnGTUsRdUyNJ1c
 2Pjo6k6SZdTJg/R97jitc3DLpvG1ZNkcg198uA7Wc++cRZXh71f5+2n8GfOxanrZWevGUqdl/1k
 MMe0mgk9U1P53pWpn2972cd9ZA0Z26rgGCFgeUMgn77YsTizvRHA7doUEJM17C29pHrIRzwwdIN
 0+PrHOzdPHMsXhAxj9y4IDLGrIK2v1v82vc66baAU5Mm4y96bNx48mavOvP1modthPetvVtFhJG
 6VK21qTgF2dIJN2IG8DcP68HWMJLVvyE0pW6Eg==
X-Received: by 2002:a05:701b:4306:10b0:1b5:39a3:75e5 with SMTP id
 a92af1059eb24-1b5d7112b9fmr6905783c88.33.1796575285098; 
 Sun, 06 Dec 2026 08:41:25 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:41:24 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v4 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 13:41:14 -0300
Message-ID: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v4:
- Use div_u64() for head->asy.hz / 1000 divisions in nv50.c (32-bit builds).
- Read 35-bit pixel clock, ADJ1000DIV1001, and interlaced state in gb202/nv50/gf119/gv100_head_state() without in-place RMW races.
- Populate armh->mode, armh->view, and armh->or.bpc on readback, handle interlaced modes, validate timestamping bounds, and abort enabling CRTC if readback fails.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 100 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   1 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  14 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  18 ++++
 drivers/gpu/drm/nouveau/nvif/head.c           |  25 +++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  16 +--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  11 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  11 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |   3 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  27 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  26 +++++
 12 files changed, 233 insertions(+), 21 deletions(-)

-- 
2.56.1

