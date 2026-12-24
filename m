Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D29D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AH9e8WRV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EB8610E1E7;
	Thu, 24 Dec 2026 00:29:11 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37DDC10E1E7
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 00:29:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798072142; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=KrLAcB8lD1new1Qcvg+90V4t07+pCJouxJ5mr4RoDn2phucKZCpWMMCLWLmgsyw76CVCaPxjneZkOSvpQ7razw0Je22WAo6r/XNzMEdigYI679+6GMV+1RdqVoGjQPKsSK5Bdx3diV+eQMyY24180HAMmqKrbGWGlhWaQYMEZiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798072142;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=6Yl9bodnNQW2VK0V5uBqcyl2p51y3vGRBiHAipnnjwY=; 
 b=LXWJ3p1cceUaIpIB8HEQB7J+dl026IN0O4QYaPZO5vxX8F8E5pewZlHzgxwe51X1uBvJQNjinlt1dagzUc+Cpmb1m9L6/BPLvtquHukA4SS+3hH31aUHTHtZLzkJSAPJZ+GLJCKDzCgMBOJaMcxWMeD3k+wH2L8ZwTl4a1r8eNk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=AH9e8WRV0qJrmiMQpD555TAP8e8tNgpu0azj2nAtLetzY7XVG9ptKBOD1pWxZdHHDN6cTHMscbveZ8P/nXq8G1OMlKttzViXiHiBiDXE0ebkPwPw7C3HraHeAMVK73K8i6aw1sQwpJs3i+YsqeMmTGkEoCbdpnvkrEBZ99VCQfA=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=6Yl9bodnNQW2VK0V5uBqcyl2p51y3vGRBiHAipnnjwY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807214104049.71807997119288;
 Wed, 23 Dec 2026 16:29:01 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: [PATCH 0/3] rust: drm: gem: add mmap() hook
Date: Wed, 23 Dec 2026 17:28:47 -0700
Message-Id: <20261223-b4-mmap_callback-v1-0-b20e6c9e5943@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3M3QpAQBBA4VfRXNuyQ8KrSJodg8lvuyUl725z+
 V2c80AQrxKgSR7wcmnQY4+waQI80z6J0SEaMMPSIubGFWbb6OyZ1tURL4ZHYotDXTmxELPTy6j
 3v2y79/0Aq65I+WIAAAA=
X-Change-ID: 20261223-b4-mmap_callback-cfac12d98be1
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=OvtVPcpu52mUnfWmf2doH+2klfuv7aLYrQ76bZETpRU=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNk66d5xvtvW+j+adl76+4kZKcp2V9gCtSxWSImu/X6O9
 0hxUUttRykLgxgXg6yYIstZe6Me8ar3Rrrz/zfDzGFlAhnCwMUpABPx9WBk+CJgdeeJM/PqjM74
 Cx9dm1u+/Tn174KkjEu6ReJBk32M1gx/ZThOX+MQvLbn1LGAhGWOKcutFnAvCmLsvFJpHZsdfXs
 mAwA=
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

Tyr needs an mmap() hook to prevent userspace from bypassing a buffer
object's DRM_PANTHOR_BO_NO_MMAP flag. So add support for an mmap
callback and hook.

This issue was identified by sashiko [1] while reviewing Tyr's ioctl
series [2].
[1] https://sashiko.dev/#/patchset/20261215-tyr-ioctls-v8-0-d37cfdea70e6%40linux.dev?part=6
[2] https://lore.kernel.org/rust-for-linux/20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
Deborah Brouwer (3):
      rust: drm: gem: add mmap() to DriverObject
      rust: drm: gem: shmem: add mmap_callback()
      drm/tyr: implement DriverObject mmap() function

 drivers/gpu/drm/tyr/gem.rs   | 11 ++++++++++-
 rust/kernel/drm/gem/mod.rs   |  5 +++++
 rust/kernel/drm/gem/shmem.rs | 24 +++++++++++++++++++++++-
 3 files changed, 38 insertions(+), 2 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261223-b4-mmap_callback-cfac12d98be1

Best regards,
-- 
Deborah Brouwer <deborah.brouwer@collabora.com>

