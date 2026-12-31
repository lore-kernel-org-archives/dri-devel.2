Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2A5606A6A8
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHsvntGL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7923D10E8D1;
	Thu, 31 Dec 2026 23:59:51 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F280610E8D1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:59:43 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38aa42d64daso14148514eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761583; x=1799366383; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vwPUhTq2njACdJzzE9MvhNdgI7bPInv12qlc29MLofI=;
 b=iHsvntGLhTmZqLl1b3AYMktmusxgYLHbA6TqeXj7CA2Jk/haKU/AhcklXf/+j2/cV0
 jNmhCPIujHXBcK4zO8BwAV7jiGVzflx7YiyqalkkSlpbXQVG2/h99xKEeDqiQWqC01EY
 +FNAy/ZNY1IPAv0bPJLtchIN4tGc/wfp9CYk7RA8innQTSqDbhLAhxdls7SRMOyCPauY
 aRcz9s1MdtKEQewMCzfqraaxsZdG17QE8d6eMtqYxJaucxP92kOjXS0FUE7/AUklgSiw
 Rf8Fq9Nwu12IbaHdHOU4PigBfmVhDhXlXgQf0tHUJ/OjI4JCo73COzyC56jpVgf+P7xi
 jpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761583; x=1799366383;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vwPUhTq2njACdJzzE9MvhNdgI7bPInv12qlc29MLofI=;
 b=o6uj8UfcPit42Wx51r2pTvYztjIbZVDgnSXV1npu0td0pyH5aZfZRYNYbmB1yq59nH
 gaFjBVcz8Y+UB72mVVHelJDhLg88xgHNAdfzKvPsezGknMLpRpaD2R8f+UTxQcrVfjez
 CpNbo5NV5kGRSm41cksDNkciABG25sDDhJJg8OagIofImc+Im7KMnfA/klYQy2u1mdMy
 R/jFGUFpMU8fAzA52k9J0HXwWb99gvErVqY1EMxSwJpHpmSMUg2Nn8YWVaJ3ORZjGGdg
 EH4XkQA+FXf9GcHrvBFmInMdP+MLzp49jhii7zUlnjS9yn1q57zuyFkwwNTfiL4iF0oJ
 Z8RQ==
X-Gm-Message-State: AB4q+uGQyMl8nuUC3WkY/NSuWlfUZKydmTYufH8wljj4+VPotNULr1uO
 KWBQhuw0370MCOWAwxj7Dvvtxtf9haN3a6eIB4xwNXx34Ba+fxw7wu9MykSDCIfo
X-Gm-Gg: AZFdTZfilhDk6ogFzINIX194YblouYCAJBxUEWeQ50QAsv87ea/yl2Cvlt535Daotgb
 mojQK0hkuHlu6cVH84YAJhoFvhRQwJ+iIdy135qbL8KvE41QnHXd3vqA1QIgsnrzK/Me4Seu7X5
 3yv9mB6M0bD90T1Hh8VWGPP0SYWpKoxzia91RPh1tpUJD55T+beQ9vKmTZX+N6HwU8Ia4EUv1HK
 42KY7vATjv28ldLJLe6l58+IJ6Z67FESMYWOAoniTry8BRptZ76NK3gxrD7G1WNN4h7iqAlsHvv
 ostJVpg51d0RwDCyA6eR2FTREsNn/tbres+gzbr7R89HQ5Jr80RU/fkzMA/+ngZs0Hy1KK7f6xV
 UU2t4bh9aECo7AN7zSR38NRpdy2dNtXsg4pxNY4+lYO5Q+DxIcqmu6xEcfxyYjb1/DStM7Dxyeo
 eKgpu0bFwJib7IdR3FwbDbxdlaD8rFP5Goyv7zEzspoAKs7Y5xjiF7UTbL2trsKjVnhHzz6bSm4
 Gk+ba4zMU4/LuBl26eEmJz8PwFiPasvUKSn8+JuTjPr1joGLVEMs83RyvvtxgY8xezv4tVSePCY
 YKBLmQ6v5ivgpA4pn7TE/aVPda47PCRjMAeNxR4SoGNWsDuHOeEGRuIQh1umqfpAWbg3aEGyLPP
 qq9YRg1lMRXMHtKbS3Jpt6cTPYdO3UWIG8zc=
X-Received: by 2002:a05:693c:37cb:b0:38d:6a0e:32d4 with SMTP id
 5a478bee46e88-38d6a0e3492mr13623501eec.31.1798761582976; 
 Thu, 31 Dec 2026 15:59:42 -0800 (PST)
Received: from localhost.localdomain
 ([2804:1254:20a2:ce00:88cb:af9b:d45c:814b])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3c078a3dsm68974685eec.26.2026.12.31.15.59.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 15:59:42 -0800 (PST)
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Gabriel Gama <operatingsystemsdepression@gmail.com>
Subject: [PATCH 1/2] drm/gma500: Describe Poulsbo video decoder register
 aperture
Date: Thu, 31 Dec 2026 20:59:22 -0300
Message-ID: <20261231235923.18841-2-operatingsystemsdepression@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
References: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record the MSVDX register aperture in BAR 0 described by the historical
GPL-2.0 Intel PSB kernel header. These two hardware facts do not access
hardware or change the existing KMS mapping. The Linux source retains
its original Intel copyright. The historical header credits Intel and
Tungsten Graphics; its original source and notices remain preserved.

Link: https://github.com/gregkh/psb-kmp/blob/98b5307e5158a9ac401b29128ddd1184ae06b4d7/psb_drv.h

ChatGPT/Codex assisted substantially with drafting and review.

Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>
---
 drivers/gpu/drm/gma500/psb_drv.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/gma500/psb_drv.h b/drivers/gpu/drm/gma500/psb_drv.h
index db197b8..38429ba 100644
--- a/drivers/gpu/drm/gma500/psb_drv.h
+++ b/drivers/gpu/drm/gma500/psb_drv.h
@@ -45,6 +45,8 @@
 #define PSB_SGX_SIZE		 0x8000
 #define PSB_SGX_OFFSET		 0x00040000
 #define MRST_SGX_OFFSET		 0x00080000
+#define PSB_MSVDX_OFFSET	 0x00050000
+#define PSB_MSVDX_SIZE		 0x00008000
 
 /* PCI resource identifiers */
 #define PSB_MMIO_RESOURCE	 0
-- 
2.56.1

