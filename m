Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2356606A681
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=ZAK0RWPQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TY5KeekU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E2051124E8;
	Thu,  3 Dec 2026 10:14:53 +0000 (UTC)
Received: from fhigh-a7-smtp.messagingengine.com
 (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18B611124B1
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:14:41 +0000 (UTC)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 703FD140017A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:14:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 05:14:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796292880;
 x=1796379280; bh=yBHfuxKkx5Y7rp7vtoqDS5SOXQFaZgaTo+PCdVjadNk=; b=
 ZAK0RWPQdijdLZEV+3y+ci0O71/xqPs+Hkox7CDpvCh37b91AqXdZ5F8IzGKj44c
 XVwCV6HDRNiemL1+u2rfgLPTEIqp2Eoxfz0tT8G9N62lPCMnniaAw7+5/QbXpySU
 otlGgc7MJO+HeD62mOoXf5gdUoU79C9bZsDTH+7YpzGYqhV8AxOU9k/bT2/lde2E
 W3VcK/2iuBQQ4a7zCJ9Dn+oh2Qy4NXYAl03wmksWAkiC2yEqYAJKbBvuAiptsA9v
 lys8LtBgvhToMxd2DLY8ViIrYuqsjDRef9fqUcja92XhONjRnpSGxYvjZt0HzWBo
 TOet+s4xB2krvvrJAausCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796292880; x=
 1796379280; bh=yBHfuxKkx5Y7rp7vtoqDS5SOXQFaZgaTo+PCdVjadNk=; b=T
 Y5KeekUfQTcccjIZa1oEA3rdadUyPbKBXHGt9M1JH2tzwrk6GlF78Mt5mdeCQQKP
 ZTydXIFdbaPc6tiK959TERL/romMciztps49+DMAxDmCUNECogq4gKUsRKvi1qBg
 5eJ3VXyX//cdhLPPoVVwy1j3nNuqp5HdhJArA2P0/hggkfxDzxvDH4BEUYZ7Jfx9
 RbBk5j4fg2C6gjr4XT/NPZc1Qk7V2imBiCkEtXoDks0Zw1EesonHGGV4u+sNZWEm
 dTNvzaAfdf0oy6IRyuzpgZE12fI76BzTdHbwPpgfDnnCeVhfnc3acoK9Vo5NeAwp
 mm245nB09Kgq2qDBNOYAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292880; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:B/WfwoRAICFsru8PgxnbECTNtymTWTUVpG5JnsQPQ2ZYaTm
 42ZMMvpc07PnxAjHhHaguQeOzEb+eojScpk7LUsYn+uPSOyV9Xgo+c/RIOZ3ftDG
 KWsXQchTepSKFWBncbVREe2rD5p049bJecrtfxgm2LI8kRrQRwtMzmUBOP//M/Lm
 zfJsdTAY5ixKmBPdBZiFBzLFicz9pHX+k0HhZLgr2Wsu5mCrmdmft7gi/hyzjens
 qdhYNcziR+EO/aH93WH2vm+XwUljDPNxOezgChRJY4CtUydhrw1QMIKEUWcWug2b
 9+hEGKNKbjRT7YKYdYPX92ks50XvlCWbelMKTPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:h8WZZUcdPVAIs1p1tuFO214Pxb4uAeLx9mf/qFQ+7UY=:UNvv4mFmqeoConFcSzqfs8PrWw9w4OOAZo/+7D3zmeA=;
X-ME-Sender: <xms:D0ERa949x9Pq176Yv5bXeBlWCdwKKgyQLdZwM4I8G2tEXWLDAsvHUA>
 <xme:D0ERa8Y05ANxE9JGXKnGTV9vcqxyOjFli5IbXCZCSgITUqir8LfypEW0jGFxjW1Qn
 TqR5__ar-XHbIa2xr-lKwRI4_pl7aAq2sZhc93iIJrOsdzIlySM6Cjv>
X-ME-Received: <xmr:D0ERa5C7K06oZUEqRxmW54m8G6dkCACLAUQUGNZIUXLJRpHmokuCUBjBfaKLWSDZ0yJJcDdlHkLVyzGaBNHcNxjgc4vgQEvuURPe2w>
X-ME-Proxy-Cause: dmFkZTGqetahGZgu3/88BaPvs/SGC+R5z95fu0pinfDpQxRoiATIrul+91DLxUzhmLBsnj
 X3xbPq7hFHKofU+H+/qn3tq7+Vif4TkQ5TEkVF3VmNny4hQJnmFjqIjP998Ev3gJv3Ks9Z
 a4+g1iHFvnYtg60AlnU2lj8z1N7zRrq+Bx48eHFXMcUXBzwVQrK7PXE/rXdzqePGzSTyjq
 l6Jts63Hk72NdWi1t/LrBdPL+iVsRPavU4RlVxGjLKa1NNEaPD0XMIuwzOFGSQhJlsHm/L
 Bfs2pnqidJO78+lLHYStpx8/Evg1sEa3pFMmxB2hydosmY5s9yg6FtwxYDnTOV08y+zmEU
 IDk5DAA9rWFFoE8PX0/y+WcPRD/XH+V5BLC8l09UGlxALuHdLGemWqr8vaJBzF7AExpKjv
 mmQRvZi2iKnSu+BX1b0WL/FPhjfpZXAW0tD2Ken3h+DvghNGM3WqrF5wp1hGRe1aTZAxcC
 1wMq37WIW6Zn7Ao+Hxk1wca8CbRO8xFtPp/s32+IQaWj0zOvD6FTQTqeHXUzmNxZoNINaf
 Q7VIukMfKWjJgFFltGb6b1fRtpkqEeIs+g0LuVFI1P/PNKBUvCil0J2uVQNQoReDE29mYJ
 fQQ8LUP6G68nwPFpqgbw7MfwRcLuwKNdVVKVXM37kXgIB23iurnFbzkufN1g
X-ME-Proxy: <xmx:D0ERa1rm0_8-FzTfHjEzuUA8ip9MHHlZ67BaoQcw_WhTR_GS5i-dmw>
 <xmx:D0ERa_JHHW2KBOaBUj4Cl3SPUDI9prK3kUjGKv1TZcy9-l6VahwktA>
 <xmx:D0ERa4Qk13zBYa3wkD7NmSAzBgRBpc7i9mxtb1RJKyTHX3GBUD6_jQ>
 <xmx:D0ERa-8tyuPoVrHCZdIcxYdcJtDD_FV-nKPYvYbdsstxSWCVRUi2bQ>
 <xmx:EEERa_2rbq7WmJrXqTqw0I2jaj9adO7lFgQna__Jqssam186YPeW-q1F>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:14:39 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 03 Dec 2026 11:14:09 +0100
Subject: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 Janne Grunau <j@jannau.net>, stable+noautosel@kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1373; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=UNvv4mFmqeoConFcSzqfs8PrWw9w4OOAZo/+7D3zmeA=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmxBR0bmDQ0JZ7dea53fceDimS+Md/Tzu8z/Jy9ZZ7FB6
 6eiTNTKjlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABOJ/sbwP/l+Zrns8mT95q2e
 RbP2yj69MZm1eE4Rz57pkkyFeod2BjP8d7bWujPvuZiA346Ap2KZMT80TEtE+HMbbZarlB4tFlz
 LAAA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GEM shmem objects imported through gem_prime_import_sg_table wrapping
drm_gem_shmem_prime_import_sg_table() do not own their SG table.
SGTableMap::drop() must not free it since it will be freed on exporter
side once the DMAbuf is not used anymore.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_table()")
Cc: stable+noautosel@kernel.org # no in-tree users
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 rust/kernel/drm/gem/shmem.rs | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index d6977673e21a..d935384f5c1e 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -611,9 +611,13 @@ impl<T: DriverObject> Drop for SGTableMap<T> {
     fn drop(&mut self) {
         // SAFETY: `obj` is always valid via our type invariants
         let obj = unsafe { self.obj.as_ref() };
+        if obj.is_imported() {
+            return;
+        }
         let _lock = DmaResvGuard::new(obj);
 
         // SAFETY: We acquired the lock needed for calling this function above
+        // and the GEM object is not imported.
         unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_shmem()) };
     }
 }

-- 
2.56.1

