Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5FB606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCxEGdRF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D85BF10EB09;
	Sat,  2 Jan 2027 10:50:19 +0000 (UTC)
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B84A10E1F9
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:05:30 +0000 (UTC)
Received: by mail-dl2-f9.google.com with SMTP id
 a92af1059eb24-14548712bfcso174584c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798787129; x=1799391929; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vqgUTRIWXfoDI/fFKV9TzaIhpzMcnuv+GLD81RztRIU=;
 b=PCxEGdRFv75497razUj57F0sQ7VWK7tDRFBjLjNG93NMHxHs7Z0c+rtcya+ib/eyLc
 4Xk49E6uUHxpNoQb5PSEhTjkMZM+QrVKvRlpmGi18p1N69dFEkE+dsrnouQA3pFvanZX
 YJCM+i7oApx8YbV0mSyWqAt3cavc5sdS7Dn3RbzpajwgS3IaXMCwjrTqQyTqLt743j9k
 3K/yKWY6g3H4sxH4etrWjgJZ0S6v9C584PoOZClDMvydnTbzeNykYNvmYVHsSIhtEzKN
 BmsbgpjtaWEao9O6xHEtvbin+lu41FPYCVavvtxNFlOTnk3g3EbE3zij5327pbU5jpiK
 12FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798787129; x=1799391929;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vqgUTRIWXfoDI/fFKV9TzaIhpzMcnuv+GLD81RztRIU=;
 b=xXVqDzu5XlP06j1S/G8GtRebZlINfou5Yj6YF2CbrKYMCaGI55OH0JtViYAWu+RHoY
 5kCfUpp58brZ2M5NtfInV3uOuTU3JKXOs2w0hq/AiwtDQduijV1+jW1JOJa7utKOIsb5
 4PH/+F7qPWm/23Devrxxo4HsASjAlEdtYMBIlAZYo+hyLnLgUFkNDTPnbVNN6XzsuuFP
 dze74WfW8jlO7sz+46miiHYA+CZe4XnsnVlw1y+TeBzccCpxqH0iQ0RpFfVGEYvUUGPA
 Sx0yT12gLj9GixSnutUPO1n+oewfAWzQ+OmR/WRdchyH5PkTSm8M4P/+RaPuwzbOF3m6
 StIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH4bMYCQ01x9WvkUWtN0ABtUYVyfvcgnjqpwalP7iuG4cWeJV40deKyyyELY80tD+X3cQSdq+WbSQc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFk7bscoYWw8V9QMa9zc58gSYCSyMdXDQzxdyDJCU5xANQCaYmL
 8NOAbaXzCZxT+kWrt7M6LNc6a0sHtKnX3pzjD41Ioex6TGrEbENou+cD
X-Gm-Gg: AZFdTZfaa+FSDoYLAGj9jK6W1o5BEqozdpzoTim8tiCJHaapVCgawejswvyPxGYFq2c
 mOSyLn3aPHENer1LJ0LDy4RsMwGk5IUTVWumWGsRk7KiTPSCRHFlBqGzFkw/ZIMmi8B3CXrASlY
 OWekLqrnM28CmhTsOFk21uTvxsnpGLw+y/4VNdl7RAOuqkhQrvO0AyKmGRiGtrrjsMEVXs+MBJQ
 I3jlJqoQOoM4W5+DNE7tsTnpSVAbo1UtaZ5MTs8VOh8kTs4dUkVCTUhzZcDEaX4dS3ZUCy7tKYw
 9INxHc0aMnsi29qQ2hJ/8vTn1KiSIHPTmZoHD2QjQhLljQuYo4QN/dEiVO02Z6euyMPkIucNRAM
 sq6krtGKOlsZk0Vgp734m774ZYfVh2PQiC9g8aWSyONtiW3sPlxpXk/HgNQW/WaoBvOLPb90e3f
 vMU/CjbE+z4aVObQwqgXQx9x4GRg2IvKDZ53CXPL/YpzaEFAgYe0JUdaR0OlwSECm/L6d8OmUyF
 RV6AYNMPGK3kRXjk3SLiBc8an0uuC8Q4d2cLP1+IDQLjqZNC/M5rRRIIc9zLKQ4d9Txd313xpg0
 BifOn4pIhbWMMeDfBoni7AE2lC27h8NPU82DIEdaTCEfaZnefjF9Abs2Au/GCqX4VoNQ63mPHw=
 =
X-Received: by 2002:a05:7022:b185:20b0:1b7:721e:ec1d with SMTP id
 a92af1059eb24-1c9adca511amr43372429c88.0.1798787129364; 
 Thu, 31 Dec 2026 23:05:29 -0800 (PST)
Received: from fedora (104.160.45.111.16clouds.com. [104.160.45.111])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm102525630c88.2.2026.12.31.23.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:05:29 -0800 (PST)
From: =?UTF-8?q?=E5=9D=87=E8=BF=9C?= <lijunyuan482@gmail.com>
To: paulk@sys-base.io
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/logicvc: Fix OF node leak on layer init failure
Date: Fri,  1 Jan 2027 15:05:17 +0800
Message-ID: <20270101070517.384331-1-lijunyuan482@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

for_each_child_of_node() takes a reference on the current child and
only drops it when the iterator advances. logicvc_layers_init()
already of_node_put()s layers_node when logicvc_layer_init() fails,
but it leaves the loop with goto error without dropping layer_node.
That leaks the child's extra refcount on layer probe failure.

Put the current child before leaving the loop. The error path does
not of_node_put() layer nodes stored on successfully registered
layers, and logicvc_layer_init() fails before list_add_tail(), so
this is not a double-put.

Compiled drivers/gpu/drm/logicvc/logicvc_layer.o with W=1. This was
not runtime-tested; no LogiCVC hardware was available.

Fixes: efeeaefe9be5 ("drm: Add support for the LogiCVC display controller")
Cc: stable@vger.kernel.org
Signed-off-by: 均远 <lijunyuan482@gmail.com>
---
 drivers/gpu/drm/logicvc/logicvc_layer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/logicvc/logicvc_layer.c b/drivers/gpu/drm/logicvc/logicvc_layer.c
index 86976a78d18e..887549a581b0 100644
--- a/drivers/gpu/drm/logicvc/logicvc_layer.c
+++ b/drivers/gpu/drm/logicvc/logicvc_layer.c
@@ -613,6 +613,7 @@ int logicvc_layers_init(struct logicvc_drm *logicvc)
 
 		ret = logicvc_layer_init(logicvc, layer_node, index);
 		if (ret) {
+			of_node_put(layer_node);
 			of_node_put(layers_node);
 			goto error;
 		}
-- 
2.51.0
