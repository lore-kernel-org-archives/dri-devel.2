Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54614606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+XCo0Yu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C31C10E6C8;
	Thu, 17 Dec 2026 04:36:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B464410E8C1;
 Thu, 17 Dec 2026 04:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6D66341209;
 Thu, 17 Dec 2026 04:36:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797482197;
 b=WTHJ1zUuXLyhSS7WZwUrzMngJtfpsbhqQWs+K/1sjxxX0ZgqOt549vu3t5wuuqv4Vnds
 NRs4ar+d3m6cZO3bkf8kEAJMOWNO3dj6i7RJouTzwAPCDbX5QtsARO+AolnUGB4MWO/d6
 KF+ydPHwwMX0gYcPg3fzYgonEgUaaMePzey10Rna6XNm1Ayvla1QW/CSjbztrjQ3Ml++2
 wz5Jih0j7G1fsSyRHzJykubG/PppYzS5q2nHq24Otzztft2cvSV4dSJNLZvJhSlzAz61S
 v/XFAlhnmmHXpw4xLBMX7eYys4s/2zusyyQH4zf8DEZbhO92UvKq6n9czTQsim5AdDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797482197;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=hJI6aKeqieVjonXUWtNRJxYkpeidG4SjpJap0e/jiYw=;
 b=2C0W7ElPku/0M+aDWEVyqkDkDMfvYj2M/q4emA7fa2j5pZrOU9dCLIXbgwRqDwolljQT
 H7hR5NvH1LpxdH7tmM0/nQuJ4JXuaRF59WoFJ8NtyK5B5GRvKkF0TgUSRzup6ztVBbsZp
 KUFEEmM1hsZDh1bCD+0NH5a11K1twkfqrOdbfWhjKmkIzpFvSib5tp+UK+09H8gryzh27
 B7hSdPC70yMwaD3G4eYPQiNBAD40B52nZAtqi5+rRBq89dNZH9mS3SljO8KWDHSUHUnYB
 EEWY8J8MKEXh5yO0ehM2RAYczT/swVkES0WnlEarcmFQh+6kshFGwz5EM74p//fyWeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C2BA01F00936;
 Thu, 17 Dec 2026 04:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797482197;
 bh=hJI6aKeqieVjonXUWtNRJxYkpeidG4SjpJap0e/jiYw=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Y+XCo0YuwEyZplu1Qyd9HY0hnSHrnIAhn7iJTgjOKxarGf0aIIH0po8MuPJoSJfYU
 iK1TcFamt2EF6kuS00Daz3xSyVDWHh1SueD5tjSPEnXKZLlBxIumqmgwaP5SXqGKU+
 eIya2AYYxmjsGmQmeQgBaXSmg3hQgFiFdHdOAOjYWc6yHPEDcpOzVXC6ej8kls7G17
 So2h2M1TmDCv+whMQ7V1mjm3ciBI/izOwFt/ThHxtSDBfEMd61CjjSwsOOE7P4Ynpp
 mqiKvx60P2Te+5e0SSmCzvJQYJ0tzJquv/2FJcwhjlIvDmjYrmahWE8fKrEpGALw1I
 ihiYu1xZpsjSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 24D8354A4C;
 Thu, 17 Dec 2026 04:36:36 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH v5 0/2] drm/nouveau: don't wait for fences on bo moves always
Date: Thu, 17 Dec 2026 14:36:26 +1000
Message-Id: <20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNS47CMAyA4augrDFKnLRpWXEPNIs8HJoFDUpLZ
 kaodyewAlWI5W/Zn29sohxpYvvNjWUqcYpprNFsN8wNZjwRRF+bIcdWIO9hTNdC5go2wa+JM1A
 ngmu9dbZpWL26ZArx7ykef2oPcZpT/n8+KOIx/WwVAQKCaqUixbVw/pDJD2beuXRmD6zgFwArQ
 DagcMr3dWsFyBdAqDUggYPsqbN9FzhqXAHqFdBrQFVAt1r5BqXkxr4By7LcAeexmJdyAQAA
X-Change-ID: 20261209-nouveau-bo-wait-e81fc6dbcb55
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>, "Thomas H.P. Andersen" <phomes@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1445; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=p045jCnmwVSms9sXeRKGHBW5VaArmFaPHXSKcK4UAm4=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrI2bMb6aLRmxOoPpwklqCCjCgn1HYqSdyq8waX
 mRyaEV6242JAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayNmzAAKCRAMdPNZecSG
 vsYFEACgXu0L7kBWVwCxTubobSQcW6zU8OIxnQsmVixzxfNGuvNZM/l4r8CJXQH8UTCHO+XC6LJ
 aDKeEDLt33sicsEPS60T667VH6zHfCvo2za7tXQBAJlb3mPgTKtpKmECN3g0pC+z0XisJ2uZbJm
 GE2IFzgHf0bB+94QFimC9hDtK70oYF/wKZV9DHZ4SRP/+wht4meeyppp+AIe182mXo6cdB2p3Gp
 6Sal7fcUx88qH0oO4CJVILrsnA0Q7QqiH6mFgxnVZ/fpRX8BT0ygBA8OvDI0sOMFNoe9r/CVqTE
 THavlpqKUubXLAgL1drfVe/DLwg3DmMq94ykVHCElmFn3N3SVh3hJaTRdq9eBrXR7xJFl0moZNg
 3oE5ELmC3zyJbuvqkQCKL57iG4PpYZSrUXrZRXpz+IpxT9PkyGKoYJI+Rufh4+O5hqFDSAa9E/v
 XHCCh7d3TEwqcMWSJ5itPORJd0onVR4ff9D1swCQNy0NUK6+6vQrZ5DW0LQ63VWW75toaQz8reA
 TOFzR3gg9nyrIopDyQzY0g9uVDQU8cuVkxf6Mw3fNUkNPQ4OO3bVPIcX9qzwx0jhi8v0PFz8SCH
 ZXoCdgwen3G6RE6A9AREQmZKDkoQOFvjrGsoqeyqPz8dD+4WPwxPdMSlhrrJGvBiKvFyYVJFoPC
 hgpSFlc5tpEGYEA==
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
fixes for this. That and Moham review identified even more problems.

Fix those and add the completed fix for not waiting for bo moves.

---
Changes in v5:
- rework fence ordering to avoid possible legacy fence hang (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com

Changes in v4:
- fix the old fence paths even more (Sashiko + Moham)
- Link to v3: https://lore.kernel.org/r/20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com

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

 drivers/gpu/drm/nouveau/nouveau_bo.c  | 98 +++++++++++++++++++++--------------
 drivers/gpu/drm/nouveau/nouveau_drv.h |  2 +-
 2 files changed, 61 insertions(+), 39 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-nouveau-bo-wait-e81fc6dbcb55

Best regards,
-- 
Dave Airlie <airlied@redhat.com>


