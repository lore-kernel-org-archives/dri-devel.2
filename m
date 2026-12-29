Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999D0606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vL3C6i+B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F31D310F2B6;
	Tue, 29 Dec 2026 12:42:44 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A1D610F2B6
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:42:39 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so42315475e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 04:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548157; x=1799152957; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
 b=vL3C6i+BaV1DoRCwaG2mTfQe1ZiRAocFxZgQJJtEMGGmVFKICI2ZBjVka9aHBl8h1A
 LhcBqsY/qcT5kF9259BGAUfnwEBav7VRETcnAIk8DKheoakC8rTYZeCUPeMBQqE6q+6A
 UvM2Qmzy0BLOHwf7CsLfQkdmUWIis5YpK1/L6brj43llz9Ka8qjxu4+T+wcZ7hmyYjgR
 lFvSoo2g/6GM82gT1e7bDTqF58mzXU6xGHj1lBznvUOv2yoykq4g6wmPrifJ23TFqBDO
 Lm72Z0lfxSwJch469OiPZLNrWB5nBYLWFJmUYdRs3FUka9kKWK6bKlue1QHCKTzeuItb
 Yygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548157; x=1799152957;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
 b=aaAR8tXUgK1q2vnb5n745ak6tSYXfeicI/v9G/wl1VQC78BuOQk9UJMmauS//wDgfD
 k3SwSvapza9geplzmu+imouwG3SIFRK5/y0bWpUw3dCEi/ATXAv8Q4D1868I4PwRICUJ
 wJxLqDoPz1s+N/0r8kDHIefb41VSAH/GX3+gaiZxPY2RXBc+HOrNj/HUfmsDech4eip1
 TlBlueN7FIkoaEr/U0ON7MbWd2DWaj45a4I9+x/EiI6txVZu0QSD40qO5Kysmr29LKaT
 flrTFQrWHv28uMpMSus9M20w6+oHBJdfYUhs6myzTwLTSOicw2tK9eq0tsM/dPa+l+lN
 +Z8w==
X-Forwarded-Encrypted: i=1;
 AL+hErE1zk3gugvdUM79iEB0XVMC7HGGB1+p3aNhFgJU7lsFJwJPilAFAWD2PuRHfQlaM7MdKkOmAVbk7Xg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF3JZiEXoBvqBLazr24YqFsWzBU+7IIz1UF12n1+YO3ZoodcN+0
 fqhJBCMbxHma1pjvDtQ+WBhjHmB4we9C04IqWAodbrBqWdsxiYFD5K99
X-Gm-Gg: AZFdTZeE0AA6D9JKZKQmBEtYGxip5uItLbrLc8wpc1yZtAIgrTiigk2d/siArAg9KUc
 SLq2EQNb/xsqoce62syokbevG+m4QC1o8dG4bm0ukktEak8tJ/UFXhhHnheL/P8DnvhMpLS6xdu
 kGnDuug7FUxMQb3/Z5YBkNWloU+gCJE9UNi+sfEvoF2RmKIx3rLTi9eYHXcaGTn2sJWNKTKBNjq
 Azgk/kuUH8o06CK9CL4XyRlstFVeeTs9BpJ7Xh2cIh7aDEursB4QpXtihTL3PK84nekIkixToYR
 t3i7t/hkjmwr8lQqG6tA5I3yOA38CKvnnwjcRGYTlmotGEPZw83cZOmV8F7zXEhBnKjrWNv09yk
 BqOQlhIo4CuGmFSDlnLhtzzmhsUSXDnUnTysk/OaM/q0vpbui9ynHvzlDczFXAwTovrNDu4dSvA
 LDebFzwRigFRgas8UPrIpKvKpjwrxQ9IOKiMu8pFJQMjiMkc20Cw7u0QM7PYn/E+xjVrpB+/MTG
 GZxqz578zMGwIfwRoNve9Jgg50wenIISp66u/lhq6B89LMkMCrNnS0u9g4kXTX5TCyZjycoV7+k
 IzTmYtZgBbfIJZbIdAO+ifxB9wFF3ruiFaE28y8bA2DXSkoYr37dJLhsGNN9/gr/fJ8ucVHa4d4
 kDqFswaJFLTPXILr2ePrkwvG0DJr7RkL9qg==
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id
 5b1f17b1804b1-4bdd23e5ed3mr348574605e9.15.1798548157471; 
 Tue, 29 Dec 2026 04:42:37 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:42:37 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
Date: Tue, 29 Dec 2026 13:40:42 +0100
Message-ID: <20261229124042.63203-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229124042.63203-1-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A doorbell BO mapped into the VM gets a valid system PTE, but the
address in the PTE is the BO's offset in the doorbell BAR and not a bus
address, so the GPU accesses low system memory instead of the doorbell.

Nothing can depend on doorbell BO mappings since the address was never
right. Leave the valid bit off like for GDS/GWS/OA. Don't set the system
bit either, otherwise a 2 MiB doorbell mapping on GFX12.1 gets a PDE
with the no-retry encoding.

Fixes: 5f2f78314c5c ("Revert "drm/amdgpu: don't allow userspace to create a doorbell BO"")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v2: also drop AMDGPU_PL_DOORBELL from the system check.
    
    I tested v1 on an RX 6900 XT in a VM. The change in v2 is only build
    tested.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 91b43c3a8815..e1f52609ac04 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,15 +1451,15 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	/* GDS, GWS and OA offsets are not memory addresses */
+	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
 	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
 	    mem->mem_type != AMDGPU_PL_GDS &&
 	    mem->mem_type != AMDGPU_PL_GWS &&
-	    mem->mem_type != AMDGPU_PL_OA)
+	    mem->mem_type != AMDGPU_PL_OA &&
+	    mem->mem_type != AMDGPU_PL_DOORBELL)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-		    mem->mem_type == AMDGPU_PL_DOORBELL ||
 		    mem->mem_type == AMDGPU_PL_PREEMPT ||
 		    mem->mem_type == AMDGPU_PL_MMIO_REMAP)) {
 		flags |= AMDGPU_PTE_SYSTEM;
-- 
2.56.1

