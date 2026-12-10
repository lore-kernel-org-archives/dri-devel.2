Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38AA606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XcsJ+EHV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2905310E90B;
	Thu, 10 Dec 2026 16:52:51 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15AA510E90B
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:52:45 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so91058c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796921564; x=1797526364; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
 b=XcsJ+EHVhaZWX9ISDC6KGGiLce1hyUzG/TXwzBy56D1MEwqZWu3XD/he7Fo/BYIyMy
 IKIw5gwuHzIiw0WoS5eYxNTxKXz80WVwfzAbx43KI6ofLxk1B9oeCtb12rNp0kEl0HQq
 uIIsgXrvfTiSzscwWwv/il87PQ9UkIRkIPZQenS0n9npXcyqezl8337SUXVQZn3gG0M0
 UyNXFrOgAeMOLSzHTu79eyM65jiICd/YcfIDpR4o9Zkq0jXhKBWXAkOK5SV3GBJf+Mvn
 AYRi3fSKL1wA/7O1v/5K+KbYUHM6lRRj1TfI3XKLT3GrMKBvmUWGtiKII/KNuVqmHwza
 timA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921564; x=1797526364;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
 b=za5Uh2Mi0UHCila1in7bm9Ukcul9TvRqcmzum6izAIqtKLNj6cxrdap47xmt7bqasj
 HRWCO5Q3UCsLgSHm+3IpOFIE8yaNWKR2yUhWZsfUqmT44rmlD1OjdX1zFfwQ1YLFhLv1
 SyVMS44fpNVc9MzPvmBdW+DZdCh+A3K8ooHYLbYd3eIgOfl/TaFVx3sQx10CTd5nFNN1
 qlr3nnL2ytc8+UkxZ6EnFW54zNfbkwDo/TAe/RRcJvRgGbUl+7gwQa1qEXdef2hJKqMR
 yYilxOX+7jhDDgUv0eoMALyBoAK4/aqcTTEMIXFVNnu4WbSrUUGwUkPQyFkNGTY7In6f
 q0Kg==
X-Forwarded-Encrypted: i=1;
 AL+hErEZtBSsQ/ZoZOo9GZAauWEDtYunorWYsY0PZ0cUIQLdnJJryCjQIitEF4WmdFvpV43SadB419Hoy/g=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9zmcaUKUsDhX5+/9e8n8raswCpWVtbeiE2Evu6mPECJLFN7MjW
 3iPhf+HWAmB3/jnwe9nz/ufv4fA4qWxm+SO62JOSaVAujylCFSFxv7iFpIvT/1fbgFPEhKi+Cbv
 n+5yg
X-Gm-Gg: AZFdTZd8E3AdB7YdKNMegZrDaQgY/x6BioVYoSjOLin5PJ/eKZdx7JX4IWeFrL1iOub
 8X2hByditUFEYjUxhsTPwIIT1IblE3u+1eppRgss7ZNbp+B9C55Vw0akogFMT96OP7QxLG569Xu
 +nPUZSoiPHd1Cxbx11GXy/O3x/VrLOQsMsI5ALF5SHOwy/YoN4UZV99xJvs2Vy6iAsZpUnlwFfT
 HfxePNMtpdHp1b216o589K7c/kRuJKjN4juCQmYivONKKt4vxQJktvbHllH7sDboDeFBADMJclj
 GokxTMtvysz+/Uw0qIMPwaUpBJ8MhgkDZyIM3ioBx6kANAUFSEyqYfStyByKs0pqcgdkghXdYpa
 mdSJPlO+SO9HqAScL5aOLxbx4a+T32X2QcItGcgFwPZ3OTFJmP/XTlFvzXAcIhOwaX9xsMxi6UA
 b+lRrC5jY+97FTo1whxm98pO6jl2Wko7Q6FtamCnZUG14bTjwHjYjxRR9/rKS/T28aX+avH50Ev
 qREL1syZjeibWvx+w9WSfaBdPGu3Q4/uPAmnDh3PCcPHewqeQy6iI3ce8yvv3I4EfFtCXavmUA+
 ixoX54nlhplthF9sV6LvZ9Vxc+7laP/+21He3q2B9wauaIL+6fVl
X-Received: by 2002:a05:7022:29c:20b0:184:992:c9ec with SMTP id
 a92af1059eb24-1b614dfad84mr139032c88.38.1796921564083; 
 Thu, 10 Dec 2026 08:52:44 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net
 ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:52:43 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org, akpm@linux-foundation.org, kuba@kernel.org,
 sumits@kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 1/2] mailmap: Update Sumit Semwal's email address
Date: Thu, 10 Dec 2026 22:22:26 +0530
Message-ID: <20261210165228.111290-2-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165228.111290-1-sumit.semwal@linaro.org>
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Updated to point to sumits@kernel.org ID instead

Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>
---
 .mailmap | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..e4250c2fae9b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -945,7 +945,8 @@ Sudarshan Rajagopalan <quic_sudaraja@quicinc.com> <sudaraja@codeaurora.org>
 Sudeep Holla <sudeep.holla@kernel.org> Sudeep KarkadaNagesha <sudeep.karkadanagesha@arm.com>
 Sudeep Holla <sudeep.holla@kernel.org> <sudeep.holla@arm.com>
 Sumit Garg <sumit.garg@kernel.org> <sumit.garg@linaro.org>
-Sumit Semwal <sumit.semwal@ti.com>
+Sumit Semwal <sumits@kernel.org> <sumit.semwal@linaro.org>
+Sumit Semwal <sumits@kernel.org> <sumit.semwal@ti.com>
 Surabhi Vishnoi <quic_svishnoi@quicinc.com> <svishnoi@codeaurora.org>
 Sven Eckelmann <sven@narfation.org> <seckelmann@datto.com>
 Sven Eckelmann <sven@narfation.org> <sven.eckelmann@gmx.de>
-- 
2.53.0

