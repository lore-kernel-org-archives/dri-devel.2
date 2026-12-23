Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4692606A336
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsIFkEKM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AD5E10E71C;
	Wed, 23 Dec 2026 18:15:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E3AD10E728
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 18:15:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C74F0601E3;
 Wed, 23 Dec 2026 18:15:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798049714;
 b=kxzIBbUO3Zzt2TDYCyvr+G5XeLaVJNtyfrJFl3LMqIoFVSuXIk0xb2cBlRYJV980h3gV
 TaNhdGaxSXcG3vbjxoKzVv3M3y33uY77TEdCnP3jwvp6KMf6DpyE+CMdc4gaHyoD8Bzpd
 eWSH/rYQc5x/J6jUXpWA9UI4gZomdavM+DeWKuisM3KYFlUXZ7fcS0id1IwF0ZeFxhtI9
 CautGVuFIxWlIbu5Cjy6THvqf2KQEtGLzwj0fRI7jsXoJrFG0M++PuSKqA3hrx/EL4ZLr
 MYjxVV6jKfQcEZanXBLRLn4baL9G221jMZt5jVHV/kKfA5y/wgvGaD1NhNFyj5SuMBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798049714;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=FpZUqH+aiLFv3zbF4bRSDQEMlpCe1FH40NT/04FNatM=;
 b=TQ2fpfvOm6nimO+5caRAXaFZO/L5zy9dXSEBUDMrN1GFs6H4GcZGmz2sDBw1IzdvXjp5
 GnExrDvD2+TxJLBbCDD7WxPUPuJAktbrGtZazyhWAhiewiVFySvdGB0qByhf1pOZDXRov
 Hspfp8igtpeN8RsrEtHsbMiqnrXQ+BT4UZGnOvrIMrtUO4wa8AG9m1XylOkzYMLmZrBBk
 fcUV8QoMdfhzSQHB/Oobwm6tRU/mP/xf53C0WUIIip/eXWmUXIGf5QNB/A/FTOIhLaFZ+
 OgffN803kaoz8IpMvf/dCXo/ZNWmoIFsHy/LguW3IcVbTSHyVvUOTCJCleE5sbl9+Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C2CB11F000D9;
 Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798049714;
 bh=FpZUqH+aiLFv3zbF4bRSDQEMlpCe1FH40NT/04FNatM=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=EsIFkEKM2RClxVsbFhVq+B336eq4uPMiMo+uPehPCafWJmj/udMIXNw3j1UBGsO0E
 eROmHmdlha3GIPLHnSktvhMUqPtO2yPzCF02yZwWrWOVV2u/LJLCYa5pJOS8buIj0n
 A0P/+3xXQUxiRo4vxNhR2llyaUpWhk8c9WvNW6MpEYMtt8PuoQq8yQz3EC7tk966bd
 qXee3hS9Djf8ZUXSwTU7XxDzgjekEz6tzRYrQjTs2Da0CK/67L4uiKae+0i8vaj5sC
 NKy342wcxCclOR9l2AlZCRigJzHOjHQDvBrH+ha2r3m4uqccC4/8DS3We7++MU7T2d
 +YuLLXWlCaRdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1CBE2570BC;
 Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH 0/2] fbdev: au1100fb, au1200fb: Fix off-by-one in setcolreg
 palette check
Date: Wed, 23 Dec 2026 12:15:09 -0600
Message-Id: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK4PLGsC/yXMQQ5AMBBA0avIrDWpVihXEQvVwSBIqyIRd1cs3
 +L/CxxaQgdldIHFgxytS0ASR9AOzdIjIxMMgossEUKySfuezbKQOdOdMjLlSnGjIASbxY7Ob1b
 Vv53XI7b7e4D7fgCIKMBCbgAAAA==
X-Change-ID: 20261223-kbug-l3937-bf8d340880d8
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798049712; l=1024;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=cePz61PUM+ZQjDlPpSdkwResiTaNJoOdqSDnodyXFpI=;
 b=NkQDXRFql3aj3IqoM/bl4rQsPOWe27Kl/sa88CJfj6jGwbaurMM/QoM2jWsmnqyi+e3tbRU6c
 XXPIVto1/MZCtT3kaaIIuA4fNPiLfKEw8C93jjvlFJXsrVrPZ0IS88N
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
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
Reply-To: weidongw@illinois.edu
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

au1100fb and au1200fb share the same truecolor setcolreg code: the
pseudo palette has 16 entries, but color register 16 is accepted and
written one entry past its end. One patch per driver.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Cross-compiled for MIPS (db1xxx_defconfig, W=1):
  drivers/video/fbdev/au1100fb.o drivers/video/fbdev/au1200fb.o; no
  new warnings.
- Not tested on hardware.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (2):
      fbdev: au1100fb: Fix off-by-one in setcolreg palette check
      fbdev: au1200fb: Fix off-by-one in setcolreg palette check

 drivers/video/fbdev/au1100fb.c | 2 +-
 drivers/video/fbdev/au1200fb.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: 69975cbda1533d0f89e9cfae56fa35e96fcf85e5
change-id: 20261223-kbug-l3937-bf8d340880d8

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


