Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3532606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=FS9gjpkF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 695BA10F4BC;
	Mon,  7 Dec 2026 17:16:41 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FAE910F4BC
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:16:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796663791; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=EDddPucmQMiYpCmpk+NcJpO8Y+zknLOEOy7SdTIYloSNa36G7EHFHbznB8Uas38WK6J5Opt3fEI5F7ogeiT+kAE1U7HC3LDDnQ/xprV/45L6lLi+ZN6L+ZVB/HwqrC3CWegFKxv0M987JOpBcnQRiO/k5ZERSwVekjRxRg5Fi60=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796663791;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=liiGk/hNN/rIRe5cJbGKhXPN4QuYlRJ28hyVXZpCBz0=; 
 b=A3SDc7KO8yV9gS3TbRcdP4BPb5rYHHQthZ7yW0MHtU+jw1ZA/4uJfpFo6WlC4kKdjIz3bDnNXfxwwwCW8O56mlXH3ukhdKMi7c0ze3QNJfN2rZZDDbQS0FFyOGK4/WbuoImFF32an3tvb4KSEC0ZECBG/5rEZRDtgYjcTxd8MRw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=FS9gjpkFtiTnotxGIE33lAoy4B+tF1/Jp13+RuoALLEwbYJkyfPRWEu69cWrlt4trznytu5l7muVJqePtHB5jab9iEqClnZtqguVgj1yCgDlLAesnUj9aPFrwrCxmDIgxiNxgJ/V108zvWXbQul3FA4BjmbTd0g9l+XeUlJK9Mg=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=liiGk/hNN/rIRe5cJbGKhXPN4QuYlRJ28hyVXZpCBz0=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796663789315675.5481318751454;
 Mon, 7 Dec 2026 09:16:29 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Mon, 07 Dec 2026 10:16:03 -0700
Subject: [PATCH v2 1/2] drm/tyr: get preallocated gpuva before mapping starts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
In-Reply-To: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 alvin.sun@linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1235;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=x/p0NJkbnPV+WQYtV+8abC/kNvX/50mk5SqI+YMQJx8=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNliL+8qHy43OimcUqy9N1isSeWFpWCs+LdsG52AQpFfS
 6Kk3pl3lLIwiHExyIopspy1N+oRr3pvpDv/fzPMHFYmkCEMXJwCMJGnygx/OHyuCF/9t2lNkIy3
 4w1v3Snn7apmqs2yrzjxw+9IZbTHVob/uQsf3H50j4fVRHjZic2nZnx5LD3no3iT3uucdR95722
 QZwIA
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, it is possible for a page table mapping to succeed, while the
call to obtain a preallocated gpuva could fail, so that an error is
returned before gpuvm is updated with the new mapping.

Avoid this scenario by obtaining the preallocated gpuva before the page
table is modified.

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 drivers/gpu/drm/tyr/vm.rs | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 62d1d37db413..345d3e9c2b32 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -658,6 +658,9 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
+        // Return any error here before modifying the page table.
+        let gpuva = context.preallocated_gpuva()?;
+
         let sgt = op.obj().sg_table(context.dev).inspect_err(|e| {
             dev_err!(context.dev, "Failed to get sg_table: {:?}", e);
         })?;
@@ -728,7 +731,6 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
-        let gpuva = context.preallocated_gpuva()?;
         let op = op.insert(gpuva, GpuVaData { prot });
 
         Ok(op)

-- 
2.56.0

