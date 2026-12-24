Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3417606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=j31/BdkQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F2B910EB71;
	Thu, 24 Dec 2026 00:29:17 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF66210E7B1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 00:29:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798072144; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=JSYE8AKygnMJTntDghIAFw8tLVXw2ARX4SofeVPYxkxVccquuGCE+65E+tz77D3e9YrgDUIGOyycD+kkYIO+AI7cr2AmcWv9KbYGdCC4GhJXq2eNyqYBCy/nGn3p7IVBB65NKa2FpQsueyzs4Bt687GTCXHu/wzLRtcvn46LKNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798072144;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=XEAzdSKhiNTq+cmdKmJRO+qZ7yMcO85K4iL4QOkHt/o=; 
 b=msN7T7n3cSFp1xbs9Gk9NtKfzfPOLUXz3fTRLFdOyp9RDd/DeEwomQiWcMSTiyhrWAAXabbAU2RtIu/NXfwmCorwL1RX2/kXYhHFMCmS64lFemgSITJM62OCJjExXAT1wVGvakKKkckFl9yoB/LrZEcyNliDgHgpkjG5BwpAiT0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=j31/BdkQt+yzOgmwj0sWNrbHmqxVBoAxZZFUAr1vev9zG08DKYrpYpNj1MMc6hRnNhZL3Wh6gOOYXZbvKjYAO+D7FF38LpF3ScJMmafRjAnVVcithZ9l3LtlCIozHP4ZenxgNlp1Uxz7NTLnSTp/K/3iklwac3gEXmnOc/SWbLc=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=XEAzdSKhiNTq+cmdKmJRO+qZ7yMcO85K4iL4QOkHt/o=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807214243958.55732240643101;
 Wed, 23 Dec 2026 16:29:02 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Wed, 23 Dec 2026 17:28:48 -0700
Subject: [PATCH 1/3] rust: drm: gem: add mmap() to DriverObject
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-b4-mmap_callback-v1-1-b20e6c9e5943@collabora.com>
References: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
In-Reply-To: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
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
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=991;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=xCUK3fqoPaWTXB/q0bE03K4/qzxb2KPJgby/o9LPdBk=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNk66d7GGvnfliSxzI6bm2iTKM0sWC+jftwuri+28H16a
 14/Q31HKQuDGBeDrJgiy1l7ox7xqvdGuvP/N8PMYWUCGcLAxSkAE2nmYfjF9IsrMSh58zLLlYmK
 LBvaLonZ9P0+PPm3gNHdfPP5/guyGf5wc/wRWSWnXOT3hO2M7Tz2zWIa4q/3HtsRu0p/iZYe/2N
 WAA==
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

Currently Rust DRM drivers have no GEM object mmap() hook.

Provide an associated function mmap() with a default implementation in the
DriverObject trait to allow drivers to create an mmap() hook.

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 rust/kernel/drm/gem/mod.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 00e38e10e58d..fc28b7de73ae 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -114,6 +114,11 @@ fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
 
     /// Close a handle to an existing object, associated with a File.
     fn close(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) {}
+
+    /// Called before a GEM object is mapped into userspace.
+    fn mmap(_obj: &DriverAllocImpl<Self>) -> Result {
+        Ok(())
+    }
 }
 
 /// Trait that represents a GEM object subtype

-- 
2.56.0

