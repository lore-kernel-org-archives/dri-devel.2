Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29400606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 10:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxSTl9Gr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 933F110E327;
	Fri,  1 Jan 2027 10:49:34 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2D7B10E392
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 10:49:28 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso6346176f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 02:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798800567; x=1799405367; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hFhtgzTmq3j3Gqjd21vGfVmIBL53K1IX6rgnvlVCK74=;
 b=xxSTl9Grac2en3KWpssGVsBdj5cpinRnjMgyALvOr3wPvGE2we1WS6XnINpbfV6Kub
 9vz16Y3h0R1MWrU/rTOX/suDj5a+UJWevOZkMRmy0fCKbj7KXQmXRG3G5+py0rr8ELX7
 dHAfVHMyNa+5L4DqHD8aOqKXXD2woHyaV9sFF6mc1NAhZXWdqWZuFWvMrYyvznfKH3D1
 HjOzqgKmtqBB6lJM0Csmjztii1NSuE4x0Y2xh/UXinAaTtHmaP7fTjuoRCLjF7yX7N1f
 ZH67CPRNzjz124PWwln6XQ8RuywrDWKLmCbtQlbmUxbW5NcS6GO1yf2fYRx4NpVFXqam
 3a/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798800567; x=1799405367;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hFhtgzTmq3j3Gqjd21vGfVmIBL53K1IX6rgnvlVCK74=;
 b=P8OISt5O7CYx07NGMmQwBj1UhjyFDqEBVSCSuPWWyhMMi15oTh9JUYdOsX8XXrFwTv
 52i2+UZqY6KopyoRR/1iMgxTtnDg6WoNnMVEa7ZQw4cUoxZBJPdKnEuAFPDg4oktScAC
 B11/AnmCL2C+NbUO4nSa5W/udKogMSHMOfAnwER6tum5I58ZyDTWV6+BhaBdrCATii0D
 +ZQSRJ16aTxxq8Jo5epvNBQNNviYLU6pXoJqLiAvaqOopLwPAzVdvdZ8NZD3I6tes1KK
 Lp4VVzOmRd+AH9pmzu0P0+0HeiN08bd14yM/p4Ay92r9TXiWCDbygFEjRMGsdfzKnhwT
 eKkA==
X-Forwarded-Encrypted: i=1;
 AL+hErGAt0OHctHEap14zWZ1Jnt7I6rQgSHK739SVbYL8DH8svjI5b4HLf27/exqFffkYX7fyF+wr7TqkcA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH43qe+mlOk4SDk/vEeLbNJT4egwz1Pr6oNIbzGSMDArlNErlN6
 YSBZlGia69Ro60ds6p6KhqPy25WbtmgliwRfuSEBk1hb0wzQBRg6T9jhi4vh8g==
X-Gm-Gg: AZFdTZd1b6VCWytgCocozpZsPC9MTMDoh29Z7MkNxYaIia/LVo4c4OI0M7Soy59Jszq
 qz6SwhJRxaLj0OlhZnkEHKWgusDwfhBjUSO/QwIOp1MrjjngCRXL2cMFeSksX5HmqG/vqpsvIID
 2YW1OP+Nfx5DHRwCzPQU1APfh8BgeGstCHk3fuHUu0wQvHjgf7xH7gEOiQxcy/f3eHABAvHGqQm
 kaSwn9Ufscb+GKs5/xsEAcssy3OfeY1Ia/7RHDlFVHTbrd1m6hIvNQVTNKEd2ggVB8kB+T3dIAX
 5ZPg9PKXsSIKnIm5jUjFgT4UepaJ9fHLzpiPuKnJLpmxgeZ4ezOXQLSnmG7lMjNWZdOJPDdCKET
 sQmJcQG0lH+jSF76KGili23ibtXs5/+LroQBp5Wb+TFqxoPd71qeTANqKiPhwO3wbgTITsq7jBj
 05iN9JY6jRHR3B/banusOwqddu5bWBG83ay4j7fMX7VSoLPwzO3Zzcv4LXe+YxD2S2GEb3FDjz6
 TAY1ayQGFmqP856QBD3Ab2dqVgDxIhdPdVG7xBTUrQYLExYPQH4RICowrnE1BZom3gDpyqVWwYo
 9rS7mSbOrUdnBsd0/+m5O/72/EC7HgTIOBajfmVjtGxIjj8LsyKww4dXIEHyfpTkFXIHEI9TTrv
 6zNgc7tNPtFSAVluClWUmPEoWcLKIFqv1PzsYRx6+CQ==
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id
 ffacd0b85a97d-4f1515c7304mr37258578f8f.41.1798800567137; 
 Fri, 01 Jan 2027 02:49:27 -0800 (PST)
Received: from [127.0.1.1]
 (2a01cb0007c59900b62e99fffe1db0d5.ipv6.abo.wanadoo.fr.
 [2a01:cb00:7c5:9900:b62e:99ff:fe1d:b0d5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm56576570f8f.39.2027.01.01.02.49.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 02:49:26 -0800 (PST)
From: Amin GATTOUT <amin.gattout@gmail.com>
Date: Fri, 01 Jan 2027 11:49:20 +0100
Subject: [PATCH] drm: nova: fix comment referencing ObjectRef
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-fix-comment-v1-1-633eebc1d9a3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwND3bTMCt3k/Nzc1LwSXQszs5RE8xRTk2TjFCWgjoKiVKA02LTo2Np
 aAF7/tT9dAAAA
X-Change-ID: 20270101-fix-comment-866da7d54c3d
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Maxime Ripard <mripard@kernel.org>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Amin GATTOUT <amin.gattout@gmail.com>
X-Mailer: b4 0.14.3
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

The documentation of lookup_handle() refers to an ObjectRef type which
does not exist.

The function return an ARef, so update the documentation accordingly.

Fixes: cdeaeb9dd762 ("drm: nova-drm: add initial driver skeleton")
Signed-off-by: Amin GATTOUT <amin.gattout@gmail.com>
---
 drivers/gpu/drm/nova/gem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nova/gem.rs b/drivers/gpu/drm/nova/gem.rs
index 2a21ff8ba579..5dbbf9e97491 100644
--- a/drivers/gpu/drm/nova/gem.rs
+++ b/drivers/gpu/drm/nova/gem.rs
@@ -40,7 +40,7 @@ pub(crate) fn new(dev: &NovaDevice, size: usize) -> Result<ARef<gem::Object<Self
         gem::Object::<Self>::new(dev, aligned_size, ())
     }
 
-    /// Look up a GEM object handle for a `File` and return an `ObjectRef` for it.
+    /// Look up a GEM object handle for a `File` and return an `ARef` for it.
     #[inline]
     pub(crate) fn lookup_handle(
         file: &drm::File<NovaDriver>,

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20270101-fix-comment-866da7d54c3d

Best regards,
-- 
Amin GATTOUT <amin.gattout@gmail.com>

