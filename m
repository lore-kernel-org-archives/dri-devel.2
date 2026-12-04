Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A14606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 23:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=UjQ8Z19e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 953B21131CA;
	Fri,  4 Dec 2026 23:53:58 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F15E11131E4
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 23:53:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796428427; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=C6OPmg88iF6iRq0l5d6EnpOVfzhxeEpCr8B79W1pFMLKkpjsKl6yuZsw1ixJeVPO0UZqILGbiiWGt4KAV0nCVaFDROWrEN1pNE4DTfSmIAtZ/Lg/fN9QeKMfMa3S7DOPkElKH41wvtlrwSMlPLp05s+HLH7DxCbsV64s/wReoXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796428427;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=/OX8ZyV39tLPBZjjl50sF9FVi6wf/2FgDm7kPOqTAVQ=; 
 b=Tb73+zEWA5Y/uQIXuexBAc9vEmZZzqleoHUIHy3vLAFZsR4cAZ7ZVO87OKzt/WXcFFqf7LphGVSq82GVFdKIcngiorIONX+tU/ng7S3sSU5ezUKKrOPys1rE8DMu/5ORGvDcarvehxKDjNWBm9JPB0eD9nfobGx5QjahoGI52vo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=UjQ8Z19eSRnLbug/7QaFWCjm5GJlTat87mbV4nCJyitoa2c+fawFulVAIXdXFAp/oIWCgFe5yMFSUxTp+Y8a+WKdg5vul7zd3LOxKo3wi/G/iOpDTEqihn18CgVCfk966NG6cMCSsMQaKNtVPo4Kifcfa+ga0ULEAES2OrR6NcI=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=/OX8ZyV39tLPBZjjl50sF9FVi6wf/2FgDm7kPOqTAVQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796428425058403.8384233996078;
 Fri, 4 Dec 2026 15:53:45 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Subject: [PATCH 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
Date: Fri, 04 Dec 2026 16:53:41 -0700
Message-Id: <20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNUQ6CMBAFr0L67ZpuQUFijPcwxmzLFhspaItGY
 7i7FT7nJW/mKyIHx1HU2VcEfrnohj4BrjJhrtS3DK5JLJRUW1SyAF2Ap3C7WHIdN2A12pw06l2
 pRTrdA1v3noWn88KBH8/kHZdRaIoMZvDejXW2MWWOZHLT5PJ/9xwjzdE6289NxBLGT4DAnu6gv
 IYXggRFFdumMBVW8tgOQ9vxOkkP4jxNPwQw41nVAAAA
X-Change-ID: 20261204-b4-mark_failed-fb1f3ab1b97b
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 alvin.sun@linux.dev, Sami Tolvanen <samitolvanen@google.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1519;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=Pp//u8JO4sSlsz37lM7XJAOXob5829KF9IBlq8YQkvI=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNnCQR0m7Vy5wZ6L/qnM/GfzZeo3pztNn6TmdZR0nl1/c
 ULV7nvXOkpZGMS4GGTFFFnO2hv1iFe9N9Kd/78ZZg4rE8gQBi5OAZjIslaG//Gb2M0V74bz885f
 Edmj5G6mWfTDWitV9vWB3maWY2s2FzAy3MgpmvUxXWNyq8LUNBFzp4ygFfc2ZCyOKziuP2V3vWY
 EGwA=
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

It depends on the fix for partial unmap requests for 2MB blocks [2]
which needs to be rebased due to some recent casting changes made to 
Tyr in drm-rust-next.

[1] [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
https://lore.kernel.org/rust-for-linux/20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev/

[2] [PATCH 0/4] drm/tyr: fix partial 2MB block unmaps on GPUVM remap
https://lore.kernel.org/rust-for-linux/20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com/

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
Deborah Brouwer (2):
      drm/tyr: get preallocated gpuva before mapping starts
      drm/tyr: unmap regions out-of-sync with gpuvm

 drivers/gpu/drm/tyr/vm.rs | 136 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 124 insertions(+), 12 deletions(-)
---
base-commit: 5c731ac3cd30650b7916556af51e60d4409a06fe
change-id: 20261204-b4-mark_failed-fb1f3ab1b97b
prerequisite-message-id: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
prerequisite-patch-id: 87382cf093596d57a0799d05ebc84fa2cbbca893
prerequisite-patch-id: 25bbb0f7ee801f6caf290fe3d02def94d5cbf302
prerequisite-patch-id: 5e6cffc4f8b58f1e70315b1d340c9e5f0e3939fe
prerequisite-patch-id: 197fccc7be72e6f52ffa2f82b8dd86add19b6019

Best regards,
-- 
Deborah Brouwer <deborah.brouwer@collabora.com>

