Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4639B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=f97OjrHh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0E2110F921;
	Tue, 29 Dec 2026 21:40:08 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6948310F35A
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:39:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798580381; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=N9ps6ebtSVfwpPJ5CPhfKFlZq+BhIP2a9kLQaLY0h/tdCl5hTcUicaq70absCy4LzrdY+KjsGVjZBm1H/ALXxGj8/mjdhyBtemcEpXsQ23nR2aiEbgDN3hOMH8dhlNNIqoMqfsOlx+1Bgwjw8z95q7m8i2WEHHHWUU/etv4Lrfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798580381;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=w5e7wL5PGKfG2MbUbXL4ViqYx5Q8Rr2hJpbO+l80BoE=; 
 b=PI43B+tLGJPRe24tvb/hBnmQdtCCseIyeO2f2bjdD2LDRHnSiHBfPs5AKC5jpP0vXoai6LkICF1zCfhdTTFJKcGMxiLp8pGKYsrDH+rKXxtRpHHI2UyzbFdkhprZx2r094WFxkfrN4r+JU7pvox5BL1d78U55LUq9JHRXKRFQSk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=f97OjrHhXn3/MCNyqAhC4U2j4DCfi5EwGnqyfPYFQDufIUxx8a2M3SLTHloonX378bu+cBPa/Vo0iqZy3+CVux0wMIy2TCEj9ZuOLQuelu+q7BejGBQfAsKd01Af0ircIMmzXRCec5xEa78Kfvtj+5n9vRq+fTzRECF7kcKAhJw=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=w5e7wL5PGKfG2MbUbXL4ViqYx5Q8Rr2hJpbO+l80BoE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798580379299350.2691384083654;
 Tue, 29 Dec 2026 13:39:39 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Tue, 29 Dec 2026 14:39:29 -0700
Subject: [PATCH v2 3/3] drm/tyr: implement DriverObject mmap() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-b4-mmap_callback-v2-3-cd95df2112e7@collabora.com>
References: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
In-Reply-To: <20261229-b4-mmap_callback-v2-0-cd95df2112e7@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>, Sami Tolvanen <samitolvanen@google.com>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 Daniel Almeida <daniel.almeida@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=BSp1cBFLoXFOhq/Al41BqMJJmv6+dsL4WAndDsveZ8k=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNkmGlMrExeZ3Jp/Y/1fKaP/Xxk3l6kadsqcDXvf25Kqu
 8/zmohmRykLgxgXg6yYIstZe6Me8ar3Rrrz/zfDzGFlAhnCwMUpABNRY2Nk+P+4OnHSOx+rj9VG
 m+0V1SZ5HbE8wL/rdcqzSQyhhdfErjAyLPq3/MPblZPrpn/kC3yzRqY5Y83x770yuv3rNotyMmo
 pcwAA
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

Implement the new DriverObject::mmap() function in Tyr and use it to
prevent userspace from mapping a buffer that has the flag
DRM_PANTHOR_BO_NO_MMAP.

This also prevents direct mmap() calls on the DRM or dma-buf fd from
bypassing the flag.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 drivers/gpu/drm/tyr/gem.rs | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index a1840ae81094..3fbabfb9f825 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -12,7 +12,8 @@
         shmem, //
     },
     prelude::*,
-    sync::aref::ARef, //
+    sync::aref::ARef,
+    uapi, //
 };
 
 use crate::{
@@ -49,6 +50,14 @@ fn new(_dev: &TyrDrmDevice, _size: usize, args: BoCreateArgs) -> impl PinInit<Se
     fn create_imported(_dev: &TyrDrmDevice, _size: usize) -> impl PinInit<Self, Error> {
         try_pin_init!(Self { flags: 0 })
     }
+
+    fn mmap(obj: &Bo) -> Result {
+        if obj.flags & uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_NO_MMAP != 0 {
+            return Err(EINVAL);
+        }
+
+        Ok(())
+    }
 }
 
 /// Type alias for Tyr GEM buffer objects.

-- 
2.98.0

