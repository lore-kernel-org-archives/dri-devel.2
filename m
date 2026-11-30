Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0D1606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOmjVsEJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F44D10E590;
	Mon, 30 Nov 2026 05:17:42 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6806D10E680
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:17:36 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 006d021491bc7-6f9b24c99b6so3035795eaf.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 21:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015855; x=1796620655; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XsNQfUvyXdGA8Tr/GRhPJ59dD1M7OaXS5BAshEqLSyM=;
 b=sOmjVsEJGcAXkk9E5vLZcvKjbEF3lDR0lDlNzkLZ4+j9uhXlTXFPXBWrTUswTKWJlv
 OaiRaI4zpJM2DutgafpPSiIlFqRiaOjOqzCt8p3AHXwrgjLo/TvO+ANizAbWNChiPqCR
 J4/5nfYkqfU+eGlWp7nrN8wd+MJNACZJER0PtAWpi60W/2t5L1LTp6eJZRCysGxAnsGE
 bZhA3MfMcqid+abhlAb8bCrYJkV0LGBmiojo0K1K//CxysnXLKuupAsDB+5Z6fvUYJtA
 hWr0Wq7uSADysepAQTdEUV8UkXbWplurmLW+qp/QCFppJzRlvgi8lckTQUWdYBT5Tf5G
 2LmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015855; x=1796620655;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XsNQfUvyXdGA8Tr/GRhPJ59dD1M7OaXS5BAshEqLSyM=;
 b=JFpRKNOmPnZt+3hj/mfxd9FxQ8SLbr+LjhXzfmh9bgjszaqDOclR2FM7nnPlv2jQ+C
 Y9LNNnH0nO3q1IydNSIVhmlAvviuU5SOrIQc0wXxXXZCQEumQY6l+pAYwDAi+hBzNhkM
 AJ88dCOPzElWPiofYmQX5GV9s57O4YK1T37/40DwMhvihw7W2Ivejo9xdaPXHxCUjuN7
 Bgp74T7Fz1miZ0mUjcYtZwtmHxL3TzSHsCW4SGQBMI0g6D9bhueUqoAg7z6JkPgh6n6w
 kb/+YUoeam46dFmat4MaVL5JwNcou/AyoJHPSy4zOEuiNSpl0PWiNOvE3ZeG4PKi/7bI
 UnaA==
X-Forwarded-Encrypted: i=1;
 AL+hErHChh0LkHQbVChHVTSGEZ8j1LKEGZghv9IzVXvG4V8zhJt3KWLGfRkiSLDvhZlNDGhRpV79ZFsiVic=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z87x6Qtl5nSjB53uVVrhZAGo4x5M8FibVsxnlmsfx0uCqAGlWZE
 zYj9tpCiFbJUsxHP8nyUOqQQxn4XDT6huWErlOjL3GKbSo6PoiqombP13HmmmoFO6pS9ZA==
X-Gm-Gg: AZFdTZecU1+sHf+7q2Hcu/MAvdx9Cql63h/hyUm18qxw/iwwy4d4g4uRhJbHERMFJCG
 QABY8hu9k+Yj+gmvBz2td57c5CbrwqQHLz8uwDxqsDf3yXlcf/+dh15LcGi3cPYa6WZDnXIhx45
 xLSkkvxE/YQXkz5A/6zJb1fQ9DcvAoQbV3NpcXjz92VghzazDtfiiBlRghTtZrDAAeYv7nOMy7G
 skR8/USABwPkKL28paNvM1IKV7mtCOEX0OCNrhmmerZ2zYporQVBBpimcKv3KZfGmF2GTkSIJsc
 AIe0rQj1vHnKUCjhskqR8GS14wzMdff2DBmZQmTNVmwl4jeZfKXGem/K/XcJ42IQEEZu2zQBfiW
 /Q6MwPx5FPHbI3ZEpB8CM4odgdZdKLJ7ZUClVoz30W03f1/tg2xJ9xxZCQ3mhO7JcA/0m9SmVV1
 5AaVXqYzgoRe83pim8AiqWlK/U3SgY0HHuJ1Dpy/CoJn+b2xUO82Vq/+qH0toQowv4q6GNGcxdD
 IckG4X6UVA5jGfb9bgLzbIfsGV5jHLZ1KWUvkUqrgSU7sP5BsDr02IY2t/gTC4CDOtYph5e0HBv
 8lQLTAn8WL2ekFHpd7nOdDN7
