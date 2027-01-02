Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFDE606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kaitmazov.com header.i=@kaitmazov.com header.a=rsa-sha256 header.s=key1 header.b=k9tTMkS9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E473F10EABA;
	Sat,  2 Jan 2027 00:13:28 +0000 (UTC)
X-Greylist: delayed 422 seconds by postgrey-1.36 at gabe;
 Sat, 02 Jan 2027 00:13:22 UTC
Received: from out-17.mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83D7210EABA
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:13:22 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=648WQw9j6gIScnsA/gKTgDh8go/GU34iOW3c4k31rAE=; 
 c=simple/simple; d=kaitmazov.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798848800; v=1; x=1799453600;
 b=k9tTMkS9F3MvRCvxgCIdlRmpjIOtm26OHUgyu8ze5kHjqLOlzvhYRW2dSlGN/G6Ro+dAb7xh
 ww6JgMYv1hAm1dTqrpQDI+qfg2Om3smFzYa7sN5ValMNKXqPCPfbBsRq2bRBQF4jtJUp5k8Hxpy
 GreAY2FpvXu1mwVTjjX8DvGTN65NHCQiKQ/4TRbo65BeS4QFXE8wRpvdgKvMFR867medD/TkeAf
 T8hFYTfmBNAhz6Gb8HrLUUY/fEZvmxU7LBhBHZ5oVDoMHS0oRTcYW/e0cAHeWf7eXO0flG1qAyF
 F4raQqTJXdVPvCoIT8SbjeC2crLmEvG5yKVOodJDHlyJg==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 083716157f653361;
 Sat, 02 Jan 2027 00:07:15 +0000
X-Mizu-Trace-ID: 083716157f653361
X-Migadu-Flow: FLOW_OUT
From: Taimuraz Kaitmazov <taimuraz@kaitmazov.com>
To: Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>
Cc: taimuraz@kaitmazov.com, Oded Gabbay <ogabbay@kernel.org>,
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Xiaoming Ren <xiaoming.ren@amd.com>,
 Narendra Gutta <VenkataNarendraKumar.Gutta@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] accel/amdxdna: Release the mailbox on AIE2 startup failure
Date: Sat,  2 Jan 2027 03:07:03 +0300
Message-ID: <20270102000707.218149-1-taimuraz@kaitmazov.com>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aie2_hw_start() allocates a mailbox on each start. The normal stop
path frees it, but a failed start leaves it allocated. On resume,
the DRM device outlives the failed attempt, so the next start
overwrites ndev->mbox and the old allocation stays around until the
last reference to the DRM device is dropped.

Free the mailbox after channel cleanup and clear ndev->mbox as in
aie2_hw_stop(). Also take this path if channel allocation fails.

Fixes: bed4c73e59e8 ("accel/amdxdna: Add suspend and resume")
Signed-off-by: Taimuraz Kaitmazov <taimuraz@kaitmazov.com>
---
Built amdxdna.o on drm-misc-fixes (x86-64, Clang 23.1.7, W=1).
A CPU test with mocked PCI and firmware operations checked resource
cleanup at 11 startup failure points. It failed on the unpatched tree
and passed three rounds followed by a successful start with the fix.
Not retested on hardware.

Related AMD staging change: https://github.com/amd/xdna-driver/pull/1926

An AI coding assistant helped trace the error paths, draft the change
and commit message, and prepare and run the CPU tests.

 drivers/accel/amdxdna/aie2_pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/amdxdna/aie2_pci.c b/drivers/accel/amdxdna/aie2_pci.c
index d2fa46e4d3a4..faf75a0bd8a4 100644
--- a/drivers/accel/amdxdna/aie2_pci.c
+++ b/drivers/accel/amdxdna/aie2_pci.c
@@ -357,7 +357,7 @@ static int aie2_hw_start(struct amdxdna_dev *xdna)
 	if (!ndev->aie.mgmt_chann) {
 		XDNA_ERR(xdna, "failed to alloc channel");
 		ret = -ENODEV;
-		goto disable_dev;
+		goto free_mailbox;
 	}
 
 	ret = aie_smu_init(ndev->aie.smu_hdl);
@@ -446,6 +446,9 @@ static int aie2_hw_start(struct amdxdna_dev *xdna)
 free_channel:
 	xdna_mailbox_free_channel(ndev->aie.mgmt_chann);
 	ndev->aie.mgmt_chann = NULL;
+free_mailbox:
+	drmm_kfree(&xdna->ddev, ndev->mbox);
+	ndev->mbox = NULL;
 disable_dev:
 	pci_disable_device(pdev);
 

base-commit: 4d4037e1b5ea09666552b2c8f4ee79b312c021d1
