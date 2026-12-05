Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6177B606A337
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=sB5L9EJN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xfOH3e0k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBEBB10E786;
	Sat,  5 Dec 2026 13:17:49 +0000 (UTC)
Received: from fhigh-b7-smtp.messagingengine.com
 (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0DBF10E5F0
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:17:35 +0000 (UTC)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 4CDF47A0150
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:17:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 08:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796476654;
 x=1796563054; bh=Jwa1poKcGtCyrtCXdt2dTlOFfQnXYIYTzLDJ8OCHbW4=; b=
 sB5L9EJNjmgARTZpIVVerdOJDLJLk5QwXeIAZEvIMR7Z2IV/aP1l02vSut6/H8Ds
 6z7ynorTj+Ha7URNNdO53wxlf7q6KYPukxi7tmykahpy0317dmfHxtL2KUYPDzN2
 7OfyWKqDCeLFbOuffTXaVTzgXTHq4uEn4RY/ENiC+c4goTy4SEIsDi0wU7zimgrV
 AVGjI4Hqd0r22v2dbRRvXfcTNTjCzWle0d+nTLcCQAWtMKl7BwizWGa08S01njQK
 H7bHUL5CjwFzYDXh056AdrGuDujyiNnTO8uHlXYZVJnFwHon0MI3rXgRxz6dtUQ5
 izhs9INGKh8NpCMAgVBtHQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796476654; x=
 1796563054; bh=Jwa1poKcGtCyrtCXdt2dTlOFfQnXYIYTzLDJ8OCHbW4=; b=x
 fOH3e0kNPogJWAIKOmA+/z6a4S5tAV3B4dfwJ53GBwMilFc44BZhi8wfEbNi4O4Z
 j5iTE8a6K6o3UL7vZyr7RwvDBxNxBUnqwvUynJBiX5SX1pEyd13mjEk0piIEjScG
 dTPQFGixv8lntYp9glOchRgRs7rAUXEELT4aMyex7Z2GZQnNuv6Kpbz+fOFszPwT
 DEfBchqMbBC6ZfR6XrELJAhq0Pzx1B6LuyxHiIL5A+66kjO5ES2ssB5t+Y9umI5+
 EpwWvcSFaFDyQ81on5bNno02jbwo+XOX35X2i1L3OT8U0SHssnylqX1vA8xXiFP+
 2zN0xAP8Xd8SyY0whr4yg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476654; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:ZXAJKR4NyNfGdcSg9WfA9j3XH7kfnkqdavCCvl9e5X2Gm5N
 1apmcd3XuEF95NuuM/S0nN1pDx/81CQLUErabu5vWH6K56WwvxZOGbFC95wC3siA
 dRyzrtTxsuuU5RgZ8vlEAM4t16vXEM5BoJchINBvpmFafKd9qQFfrqymzBuMJVU5
 v9hLCCNEXw/AV99Q4zbTASsmN6ksz7klIpktyLCZ2qJEQR3emyVPdAKSaCxnhGso
 ReV9aQkDEgiJGqO01RwSudFiLkQdtDvcq7EsUuy57uyb6hGNzxEBsEIMQCAg0xQe
 Yu415wMKCbdfxBlsiTpfGyRdG/gKoOzXRdNChHQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:L7OBGrOUVXfKhENSdn2+hSuBwWOx69MAulUKH8uoLW0=:SDTLpKWzkkBIoX0jM8+89mozLTqWxNLkDREhIkKaIXc=;
X-ME-Sender: <xms:7Q4UaxT9-IffCL29iVXLfJjef5E1M7mQmpnSetTrGptaxJkQbmE5BQ>
 <xme:7Q4Ua4Rpo27HvookfLR92B6ewQtcrbLpuBvZoVS8EZSZZdW5Ka-x3GCCsxIDrHALe
 lZ7qF_S-1bcD5GKqeoZbwDQlBZ44cw5F3LvonG8HaR_JHLeQxR3_GY>
X-ME-Received: <xmr:7Q4Uay6bhbTPvVaMrJ36wuSz-2jpFbeWjkJfXngqvjFjgQmyUiBCyNtp7GWcw-Fn7uYhPnybaXvXllDUtjqJ4Ez021LaD3LZ5iTTfg>
X-ME-Proxy-Cause: dmFkZTEkpyEguLH2Wbna0yF3qqO1TOyBGCdvGjEm5S/2yx2BPCWTBrjmFNv2ZoG+ML2IO7
 7TpFDAP9c+xpsMBOND5NM4kuzoqsUtjxObTaZ8OXCRNLOcB/dmX0FMV6NURuHWUCiDSrE4
 8JMpmQIV9ZlfLf3bs8j3KDoR5bpNNhg249P9WXC8H1fwhKASheLK+NFmhnVQ31FAQekdAg
 4QzKDXtMAsZpTpvm2m3qCpL9FNRCfM2UWdkQCjYmO+3tv11m7nm69sGkmBoHpmkUvsRkzz
 iGYYF1me9Fsn1+BtanJgKC7uSuV47PQN8eOlAZnUIavrECURwGaajJeN6bzIXdT29gG6Sm
 ttE2z0kKBw1/IynCh54uIFiwOLvZJaeo2/xptxPpoTiVMgbASZb12NejP9s23EqKS1j73b
 4pf4/4Jbzlx1cobWRdsZUHECOxNLSEn7Idz+KCF3HVqGrrIwLTnn8dLIrfGbQf/13KNoJz
 +ftQWESZPrifkoUcWllkCwolxeE/LZiW+2kOhh7W4Ybkm+nIR+aXKRXUXkdatsGKsrtN5L
 T4dd6LhWaNPv5qkOivY6J8kKP4C0gBRqajuojficvIM9yZYr2OI+QWPzaJ9z71Kf3xLiu4
 /OnkBvTvWTBR3QIO0oOZZllfjZKAKNcJF4UrJWGJeuzR7OvZ66274+RpdPVQ
X-ME-Proxy: <xmx:7Q4Ua2ROJ3fnCxNx9A_kMuP0j0-PTl2WMY35IzJlcbFsqjp_PFfyqw>
 <xmx:7Q4Ua9C5M6TzueuCdNVnIjVBLW7TkWeEA_Wzvm_g_K_Y56hTdA9EuA>
 <xmx:7Q4Ua5K4VlxTqghQu39Aqcsv1B3Whxr5IkTdftuTPYJ4iTha5ZN9RA>
 <xmx:7Q4Ua_9TkMzTqd5s8PlLl7trXghKydaTQgotH7PppFYfzgReYMa2mA>
 <xmx:7g4Ua2ND2kNbjWWehN3nZrNggvYMO6vcgRSlhObNDZZHn9Psq41h3r3D>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:17:32 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sat, 05 Dec 2026 14:17:06 +0100
Subject: [PATCH v4 1/5] rust: drm: gem: shmem: Do not use
 drm_gem_shmem_dumb_create()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-1-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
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
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1666; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=SDTLpKWzkkBIoX0jM8+89mozLTqWxNLkDREhIkKaIXc=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvgf9UTYKiv4aYgn39/+f12LKfzCGOXdHTOSOr/N0F
 MMzLtt2lLIwiHExyIopsiRpv+xgWF2jGFP7IAxmDisTyBAGLk4BmEj6U0aGp5aX2Zx+L9u1ur9o
 x8yoykOzVTbM4PW2mbZE+Ud6OOeLgwz/zPtYfzVkf7/T/7aT+cx3s31B34teZJ0w/XyB+W/L4UV
 JHAA=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The existing gem::shmem using Rust GPU drivers (Ashi and Tyr) are render
only devices which should not set the dumb_create callback. When a
driver with KMS functionality is added it probably will not be able to use
drm_gem_shmem_dumb_create().
The Rust gem::shmem::Object<T> wrapper should be allocated and destroyed
from Rust code. DRM drivers have a `gem_create_object` callback which
could be used to allocate objects from Rust. The C code will "destroy"
objects with `kfree(object)` on error paths which is unsound if the Rust
object's DriverObject contains fields with a non-trivial `Drop`
implementation.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Cc: stable@vger.kernel.org
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 rust/kernel/drm/gem/shmem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 2a07990ef366..901960d71673 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -389,7 +389,7 @@ impl<T: DriverObject> driver::AllocImpl for Object<T> {
         prime_fd_to_handle: None,
         gem_prime_import: None,
         gem_prime_import_sg_table: Some(bindings::drm_gem_shmem_prime_import_sg_table),
-        dumb_create: Some(bindings::drm_gem_shmem_dumb_create),
+        dumb_create: None,
         dumb_map_offset: None,
     };
 }

-- 
2.56.1

