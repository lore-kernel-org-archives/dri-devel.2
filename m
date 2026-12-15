Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85683606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=NffRuYh6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD19610E035;
	Tue, 15 Dec 2026 22:13:16 +0000 (UTC)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32ACD112354
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:13:10 +0000 (UTC)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso825867a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797372790; x=1797977590; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
 b=NffRuYh6xMX2BCy1Lh6UXtr0+MTauZ1HYCCuM2CmEgjo2Ec0YREMWeNQrQ5PzlmZ4d
 yhGmtgTAXVFSmDLC6AsHZcG9XMwZTiRqc64+3GEWMjfa3Hp2H2kmZMV9vkAJvnAHBJFB
 6CiLjmrw1N66xaxZa79h46Ikb6l25/hPdLMdf2bkdHzaDrEuxIcg6q4cm1Sb9hX7hnqA
 rT6Ko5zbDOxYd8vNJm7BsibopoSlM9Vj/WG3Dy8LSDy3XoOQ8fYwLZvGnS7ua9JtFhxl
 mcszKS5+fAk2Cf8Bi38IPPxT1hRJ+zjtixlDTlPFXXdYg1HwX642cVtRAvYVCDDzGWoi
 Jf7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372790; x=1797977590;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
 b=mVioFEidHPtLitERQ4y38/IjSimzt6iHc8U+DbeFTnZy4mKRKPqQalrfua5OBHHEgg
 akjHEUNQRlx7mQPp1dOUhiiBQKoYGfI/30XL21T5TJIQYJlwZKL2ULcBt84Cz9pQhBRR
 cvJymxx2xBPNVTW5rLoNA9WFX0vAwZV0o09c/tGrRoJr5BCBkO9Wr8JKtBnzhH0MRTnd
 aLWdbdzGZEyIMW9IC0EH/EVxQNtGFxrLd/FCeG4QBeoWXkvoeL+/XweQUOCqww0X9xyP
 KGHf+PbEnxR09kniuuR4ZR8fSC2LFLrOhXOoqvWKMWQ71zGKqMDQ3V5NyqarcIL7PcLR
 aBTg==
X-Forwarded-Encrypted: i=1;
 AL+hErGNl3nmLONVej+DD/Dh3Af+E1i9Ry1YBdAhd3motMhHy08yYdXla9yT7UMJL4Pf9BcgLWnC+xPBsJk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGtxntVq04Yb0bIkDq5TpUjKqR0bdJ8/BTYBx6LPKm+OPcr2ZWd
 NqDHERyfIR5PvCEUcsV6FWjEAz3W/6DE1bqKhpuJlfmspmMpSU22hwzYnDNbWZRhZ2U=
X-Gm-Gg: AZFdTZf/M+6ezLvAokj6yVq2oESU9xG7AbOpqDjqGBdox3/Wlzn/6LlmxdcXpu07h8t
 Lv+OfdjGk+8qDJMnACq7GUOkepzBQ/cTebpj1c4O17qeUPbWETmYEFI6Rlx5uB/faqqmZ9ZAd0G
 fElx3vihQelAx4EvRvdKj5Emlh4kj9PT0i85ax6u9zBtfAaPggC6ZrqXjG4fSdT6/WNEP2wT7Hm
 EtwKC6ichSujLSMReypUg8oThd9IiTNcF4qaXwe5BcR3Zgo1rcolRIiEZfBp7A8MIdT0hpnn8MI
 mQ8OVClvsbW91k+07Dy9YZyKkT0xUaZzsK2y1zqr/cE0qBgg8gNww30qjnRXVi7FGpZ6oK7l2FW
 MVCAS+x6dAJXYK7GSYSdQOAii2FzTs7YvvKfb2yHFhd8sFrgwQBZipyxvON1K1fjxBU+Rel+HiN
 3YqhcmiAUbKMMZUKgR6leVdNIdvG7CG1Hogwk5is3MXG060J3610Kyfrc9Bxy+V3IzsuvcNd7Qc
 MaiNrrpOkonHosm+zlxF39ge3uMaIa9MdCsn0cke+QYrI6vBN1rxmxvIb6KS6brz8lVMulFLC/l
 +f3bI3Ik1iBIT6cnaa7FBuFzQI3k4h0e19InDY7K+9cCeWGPmicG3Fd4NJDnfWPmBFloEHknT0L
 bsasm/RzsXwGJoxeRIOe0KUva/7AOrgfF73Ch7eQNz3+HI+24Tf7koRcDB/BC72qOJPOrVXZtav
 N4zjj803D302f8Q9CU
