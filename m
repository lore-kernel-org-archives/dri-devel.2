Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092CE606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFgl181s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 464C010E4DC;
	Mon, 14 Dec 2026 03:34:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 929F310E47C;
 Mon, 14 Dec 2026 03:34:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3023A41700;
 Mon, 14 Dec 2026 03:34:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797219277;
 b=iDeXUMXwVCsiHc/WPA/NUuVbjcezSzh5o0NVHVpuJvgZs5e+D+4Z+NcBQzHpwm374qAV
 0zLw0iPbC/ZsP85UijWJzlgeAFRCJ5kx1+4ACaThwhYHMpBC/t5SCsLLm1M8swAhjA8gQ
 RWrU4hNRu589pnP+XRGyQ4ISPIAdOlWPdB1DlRtZ70KOzACHriQbD3I0giSPlCPzHiFyr
 sjtVcMyUJFLZxigMYQ6klKPTLea1ihFp7gTre9EDHWLdEpJR3tR3OnyOplXdEo2Ah3lJJ
 FMwJ1kUXc6N75iBOkCJ82RSuhBr3kPkTpZXT35fK/80nJ6pPyaHmjoPWxasfKQMCNiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797219277;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=7/q7b5YpDBlN2xZIKI/+ennxscNj/z07v0Zm/eeXttE=;
 b=mAY3/jFqOxDCMRpBLsc9NGuCba7pqCZ4NzSKF3RUyTw93B3DgdC6qbC6XKtE1VcCzWon
 DdQJk+zW3sft2dV2gOR+dHnBvq9vaFlh251TQCMl6jDk6v1cmy0oTwQC33sv4N3Yu4bIm
 lOpmUt9RH4zbY6LMw5IeSvq/afL9hryVN40o5oHXgqk7Ac0WL5WGT7A8pqnDVXpy6hrs+
 G8RYvNciIYWl0j2w/1NWopfIv+eQKMmxsRR1lDaW0ZTX1g7J/hUKK81hTW6+Yg0Nce6gJ
 orBhI8Tj1bo4rN0pZKd6fU0jtxPCRWjqk9kzxjj0Cs2dBspaJdrBaJeo5CPJxZLNXSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7F83A1F01563;
 Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797219277;
 bh=7/q7b5YpDBlN2xZIKI/+ennxscNj/z07v0Zm/eeXttE=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=QFgl181suVfTT/dGLal4sCwHPlbaIfY3hc3xYOfC7qUGFnf2QlWbvYrLpN35OO9A/
 +tCPzjq5nD3umqf2551oN/xb5+wgksBjbB6IyEg8TW+mJbZyKqoapfKjMdaSMkyu++
 Ep/vo5wxNlizaSUURFIOPh/u9lAnnfg/9M/s5IXJcIQXCv0sQiTAvNKla6Ue+J6+gs
 EQP3ImWpR7rQ4L3n2h0Uh4KyzPrmYaK7GEjqg9kQzPUvVacdOs+QkJMm+ugSYHzQOX
 wuDhEuoIJPS6byiIwWr1ycvdHugRhWKX0CQm6DTnivHpdVas2bd0AEVb8mI3AgT4BE
 GpldqV3jnW5kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 10DF4538E7;
 Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH v3 0/2] drm/nouveau: don't wait for fences on bo moves always
Date: Mon, 14 Dec 2026 13:34:26 +1000
Message-Id: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNOw7CMAyA4atUnglq0rRQJu6BGPJwqAcalKQBV
 PXupN0YEONv2Z9niBgII5yqGQJmiuTHEs2uAjOo8YaMbGkQtei4qHs2+imjmpj27KkoMTxyZzq
 rjW5bKFePgI5em3i5lh4oJh/e24PM1+lvK3PGmZNdI1HWB27sOaAdVNobf4cVy+IPIAqA2glup
 O3L1hewLMsHJkXOwvAAAAA=
X-Change-ID: 20261209-nouveau-bo-wait-e81fc6dbcb55
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1039; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=g6cfwgltvH/YAtO3lune3/q3y5O4FQdWnnOf/vqrU9c=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrH2PGPKHp/5ChOythFa++76B0j5r6a2Rjxrhnz
 VbhFaWDwTOJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCax9jxgAKCRAMdPNZecSG
 vqgLEACFiYsH9j4VutCNZJh6u3adLvDKT6BJEMpeF8XJirVyxKmCZvgeAZOhdt5nXPE/fcf/d02
 ZCi2P9KWMyTrUci0h7M3vm1Jm4tr5R2LKL7tr96+PHfIXACgFp9L9eSxT3tE3FPdYJ2fDZRH5R2
 NiPiHPS1aUfit+gF2vdqfvr2Zza+EWif0W+p25qoMqmftJHb5dJXzCMUOh2Q3+JCz3YgiGjqQln
 4UjZmOLJkMJWbJElXInMsEYzhOHuLR7splTmV/fTuqYgHeL4A5Hk3zXPsB+rIofMhRPq/6NUNc1
 NqeO6OUMrza737x02x8vkCOpBH6niKu6cRTHP6jbjBPILqVpqFPBUPZzgCMiyDw9mLYNf/zpPve
 J8JWzFSDQOJ0YAzuH06p5PDPeQEApmoafY36P2cAlOfh3asLShTR396XOwRMdgsQK0HRCMTXiSz
 dbs3QOi+P/2wEPy1UueqIjoGjPJ+cc4Wv9RrwhP5nC6JBWoCHLexbdrOEqYPOW0WCqVQa/TaNzD
 7w3Wk1gycMlbBvmFpbF9qFmeUNMUhEhDIRthugqASef3BiZPuaREDn0RliNycY7zRZjN1fxa1Ta
 KLPaKDVpgHhe6r/sWP5DbZMSTGsOAx0wPc7+5U84hZevUXMH9JeyADH5T9zh00kRNbUAOpJ94Es
 x9TEkOTaIT5WODg==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko identified a bug in nv10->40 fence handling while reviewing
fixes for this.

Fix that and add the completed fix for not waiting for bo moves.

---
Changes in v3:
- fix the old fence tile paths (Sashiko)
- add back the wait for software copies (Sashiko)
- Link to v2: https://lore.kernel.org/r/20261209-nouveau-bo-wait-v2-1-ebf21c4d9026@redhat.com

Changes in v2:
- Handle sashiko review, and just ship sync for new bos
- Link to v1: https://lore.kernel.org/r/20261209-nouveau-bo-wait-v1-1-f4634e4071cd@redhat.com

---
Dave Airlie (2):
      drm/nouveau: fix fence handling in the pre-Tesla tiling code
      drm/nouveau: don't wait for buffer idle on every move

 drivers/gpu/drm/nouveau/nouveau_bo.c  | 46 +++++++++++++++++++++++++----------
 drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
 2 files changed, 34 insertions(+), 14 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-nouveau-bo-wait-e81fc6dbcb55

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


