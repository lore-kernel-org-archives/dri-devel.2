Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39A5606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=X0ZByUmA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4CDA10E41F;
	Thu, 10 Dec 2026 20:40:49 +0000 (UTC)
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com
 [165.173.182.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D5EB10E41F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 20:40:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796935240; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=SgfCz9H/JUidePr7uDkOKGUXFfiehqH3zKFaP8fH/wsDhAIjb3p0aP1lrhJ+X0suyzvpfcVvxArms7z0ThRh9lvSNGeFHKJRDjHk4FKzh2kYOiwZif2wUc/UGaMvZ3VE0CTyunvTzn1pLazHPMhhvqle9CtUKovK57JZN5gyUGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796935240;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=gd1tCLTOsS0SowYgDqp6yYvaU3uwc5AL8ASM9jRhB68=; 
 b=Waz0pjb1OBgUkonxCTQoJoAYGSxZGv8U3xDzkwtn41L+T2PHB5AnRiFpGaMUbwDLZo3BY0+lDXkLOrXMi4ywzskQsP4rKz6hhD1r+DsNy6bwartwqJF1cDIe/omgqO0Pv4w4MZcX5KEICh0cBEmL+513uMN+Jsphdn7ZUpL5jY0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=X0ZByUmAQAQcuhDhnb3vw5lMuCjdf7G6eETWC6QJMgIDWLPTsRkumujzRcp26LOoJCPCvNIroZzVBf9S7VTxj0sfmjJ8jfNXKe1g+gF8O2QvE/02KDfmeZy9KMK0Kuh5U19zukrCUXNI/4MuH6AOONuvRaF3JVwbmNGwk30rrt0=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=gd1tCLTOsS0SowYgDqp6yYvaU3uwc5AL8ASM9jRhB68=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796935239328807.8561599043983;
 Thu, 10 Dec 2026 12:40:39 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Thu, 10 Dec 2026 13:40:34 -0700
Subject: [PATCH v3 1/2] drm/tyr: get preallocated gpuva before mapping starts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-mark_failed-v3-1-a5dbafa06de5@collabora.com>
References: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
In-Reply-To: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1340;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=TMdWNUk868j+Wx2eMoiBNie7MYWxCCfiEk1nlBPwd2o=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNnSfK4H3/2WTZ31dJPRhoLfXix9ex5NdK2doaBn7PvlI
 Ovsu9d/dZSwMIhxMciKKbKctTfqEa96b6Q7/38zzBxWJpAhDFycAjCRf7cZ/hmwy6/Yx2fz4/fP
 Ba9/JIpXmujPblPwPZiYwXVjWfFGwwMM30uuRYTyOhxVXfP9uF7SZW2TIE2/HdJ2t4Ovf6hYMW8
 DNwA=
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

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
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