X-Received: by 2002:a05:6820:168d:b0:71b:7deb:6531 with SMTP id
 006d021491bc7-71b7deb6b5dmr14803907eaf.22.1796015855415; 
 Sun, 29 Nov 2026 21:17:35 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5fc97bb2sm27598814fac.9.2026.11.29.21.17.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:17:34 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Sun, 29 Nov 2026 23:17:28 -0600
Subject: [PATCH v3] drm/imagination: Wait for the firmware's interrupts
 before stopping it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-rbrue-suez-upstreaming-pvr-fw-irq-handshake-v3-1-d10d30caf395@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNPXKDMBBA4atotmYzWoFBpvI9PCmEWWAn4ccro
 yT2cHePnSYp3b7ifTeIrMIRanMD5SRR5glqk2cGTkOYekZpoTbgrCvJ2gK10ZUxrnzFdYkX5TD
 K1OOSFLsvFD3jEKY2DuGDsfF2v8u52duigczAotzJ91M7vmcGBomXWX+eeKJH/XWI7EtOIiT0v
 nKlL1sqWnvoxyCfb6d5hIeT3N939drbIWHlLefUuZ1z/97btt0B/UEHpkIBAAA=
X-Change-ID: 20261004-rbrue-suez-upstreaming-pvr-fw-irq-handshake-b80953eb904b
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: Brajesh Gupta <brajesh.gupta@imgtec.com>, 
 imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796015852; l=7051;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=kt2GD8DRTElNHOFduypxlFoID1pFZiuGqCFguAKCsas=;
 b=QwH8OXRAywEnqBB92lV8AfdbcpTLuHF7duKlz5mlnLfYKZCJHVH11NSswEhvkFh/LhIinjgA7
 BxqblBQOBU3DuiPc/boQuR2WqsuXW6oS/nQk8+I5ifpPjrZwWWB69SI
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once the firmware has acknowledged the POW_OFF request, a runtime suspend
disables the IRQ and stops the firmware straight away, even if the
firmware has raised an interrupt the host has not taken yet. On an
MT8173 (GX6250, META firmware), the SIDEKICK_IDLE.GARTEN poll at the end
of pvr_fw_stop() can then time out. The suspend fails with -ETIMEDOUT,
runtime PM latches the error, and every later pvr_power_get() returns
-EINVAL. The recovery reset that follows can fail the same way and lose
the device.

The firmware counts the interrupts it raises in its OS data. Sample that
count every time the host clears the firmware interrupt, and before
disabling the IRQ for a runtime suspend, wait until the host has seen
every interrupt the firmware counted, as Imagination's DDK does.
Sampling in pvr_fw_irq_clear() rather than in the IRQ thread also
covers the clears at probe and in a reset, whose interrupts never reach
the thread, and picks up the zeroed counts after a hard reset.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Cc: stable@vger.kernel.org
Reviewed-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Found on an Amazon Fire HD 10 (2017), an MT8173 tablet that's not upstream
yet. Its GX6250 (4.40.2.51) is not on the driver's list and runs with
exp_hw_support. With a compositor running, about one desktop start in five
hit this before the patch. A debug build that logs timed-out register polls
named the poll, SIDEKICK_IDLE read 0x7a, GARTEN not idle.

Only META firmware on this one GPU was tested. Each failing suspend in the
instrumented runs was off by exactly one interrupt (for example firmware
14320, host 14319). Why the META core then can't go idle is inferred from
the DDK, which waits at this point; a fixed 1s delay in the same place
also stopped the failures here.

The reset paths were tested with a debug build that triggers a soft
reset and can drop one count before the reset's clear. With v1's
sampling, the next runtime suspend then waited the full second and
warned, twice out of two; with v2 it didn't. A hard reset of this GPU
times out and loses it, so the hard-reset path is still untested at
runtime.

It reproduces within a minute with vkcube --present_mode 1 on the
compositor's display and the GPU's power/autosuspend_delay_ms set to 1.
---
This patch was developed with the help of an LLM. I know there's a Mesa
policy against LLM use for the powervr driver there, so if there's a policy
for drm/imagination too, let me know.
---
Changes in v3:
- Drop "META" from the comment at the wait, which applies to every
  firmware processor (Brajesh Gupta).
- Pick up Brajesh's Reviewed-by.
- Rebase on drm-misc-next; no conflicts.
- Link to v2: https://lore.kernel.org/r/20261117-rbrue-suez-upstreaming-pvr-fw-irq-handshake-v2-1-780e31f25220@gmail.com