X-Received: by 2002:a17:90b:1d51:b0:3b4:d22:8600 with SMTP id
 98e67ed59e1d1-3b94c902f00mr37680a91.18.1797372789568; 
 Tue, 15 Dec 2026 14:13:09 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au.
 [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b94aefd74asm276465a91.4.2026.12.15.14.13.06
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 14:13:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
Date: Wed, 16 Dec 2026 09:13:00 +1100
Message-ID: <20261215221300.49296-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Background, for those who have not met these machines: OpenPOWER systems
(IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird
desktop boards) run Linux on bare metal as the "powernv" platform. Their
firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:

 - It does not run a video option ROM. The GPU is posted by amdgpu.
 - When the machine is restarted, a card in a PCIe slot is neither power
   cycled nor reset. It reaches the next kernel in the state the previous
   one left it in.

The result is that on these machines a Radeon card works after a cold
boot, but gives no picture after any restart ("reboot"), until power has
been removed. The machine itself boots normally. amdgpu fails to probe:
on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused by
the SMU.

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites msg_reg: 2 resp_reg: fd
  amdgpu 0000:03:00.0: GPU psp mode1 reset
  amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 70000 exp: 80000000
  amdgpu 0000:03:00.0: PSP firmware loading failed
  amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
  amdgpu 0000:03:00.0: Fatal error during GPU init

The first line shows that the card was not reset: its PCI command
register still has bus mastering enabled (0544). After a cold boot it
reads 0140.

The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_state
to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on every
shutdown and restart. That leaves the SMU waiting for the platform to
reset the GPU. PC firmware does that on a restart, so the next kernel
finds a fresh card. OPAL does not, so the next kernel finds the SMU still
unloaded, and the SMU refuses the reset.

If the driver is unbound before the restart instead, which does not send
PrepareMp1ForUnload, the same reset on the next boot succeeds:

  amdgpu 0000:03:00.0: enabling device (0140 -> 0142)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: GPU smu mode1 reset
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!

The unload is already skipped for a GPU that is passed through to a
virtual machine, where restarting the guest does not reset the GPU
either. A restart under OPAL is the same situation on bare metal, so skip
the unload there as well.

Resetting the slot afterwards is not an alternative. With the GPU in the
failed state, an EEH recovery of its slot completes, but the reset on
init then fails with the SMU not responding at all.

Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
on 7.3.8: with this change, the GPU probes after a plain reboot, with the
command register still reading 0544.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
Signed-off-by: Trung Lê <8@tle.id.au>
---
Notes for reviewers (not for the commit message):

 - kexec looks like the same situation on any platform: the next kernel
   takes over without a platform reset. I have not tested it, so this patch
   leaves it alone. If it is wanted, the helper could also return
   kexec_in_progress.

 - I have only tested a card with SMU v11. I would appreciate advice on
   whether skipping the unload is right for other generations, and whether
   a firmware property would be a better test than FW_FEATURE_OPAL.

 - On warm boots there is also a delay of about 40 seconds between "register
   mmio size" and "detected ip block". It is not affected by this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471..c20b094 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -40,6 +40,10 @@
 #include <linux/suspend.h>
 #include <linux/vga_switcheroo.h>
 
+#ifdef CONFIG_PPC_POWERNV
+#include <asm/firmware.h>
+#endif
+
 #include "amdgpu.h"
 #include "amdgpu_amdkfd.h"
 #include "amdgpu_dma_buf.h"
@@ -2603,6 +2607,21 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	pci_wait_for_pending_transaction(pdev);
 }
 
+/*
+ * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset the
+ * GPU. Where the firmware does not reset PCI devices when the machine is
+ * restarted, the SMU is still in that state when the next kernel probes the
+ * GPU, and it refuses the reset that the driver then needs.
+ */
+static bool amdgpu_no_platform_reset_on_restart(void)
+{
+#ifdef CONFIG_PPC_POWERNV
+	return firmware_has_feature(FW_FEATURE_OPAL);
+#else
+	return false;
+#endif
+}
+
 static void
 amdgpu_pci_shutdown(struct pci_dev *pdev)
 {
@@ -2621,7 +2640,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	 * unfortunately we can't detect certain
 	 * hypervisors so just do this all the time.
 	 */
-	if (!amdgpu_passthrough(adev))
+	if (!amdgpu_passthrough(adev) && !amdgpu_no_platform_reset_on_restart())
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 	amdgpu_device_prepare(dev);
 	amdgpu_device_suspend(dev, true);
