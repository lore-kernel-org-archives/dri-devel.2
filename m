Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8503E606A6BB
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NlK39ZXi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE7EA10F234;
	Mon, 28 Dec 2026 22:48:10 +0000 (UTC)
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com
 [209.85.216.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06A2610F243
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:48:03 +0000 (UTC)
Received: by mail-pj1-f97.google.com with SMTP id
 98e67ed59e1d1-3bb7f66702fso2598193a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498082; x=1799102882;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
 b=IexFruZSrIOsR+nKODhv9P1TRnzn3zwrIjU9/U5bHnCvSgsX3PvqqAINjiy1J6Uhfq
 jcnGgPMnuuOIeOyiNaVAWGX2kdZLwxRajNYjIcS4jVf/uXHUhMpaCLWAPUqdHo/524wJ
 LlUfRb4VcgCcIfcS4DzswhC5OBYhkBT8dPIBwKbTQzy2KiiIAcTmftLNj8EanOH2D3jN
 OeC9HfuWUA55m/ZkMYOXZzKWMS15DY43BxSNzBoBGoRDHErijFkiq+ERllluKZQhHRG2
 /wVecJePqSt1sGmARNpbMdnn05GFL38IvuK6sL/m+m0xQd1IpXnitHcjj5e0qE5ixo1p
 2QzQ==
X-Gm-Message-State: AB4q+uGkfn6B0cnZPoPIQ/SNcofhyTSUZg1AZhPtfXfwvLiR6h9PEYmP
 P15T14DQh8gCa4agukmAQzu5cCgE5+T/4Ix0tEMVddGI60WiPcQeVpN/UPC9CiQtRFt+1cmlV3F
 auqza2PDsfWCXoF9Q7x6Kk9YmtWSTWwA3HSOKT+6kgxJkva/W/AjXto5sMGnI3nTnrMUcfm93Bb
 XAmMFxPZdtuutGINE5h6ITYln8y90CLmUz8Ds6BlcwWb543unRaYBW+nxYs8GyFj7kV2QCaZ0eo
 yM18P7LNkneIOr62vfv
X-Gm-Gg: AZFdTZfpe+41Y0BDgJZ1E7M7eyix2clXHl8MPujcKkJnu/iAbcZ//4Dt+C5aXVFRzS6
 rPhK8gwGzI0mvQbR+qxDZqFEzv5H2mv7EyzCdW49n47lBk43V63UHZQwHDHXDleA5bt84tyfspK
 1FpdydvBThluGWxtmXME+qk+0hmvtL0HP5MBx5nPo3c8QL0iWyZhGSaDW7nQAFtpYCP77hhXktl
 aFG6tcDPZEqUt3uPYwbOAMZsQMz1iu0Cl6GZ4VxYB02677jHZ16Nm9iekebcXgxkB532Fsai+l7
 UFrRfpItlrRyxtXYXrbzfxKvb7ZRYTnXj1tREctuC9fbEXTJg81nPwJbN0yzsbVp9P4tl4sLjYq
 Ax7myP5POXL5S7mqrZonvH/Czjl7i6lJKiq+GMmLywmCJhTEMclTeNG7CfNO/vJ2D43fAxVr0bG
 03GH9w7ISFGEMi5r9SlXODloqJR8eGERTmqBqeHKW/1P6//Q==
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id
 98e67ed59e1d1-3bbbb4a87a5mr16584714a91.42.1798498082359; 
 Mon, 28 Dec 2026 14:48:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9b6ffc46fsm20509489a91.1.2026.12.28.14.48.01
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 28 Dec 2026 14:48:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-56051c3d25dso67015301cf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1798498081; x=1799102881;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
 b=NlK39ZXiJN51WVZXMd67JBlpL2IoEJwtu8XemlsbS5gHyREGv/FcOD70rQqRFCKe89
 Sw3JXArcVtn1eE0fE02CKluBhu9KqMe5icgdWP15Wowk4/VFrBpxFINRLkiwmOj/c2AH
 4aG4Rs639NImgbnMd6Eu9pTZSvxPL4/7nzVOc=
X-Received: by 2002:a05:622a:ea0d:10b0:54d:ac62:b7f5 with SMTP id
 d75a77b69052e-5608f42f28bmr272105891cf.3.1798498081242; 
 Mon, 28 Dec 2026 14:48:01 -0800 (PST)
X-Received: by 2002:a05:622a:ea0d:10b0:54d:ac62:b7f5 with SMTP id
 d75a77b69052e-5608f42f28bmr272105621cf.3.1798498080770; 
 Mon, 28 Dec 2026 14:48:00 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:47:57 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org,
 Martin Minkus <martin.minkus@gmail.com>,
 Zack Rusin <zack.rusin@broadcom.com>, stable@vger.kernel.org
Subject: [PATCH 2/3] drm/vmwgfx: Fix the FIFO space check once the FIFO has
 wrapped
Date: Mon, 28 Dec 2026 17:47:46 -0500
Message-ID: <20261228224747.1196706-3-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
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

Once NEXT_CMD has wrapped around and is behind STOP, the free space in
the FIFO is STOP - NEXT_CMD, but vmw_fifo_is_full() still counts
MAX - NEXT_CMD plus STOP - MIN. FIFO reservations then keep retrying
with fifo_mutex held instead of sleeping in vmw_fifo_wait(), forever if
the device stops processing commands.

Fixes: fb1d9738ca05 ("drm/vmwgfx: Add DRM driver for VMware Virtual GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
index d932e38d7942..209401678784 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
@@ -191,6 +191,10 @@ static bool vmw_fifo_is_full(struct vmw_private *dev_priv, uint32_t bytes)
 	uint32_t min = vmw_fifo_mem_read(dev_priv, SVGA_FIFO_MIN);
 	uint32_t stop = vmw_fifo_mem_read(dev_priv, SVGA_FIFO_STOP);
 
+	/* Once NEXT_CMD has wrapped, the free space ends at STOP. */
+	if (next_cmd < stop)
+		return stop - next_cmd <= bytes;
+
 	return ((max - next_cmd) + (stop - min) <= bytes);
 }
 
-- 
2.53.0