Changes in v2:
- Sample the firmware's interrupt counts in pvr_fw_irq_clear() rather
  than in the IRQ thread, so that the clears at probe and in
  pvr_power_reset() update the host's copy too (Sashiko). This replaces
  the zeroing in fw_osdata_init(): after a hard reset, the reset path's
  clear samples the zeroed counts.
- Fixes: cc1aeedb98ad, which put pvr_fw_stop() into the runtime suspend
  path; at 727538a4bbff it only gated the clocks (Sashiko).
- Rebased on drm-misc-next.
- Link to v1: https://lore.kernel.org/r/20261110-rbrue-suez-upstreaming-pvr-fw-irq-handshake-v1-1-8872686d14d0@gmail.com
---
With continuous rendering and a 1 ms autosuspend delay, a suspend failed
this way within 22 seconds in 7 of 7 unpatched runs. Three of them were
instrumented: between them they made 2711 suspends, and the three that
failed were the only ones with an interrupt still outstanding after
disable_irq(). With this patch, 8 of 8 runs lasted 60 seconds without a
failure, and in a further run the wait was needed in 15 of 6925
suspends, for at most 6.1 ms.
---
 drivers/gpu/drm/imagination/pvr_device.h | 15 +++++++++++++++
 drivers/gpu/drm/imagination/pvr_power.c  | 27 +++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index c246122b4caf..9d46c41140b7 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -176,6 +176,12 @@ struct pvr_device {
 	/** @irq: IRQ number. */
 	int irq;
 
+	/**
+	 * @fw_irq_count: Firmware interrupt counts, as last sampled after
+	 *                clearing the interrupt.
+	 */
+	u32 fw_irq_count[MAX_THREAD_NUM];
+
 	/** @fwccb: Firmware CCB. */
 	struct pvr_ccb fwccb;
 
@@ -813,6 +819,15 @@ static __always_inline void
 pvr_fw_irq_clear(struct pvr_device *pvr_dev)
 {
 	pvr_dev->fw_dev.defs->irq_clear(pvr_dev);
+
+	/* A cleared interrupt counts as taken, whoever cleared it. */
+	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
+		struct rogue_fwif_osdata *osdata = pvr_dev->fw_dev.fwif_osdata;
+
+		for (u32 i = 0; i < MAX_THREAD_NUM; i++)
+			WRITE_ONCE(pvr_dev->fw_irq_count[i],
+				   READ_ONCE(osdata->interrupt_count[i]));
+	}
 }
 
 #endif /* PVR_DEVICE_H */
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index eb4b6ecdf4f4..89945bde19e4 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -89,6 +89,26 @@ pvr_power_request_pwr_off(struct pvr_device *pvr_dev)
 	return pvr_power_send_command(pvr_dev, &pow_cmd);
 }
 
+static bool
+pvr_power_fw_irqs_taken(struct pvr_device *pvr_dev, u32 thread)
+{
+	return READ_ONCE(pvr_dev->fw_dev.fwif_osdata->interrupt_count[thread]) ==
+	       READ_ONCE(pvr_dev->fw_irq_count[thread]);
+}
+
+static void
+pvr_power_wait_for_fw_irqs(struct pvr_device *pvr_dev)
+{
+	bool taken;
+
+	for (u32 i = 0; i < MAX_THREAD_NUM; i++) {
+		if (read_poll_timeout(pvr_power_fw_irqs_taken, taken, taken, 100,
+				      POWER_SYNC_TIMEOUT_US, false, pvr_dev, i))
+			drm_warn(from_pvr_device(pvr_dev),
+				 "FW thread %u has IRQs the host has not taken\n", i);
+	}
+}
+
 static int
 pvr_power_fw_disable(struct pvr_device *pvr_dev, bool hard_reset, bool rpm_suspend)
 {
@@ -107,6 +127,13 @@ pvr_power_fw_disable(struct pvr_device *pvr_dev, bool hard_reset, bool rpm_suspe
 	}
 
 	if (rpm_suspend) {
+		/*
+		 * Let the IRQ thread take every interrupt the firmware has raised
+		 * before stopping it, as the vendor driver does. Without this, the
+		 * firmware processor can fail to go idle in pvr_fw_stop().
+		 */
+		pvr_power_wait_for_fw_irqs(pvr_dev);
+
 		/* This also waits for late processing of GPU or firmware IRQs in other cores */
 		disable_irq(pvr_dev->irq);
 	}

---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261004-rbrue-suez-upstreaming-pvr-fw-irq-handshake-b80953eb904b

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

