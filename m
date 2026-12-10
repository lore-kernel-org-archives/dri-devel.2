Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0F6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fqPNBjdc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63227112EA1;
	Thu, 10 Dec 2026 20:40:55 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D3DA10E91E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 20:40:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796935240; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Tuc07dXmXID/9nT4RIKiz8kNUEHNZ7eLREPekLY6vnC9eP7wrYFpPrmFDdpnwDx1SKb/V5ktyosfNkVkYMJey3zdA5lCyWTHZKBP7fdlS1wmCgWHjddYsDvjRlP83dKEtb2hzYNPpGTKeXnIJHpSxcFqTCHQaDlPQQ1mMBxl+Rc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796935240;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=LAsfte6LI1+WeJIvpd86oG3NdscywzOD5YfhfhULcmI=; 
 b=lmKLhGnXQ1Fb9V2jDfOrSpCd9uoBGxghIWnIukbRmUh+1SRwJqHUHTOXH6T5xkQQBiFVUFI5YhjqcZ3QGGL+R3NYYwPfy8qZtK6CLy9ZBJs/skRR3uyJ1nSn9mTC9l7o5vjNQ1byUV9xbeP/v8EaduoLzfPKRJYFjYjgoEFjRcY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=fqPNBjdc00XSW4KiHSWCn/aKhQki3PEeI0CbSOkNs9tff6QxXiX3IxYvOhVed0yEyHP9tEBiqCcSSZ6eBw5/MzqdullBG4++hSbcGqs2VgYw+WzcDl5xMUWgoah+bpfQmC5waF88ycZREn2AO1tCga2V7qjG+N7noDubf2vvo80=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=LAsfte6LI1+WeJIvpd86oG3NdscywzOD5YfhfhULcmI=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796935238199265.03625195870814; 
 Thu, 10 Dec 2026 12:40:38 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: [PATCH v3 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
Date: Thu, 10 Dec 2026 13:40:33 -0700
Message-Id: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNSwrCMBSF4a2UjI00r5Y6ch8icvPSYNtoUoNSu
 nfTOlAUh/+B+90RRROciWhTjCiY5KLzfQ62KpA6QX802OnciJa0IrTkWHLcQTgfLLjWaGwlsQw
 kkU0tUT66BGPdfQF3+1cHc71ld3iPJxcHHx7L00Tm9a+fCC4xa0BoBZUWDd8q37YgfYC18h2au
 UQ/ifqHoJmwtuKaayBCsG9imqYnzEGtiQgBAAA=
X-Change-ID: 20261204-b4-mark_failed-fb1f3ab1b97b
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 Daniel Almeida <daniel.almeida@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, Alvin Sun <alvin.sun@linux.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1315;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=iBOIC/EB8ptN1kvgcZxq5gyBoD3t+a7nlaT0YD6UdH8=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNnSfK6PDDOaZ7M9TTz1yu18o/c+pj/qSzk3SYq7FVrW7
 3qpciWxo5SFQYyLQVZMkeWsvVGPeNV7I935/5th5rAygQxh4OIUgIl82cjI0J0/dVlIc9Xeaz59
 B7J+SfBlh+v8+3bYonzXC8/0aZI8zgz/C1q2eNXbrLjiwhA1TaI1PrXq7XKentLZ2mran3UyDY+
 yAgA=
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

This series prepares for the introduction of the vm_bind ioctl [1]
by keeping track of regions that may be out of sync with
gpuvm and allowing these regions to be unmapped.

[1] [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
https://lore.kernel.org/rust-for-linux/20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev/

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
Changes in v3:
- rebase on drm-rust-next
- change lifetime name on GpuVmData from 'drm to 'a
- remove unused context parameter from mark_failed()
- picked up tags
- Link to v2: https://lore.kernel.org/r/20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com

Changes in v2:
- Rebased on drm-rust-next
- Drop dependencies that are now in drm-rust-next
- Link to v1: https://lore.kernel.org/r/20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com

---
Deborah Brouwer (2):
      drm/tyr: get preallocated gpuva before mapping starts
      drm/tyr: unmap regions out-of-sync with gpuvm

 drivers/gpu/drm/tyr/vm.rs | 136 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 124 insertions(+), 12 deletions(-)
---
base-commit: 34a06dc40a08a7e85cb1a4cb4325f197a43bc035
change-id: 20261204-b4-mark_failed-fb1f3ab1b97b

Best regards,
-- 
Deborah Brouwer <deborah.brouwer@collabora.com>

