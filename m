Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD18A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHvQR7F/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34C6B10FC0E;
	Tue,  8 Dec 2026 15:44:03 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AC3210E1DD
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 10:01:05 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdebab6fdb3so853229a12.2
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 02:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796464865; x=1797069665; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
 b=oHvQR7F/Jea31Lg/rIdLWfmoUbEyXoOqSHH7lcNGI5VIMVze4sPTlmkd6O0Y6s0nIw
 K0ckQFkODS6IQEtie5RBmyS2IuDYh7FpanVb7Y0xbOw2Gj4nwucueCavTpRUSnIb+VWD
 DORDOTh/J/iH/STKzPCMiX9O0iI2va31/n/OHG9ZLyAf4jzoVVF9WG1iHY/4Wka0N5ma
 n+HzOjinJ+e9FgNYdHRJzPo7nlvNX0csRERVUavrP1gPyK9Cgv9BX45h8hIUtiOxYFcy
 PfRqgWcG1wTO3tEN/wM8neH/3Q1hWhQUKVYMaqJFuFLRy90fqJ5N0NFHhE3wAJilklLM
 9F/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796464865; x=1797069665;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rs0tJWl6bNTivD+SP7oaXfm6j9BCMCmdYMiqPUh/mT4=;
 b=T6wtIAUVMMbrGJD/uhDBWkV8zH6awZPxYShoD8dVN+tT+t7fWn9zSkTghjyVNJozRh
 DX3pFXSosngoFOyM1RbMh0fiLGaE0Wmefg2sMvlQfL+0ZLopvGFTGo0ZqBepjnreHVd2
 jwkkqP51UakFrCpVjzT0fkQxsLcF37m6ex204gMF0nhmiBUf+fWUNnHR33W/mXRTOI6S
 6PgLYtTmxT0m+fY+sEMPltGdPA1i5qyEkmm2zKwmJgOGekYdsRFtyJtuCirbdiMQcn2K
 PRP3+BMnlYTuxM1de5hc+bTDtXlX6uo+Wx9nSJE4BxQRPPyGp7EB9MFIOVEjby1q7ASO
 3GuQ==
X-Gm-Message-State: APuU4Z9U4Im70HomwVrc4K4GRNPABpQTdqOz/Rz46xolIUd17l3MQbt9
 g3ywACcGYDknLYOqOr+cZ/4JfY8+PjSCSJWSFzJsa2b3dqpM3EAfanK7
X-Gm-Gg: AZFdTZexBdfawzYnMDC6Lt4wMCVbF8QsKZKjfOSFUYa0pcFhClO+jzMgTDYa+cGcGkU
 bmslcud/FmCvstgfnu18mfPbRvcBz/iE1nfZjFBueUM59AO458FWPM4MbdEVPIXqdHSBDoCTL8e
 qANIpG4nUhrU2cGzbohwOQbNPY8ZZ5OXiLoSISXOWgzfkjreYCOc3N2yUDHpZSVcoB4GkmOINGt
 7mqfO5kZnNHb/qLwgejIiVKwlFkBVPtdFsz8azWjLfWByd3/XPQZw/h/wlNHVO1hmCRHlMY6gki
 SnGGAoJ0Pakbc1dR25xw4oDe5zkd4X9j3xRkYztm+0KS704qkfvMnvbog62E/Zl8SezXjZkhY63
 R8bNnZ0v7b30wi9/r6O+SDfERwCYvlaAem+ReOtdqPf9DUZYVj0ueP8pYZUrpdLJdvtfAGLoP0R
 Py/jRZTi4L0FFGKnFb1/6EKG6McKWixtvN5/8QJHgXRBtFrtbv4mojIkGf3BrGwJtEkaokZ4MPM
 8PTppRmJlAmEQXlBrc4RiqHkrJQZ1m4KxlUzVtXEelYtTrmFPr5qdB9vV1MjgdVhV+VGqCXl0yR
 LW6DyU/8h5M2Xrf83xtO0ZKHlfFsZK1l8cUDxSyOSfih
X-Received: by 2002:a05:6a21:e01b:b0:414:1abc:6ead with SMTP id
 adf61e73a8af0-4156291eb14mr3866674637.74.1796464864902; 
 Sat, 05 Dec 2026 02:01:04 -0800 (PST)
Received: from dell (80.107.232.153.ap.dti.ne.jp. [153.232.107.80])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce12355f3f4sm2823548a12.7.2026.12.05.02.01.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:01:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] accel/habanalabs: fix double-free in vm_ctx_init_with_ranges()
Date: Sat,  5 Dec 2026 18:00:58 +0800
Message-ID: <20261205100058.1569600-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vm_ctx_init_with_ranges() allocates all HL_VA_RANGE_TYPE_MAX entries of
ctx->va_range[]. When !hdev->pmmu_huge_range (Goya and Gaudi), it frees
ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] and aliases it to
ctx->va_range[HL_VA_RANGE_TYPE_HOST].

If va_range_init() subsequently fails for HL_VA_RANGE_TYPE_DRAM (for
example due to -ENOMEM in add_va_block_locked() during hl_device_open()
context creation, or -EFAULT), cleanup jumps to clear_host_huge_va_range
and falls through to free_va_range:, where the loop calls kfree() on
every slot in ctx->va_range[], freeing the HL_VA_RANGE_TYPE_HOST object
twice:

  BUG: KASAN: double-free in hl_vm_ctx_init
  Call Trace:
   kfree
   hl_vm_ctx_init

If ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] aliases
ctx->va_range[HL_VA_RANGE_TYPE_HOST], clear it to NULL before the
free_va_range loop. Checking pointer equality rather than
!hdev->pmmu_huge_range avoids leaking the separately allocated
HL_VA_RANGE_TYPE_HOST_HUGE entry on earlier hl_mmu_ctx_init() or
HL_VA_RANGE_TYPE_HOST failures before aliasing occurs.

Fixes: 64a7e2955d9a ("habanalabs: split the host MMU properties")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/accel/habanalabs/common/memory.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest via hl_vm_ctx_init() with !hdev->pmmu_huge_range and a
failing DRAM va_range_init(): before this fix, KASAN reports a
double-free in hl_vm_ctx_init(); after this fix, 10/10 iterations
unwind cleanly with 0 KASAN, BUG, or WARNING diagnostics.

 drivers/accel/habanalabs/common/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 2f76776b4..d90c8bbfb 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -2686,6 +2686,9 @@ mmu_ctx_fini:
 	mutex_destroy(&ctx->mem_hash_lock);
 	hl_mmu_ctx_fini(ctx);
 free_va_range:
+	if (ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] ==
+	    ctx->va_range[HL_VA_RANGE_TYPE_HOST])
+		ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] = NULL;
 	for (i = 0 ; i < HL_VA_RANGE_TYPE_MAX ; i++)
 		kfree(ctx->va_range[i]);
 
-- 
2.53.0
