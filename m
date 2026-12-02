Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A980606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sM1J6ggU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F9F510FF74;
	Wed,  2 Dec 2026 08:54:17 +0000 (UTC)
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com
 [209.85.167.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 545E710E40A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:54:11 +0000 (UTC)
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-5c15ccd7fb5so8216271e87.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 00:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796201649; x=1796806449; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
 b=sM1J6ggUaTSAKKzFqVi8HsTSetla3+mlR1/ZcmDEZCJbyhU5Oj+ScgYqPbhWNMRPeS
 0OSzcE7cJDCaHOEYuhkNQP/vbTZ+J0NP3ybWluWPd95ZrRSFg9qWSsVxt/oYWILSEr+/
 cGnYrICb2nxYIZNiG8DWsWkfVlsn524OOqv1nglimWcsL/ZJ+vizr15iauD4mQQ9/Miz
 fxsRtME1vtETZwlAkNyqAP9s8C7QQknMxDSHk+CAr+TVNbAO5NT6qzaDXUBgwU0dujNK
 Z3339xFoAch+vRCqDwhlZhzwQpeqVl2BBRlRS45jvPvlq17ePxkWoWDHQafjtFS8ESs3
 ifoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201649; x=1796806449;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
 b=qJNLbjyWLPmiNRpQN3Mfooi0INhXzAQ1yY/xq5eobkzaNqa6TGhB2lsFA/PJxRBvfj
 lREfbfnT5sI0CmLtF+NyWswCeorXwAq7TiClzsr73/hury7wKzTtHxj5iwqXXD9MWNNL
 iOmETzOEQLCZuGjnyj0Ia5SNVKqFq9LIli6RaIvjZUallUmXeIrQ7TEleZfrhUjXKFtc
 0ATPM449Sj3WAeoTTamnkekyBk7BlWo6kXTq50134NpFNU88qfpaJPkm+VJZxE37dnxh
 zvXESbZh2snH/E86I+4pcUlCjHGZJoRUrQRyXfCM/gLy0Iaui/nc5urw6yeOYqqTZs3j
 wtzg==
X-Gm-Message-State: APuU4Z8oG5aPnAwURd2Mtn0TdsgC3pZ+QWVgmB9u7eMhiyjV/bmQQ2BG
 zqDYfji9y3ldhDzRmEgGapmnR7PGpl13uf5vathLICPTn00PBga+hVtT
X-Gm-Gg: AZFdTZcqoUx93dj8ibPvaKf5zQc1wMEWieTPu2lHdnx6a6bG5oetGxA9EkSQfSHyr44
 7ispZj4vsDhIcQGb9+PGhoTxEBVwsQhujrupG9Qn4C7VPNXopNglsWMWahqOkYEbnap+bnVS1bC
 FN23ZUFFk6aZxWtPnpapDWQeXJyRj5V7FyM2BE1gjADbQWUlZDqNKYv6zCjsSG8wt0H6kqReKHU
 HPTlbpuXc1c2BIN3ZLYLUqhlwyqNodhlwC5+wF/QPsFAglQq8RRVlO/QDcigCm8sVPAMOte+qGk
 qFZEpQdHqv2lndZFK7cEMLX0RNL1Sdvzn/YxAQIlBLIQDsxnd5IjDNDAglC6gbfzKsFcpXfB5Aa
 0tS0Q6EPyUuEyG8m+Hy7Nbepr2QprM+68wrg+TUo0uaXJDWHQaY8xTsoZ1TFgP/i0RFVD0rCjcD
 fHWut7TM1P+edW5ABdvzLDTyToQWowcuJkT+kImeVT+R5bjX7JvYBxBoBpr+KKpACECyZUoQc1G
 ofesTCTcQqQe8zWFGWJAkgD204UyTDp5++LQ7nIwl8JNyoDi6mb3bWjG/+M/iO8EIxyhYnGr7SI
 A5iQ9Ffn0xRZEEnC7PMKEbQO+7RWbK6qQ1Jz
X-Received: by 2002:ac2:4c4d:0:b0:5c1:4cb1:f5b with SMTP id
 2adb3069b0e04-5c1bc66329emr13820730e87.1.1796201649107; 
 Wed, 02 Dec 2026 00:54:09 -0800 (PST)
Received: from archlinux ([194.28.181.64]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff6e32sm9476821e87.17.2026.12.02.00.54.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:54:08 -0800 (PST)
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
To: rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org,
 Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
Date: Wed,  2 Dec 2026 10:53:52 +0200
Message-ID: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tlv::get_bytes() returns EINVAL when a tag is present but its
value is empty, with a TODO to use ENODATA once available.

ENODATA is now defined in rust/kernel/error.rs, so return it instead
and update the doc comment accordingly.

Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
Based on next-20261118. Build-tested on x86_64 with CONFIG_RUST=y and
CONFIG_NOVA_CORE=y; not tested at runtime.

 drivers/gpu/nova-core/firmware/tlv.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 7b879f13a..cb58b1ede 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -200,13 +200,13 @@ fn iter(&self) -> TlvIter<'_, 'a> {
 
     /// Return a slice of bytes.
     ///
-    /// Returns `EINVAL` if the value is empty.
+    /// Returns `ENODATA` if the value is empty.
     pub(crate) fn get_bytes(&self, tag: &[u8; 4]) -> Result<&'a [u8]> {
         let tlv = self.find(tag)?;
 
         // Treat empty value as an error, to avoid trying to parse nothing.
         if tlv.value.is_empty() {
-            return Err(EINVAL); // TODO: Use ENODATA once available.
+            return Err(ENODATA);
         }
 
         Ok(tlv.value)
-- 
2.56.1

