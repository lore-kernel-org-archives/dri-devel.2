Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0E4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=Q0LqvQAi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mx3DCtBm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E950210EA50;
	Wed, 30 Dec 2026 10:09:06 +0000 (UTC)
X-Greylist: delayed 527 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 07:26:36 UTC
Received: from fhigh-b7-smtp.messagingengine.com
 (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3E0E10E00D
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 07:26:36 +0000 (UTC)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfhigh.stl.internal (Postfix) with ESMTP id BCE1A7A0101
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:17:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-09.internal (MEProxy); Wed, 30 Dec 2026 02:17:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm3; t=1798615067; x=1798701467; bh=1ss1daP4NDJiYtUwgGqfJ
 yY+gSFy8SLmjGIkWZvYgZA=; b=Q0LqvQAiGJFPPmv3ztoV7+WPDfNRUObjWv/tt
 KFeYqZx95VlhPAVOd8k1x+qZM3z6395fJaPju4a1RB4X9HcCetwhK2T7OIGnGw4q
 UIQttMpt65odDk0bhybFkvjgPtpC2oOPp/aSSfSPFCzS5nqNzl2P/J4r9MH8nzQS
 oydnAvvSq795qobtsuhHMTUQDu6Bo7cwpIDgFwPKDY9rwB4lP5+6lwyYAMCnQZBi
 veQ5RS1OLOVYgiDsdA4iqLdav5nfO7zoUFhg+ZXvAriOdzy5K/wmAZIef/CQxkF+
 np6dQBjWRMbRiR27oakqiXsGMoWnG5UyHgreP1z5ui3G+ecDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1798615067; x=1798701467; bh=1ss1daP4NDJiYtUwgGqfJyY+gSFy8SLmjGI
 kWZvYgZA=; b=mx3DCtBmwuQteiwV2KNHID2M/5QmE6194TLOoAY+1OejBHame5z
 ES7XsGRZAMmQ6ikM67wEwBSE+A4IFs9LXuZA5ZVulPalejULNY6xgEYRIzx6+L/H
 I1baehLKfzE1/cDjtursX7f/kVjFFDGA/vMc506p2W1+pAaJwCKc5c7sklkCdNFb
 lnoKk4COSibF7VUuXDxlTXNGcavw0rQOhhmuV/esknd1uI/Wk3oiTXBG5wAJyDWw
 yakgYuwB5CYIp8eA7L2VxqyusPUSaYGBo0ETh8HzEovXDyVoroyXYMucIjvRq4PY
 +GICiZ21d9a3lAsD9/9Q/kLGezGmVTml/8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798615067; d=flapping.org;
 mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:PGQ4/ho7nEN1bx7MHOMt5KiR6vGSmcexHYds9qeDjQHXTQM
 Q6IA0efleSuuLFIHqnnxrTBlWQIa/3yhG/InShm0VXDHzZLpiVnMfMez0IMboi1l
 mBtll6tIM/84k6+U4C7ppa82OPxfu9nlxItLVN78NfuJCZvjWwQAxX6Tehrdyif/
 D0L5mKy8QBrXVpCjs8aeyQ0YkQ6c9ktEKHZRKmkBTV1QdhTA5bPWns23XT4OYV7e
 ZGPgO6FuO9M5oKxjRPVUISMECdbSHuO6wyL5a0y4qAIUdENzUeLbBP3iTo4gcA4X
 EUwNX83JL1uNIpvMN3SI1MgtN6IbTgI9nQ8tJUg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:VyNx/14APZsRw6T1Y2WrixCehx2cSoVCdXxA6F/qN14=:aRG8qmJtNQMwle+8WMuvDKP2JBbZzCbqma2PJrvyXKw=;
X-ME-Sender: <xms:GrA0a59HmR2ySefR-dVgzPV5kiBniN9wR_Ec52qSAV2u7uqW_dJ6Pg>
 <xme:GrA0axoY59QpOh-v8tswIuD5HYxsD9nbQ1W88O8Ti2WmzK0mUGEO960vIdVrfdw8_
 amNoeb51xYiNTA0np2YVVS3T01E3O3-6h2hdfWdZzzbek8EPWWFzgpV>
X-ME-Received: <xmr:GrA0a7lV-w0SCxsw7A83rKsBv2NpQRrPjwO-j5YpJ1AnFA0DR-7vF_tzq3A6pZPPgzIbk1DmT5hNh28T7lZ4vQ3fjn7hQrxv>
X-ME-Proxy-Cause: dmFkZTETWyvGzYHEC5bnApE9PDG0ulGeaYjNLzovcLbMepCynZ7hNNjdttQwa86SQ81nXV
 Ht4DyF4k5kfHQRrHpK4QkMoPXHt+DZQ14gybi/jMOgliUMN2y5LMIlcBFPGbT41Cz79ESC
 CM7qwq3Nta0KjnagydQ5IMRM8ewxz1S7VByOxHR2t20oV05UjTNhfpIxRkD5FAxzg//jEX
 YCvuaTLjuxToABZgbxOz5HcoCD2iKJumHklNuYgQaPSDWN8sGoJGpZjtGskmROTlVYrCRC
 X413yggs2b4fzKD5GEnelspSgb2UyKm3SaaeQwUodXddAq/FWOyrcRXLoOLoNHwT4OqRqU
 iucZFjoeYYUPKPnv8ZqtaycTLxM8broqKpwtz48lupMianVMkOzzVSpnnLO+7grPXfq+dP
 RQEo9gMXtukItOQp9inrUmGy1F+1/YBDvwbSdZXZfnyrx8lAQZF4HpiNn9lO+9/PPoAZnm
 EueMYh5eQyVYkvsgPvF+0DJJeLo2SMEX4T4q/S1py9ivQ1nnx3MLcKfAcaNYpx0l5pYmVs
 LC4CwHQlh8VaQr6R35bW+5s3kAjOqwOClEhE07jPZhQXF7mP32BRTc+6xAD236DHrGwZZS
 pYqsyqtcbrtMHIqw8RfrDKd77bXJ9/MkszEAhaUIqQGyCjKgts3vkpJnOeUg
X-ME-Proxy: <xmx:GrA0a1a_OU2GWIhZ52BAi-ayHNqS70s3dDVGqkDY6vDZNHgpF0jS1Q>
 <xmx:GrA0azUZqc-Kuc1B3m8bRj2JOPW58ZUUTV_bZbEho2TC7Bom1cMhVw>
 <xmx:GrA0a9CrcDzovSUYup0WN9bqTF26ruYgsY_7Lx8ujKEz0DEW0eiRHQ>
 <xmx:GrA0a6w_zN57nRyDGMYq6zGfumn1_d5A4hTmKFsNScgDPdhr7nnD3g>
 <xmx:G7A0a10_k4GvsrKLQsJR1D3dPsK7bA9fQlPNML_utJRaSQTCqqO8cPq3>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 02:17:41 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: airlied@gmail.com, aliceryhl@google.com, dakr@kernel.org, ojeda@kernel.org,
 simona@ffwll.ch
Cc: a.hindborg@kernel.org, acourbot@nvidia.com, bjorn3_gh@protonmail.com,
 boqun@kernel.org, daniel.almeida@collabora.com,
 dri-devel@lists.freedesktop.org, gary@garyguo.net, lossin@kernel.org,
 lyude.paul@maintainer.cc, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH] rust: drm: gem: shmem: fix function name in vmap SAFETY
 comment
Date: Wed, 30 Dec 2026 16:16:46 +0900
Message-ID: <20261230071646.460677-1-tomo@flapping.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

make_vmap() calls drm_gem_shmem_vmap_locked() with the DMA reservation
lock held, but the SAFETY comment says drm_gem_shmem_vmap(). That is a
different function, which takes the lock itself and must not be called
with the lock held.

Use the correct function name in the comment.

Fixes: d055768429b3 ("rust: drm: gem: shmem: Add vmap functions")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/drm/gem/shmem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 2a07990ef366..2524554107aa 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -196,7 +196,7 @@ fn make_vmap<'a, R, const SIZE: usize>(&'a self) -> Result<VMap<T, R, SIZE>>
         let mut map: MaybeUninit<bindings::iosys_map> = MaybeUninit::uninit();
         let guard = DmaResvGuard::new(self);
 
-        // SAFETY: `drm_gem_shmem_vmap()` can be called with the DMA reservation lock held.
+        // SAFETY: `drm_gem_shmem_vmap_locked()` can be called with the DMA reservation lock held.
         to_result(unsafe {
             bindings::drm_gem_shmem_vmap_locked(self.as_raw_shmem(), map.as_mut_ptr())
         })?;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

