Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74441606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 23:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=CQUe/jip
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE92910ED14;
	Fri,  4 Dec 2026 23:53:55 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFE3710ED14
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:53:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796428427; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=g+vdVXresYLbzZ06qwi1z144j/5ahQJCDoZz1zjHKFGZiuKldpMEtBVoRxEbtqH1tA+j0f7gcfc1W7JkCNitvllK0HF2zz6kZQEX60zNvFoamWhUtfMWDYWa8mX81v0NhtzwstY+D2D8/GTsdXbqow8XvhbCSUsdz9ez5h2+ouk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796428427;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=F4yw7o+THyBt2tSCPQRAMHg+kem8iWtjtFTVkoVz6G4=; 
 b=IZ2gzFgmmEex08PwFFpUKrZyK5VfTsIdaw/iTxxfJerIfpCgsFc9k6o3nHyGgmfXRX8ZGumgEHobl1gY4GxEdPz0So/r1jwvdiHtsxjD+vZwHO2ItA7w9Eoblrg1bpbmKzD63qhi7Xd+KOYINiD9RG6pt1dBIUiaDv8pOoJQmYs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=CQUe/jipNiKeOuzknEq9fpxzMQAO3q4mn7yAvA6oQcDPeq8ryPDDhMXabptuDKbQbiX5pM1h5I5FwhzL7BVcLUApI9cTjZtgcpAcHCee4ivQjyRCfdNKzS540P5XOKzfCmS3iOMce1dJtHIXcsgAMiGiSKYhFCn3UdOxx5TICCA=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=F4yw7o+THyBt2tSCPQRAMHg+kem8iWtjtFTVkoVz6G4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796428426326971.1204579098531;
 Fri, 4 Dec 2026 15:53:46 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Fri, 04 Dec 2026 16:53:42 -0700
Subject: [PATCH 1/2] drm/tyr: get preallocated gpuva before mapping starts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-mark_failed-v1-1-39a5dca6d594@collabora.com>
References: <20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com>
In-Reply-To: <20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com>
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
 bh=p6asxC3fmIN7vBHaLvw2TMf3RnpmXg07SPrzFj7p9iw=;
 b=kA0DAAoWeagp5wxefesByyZiAGsTUoiiGB3qpEsJk96aAAdPQYPbnp/0TDx3aYjE/ShNMUwN7
 Yh1BAAWCgAdFiEEzT8yjBd67zItn/+Deagp5wxefesFAmsTUogACgkQeagp5wxefetlggD7BKOu
 FnYxKKI0dBFtuFkMt/fuJ7IqBwbaLKInNwd43RYA/02UI9GgBl0LE6vNKxnj7/CHHZ0WGBzxCA7
 7V3+ACOgE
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
index 323ad647ad19..e80f2cdd0fb5 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -659,6 +659,9 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
+        // Return any error here before modifying the page table.
+        let gpuva = context.preallocated_gpuva()?;
+
         let sgt = op.obj().sg_table(context.dev).inspect_err(|e| {
             dev_err!(context.dev, "Failed to get sg_table: {:?}", e);
         })?;
@@ -729,7 +732,6 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
-        let gpuva = context.preallocated_gpuva()?;
         let op = op.insert(gpuva, GpuVaData { prot });
 
         Ok(op)

-- 
2.56.0

