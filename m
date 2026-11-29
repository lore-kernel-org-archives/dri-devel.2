Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9A4606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 06:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6D2vGi5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E45F10E11F;
	Sun, 29 Nov 2026 06:01:35 +0000 (UTC)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 303E310E11F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:01:29 +0000 (UTC)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3ae6b4c669fso7936403a91.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 22:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795932089; x=1796536889; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CWGWSuSW7oq7BZqtFZp3HGLRWhds+6mTxVuT2leQ87k=;
 b=w6D2vGi5lEV8Qs1JwwTtAznNev3kYSHx2jYpYKX9Cd4KjLKBD3s4qLG803QYhdqG/Q
 PC8Bg786VazMk+biOb7mwJ4KrExL4KbzQNnyXdyuFKHP6kPqYDArx1gF5DOrrMUq7z8l
 82RUMuFRw1Bws1kboUttv2U//C1blY1HCQ42B3H9JJuwFjh2vhSKD3xqTREJtDxzCIm4
 yPykehNWQG96O16eLk2THuBv/l9EP3EMVGvU3k29CA1ghIEnXGTFGDqQ7lBOGEloI/eo
 witYKf191PsBVesXWwcWQtA2fZgzwRTqDEvv3MJkY2JUmTUTk9FFNbbeSf9Z0rTtiEyi
 7OAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795932089; x=1796536889;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CWGWSuSW7oq7BZqtFZp3HGLRWhds+6mTxVuT2leQ87k=;
 b=d66zEbjHLSO1VveFtYfXDgKSFhjYeSyk5rrBXjxejSVR9ryD+pEidiazIBJkiCiflA
 Kw0V/9jt+BNu7BKwwm4ywp8zCGu7ewEzjnRjlIgUyrb0H1C3ck+i3948GnqhSLh3bv5S
 p0CEqQ798Fq7fI4H3itJGCv40coKgS0mNPU/KpLKUPogiff9VUjhR85sThsaG09Vhket
 YCe0BtCkijyEEjoLKjoXfvdd15FvX2VI5P5h6kt+bWE4UIAFg0Ye6etMvyYJfePdXn8o
 HZvtjmHUd41KrHNTtUxv2Ja1Ym5HKjDnmXIitjDt3n9DsSc6v8xXcnIwtlCewtt1gB3S
 0kMg==
X-Forwarded-Encrypted: i=1;
 AL+hErEcynjaCQGGlYFRnJ9AFmTH+tNfeg0+cdGDrUacO8Uqa/RhUk/WO7FDS7MI5Ewa0GqLe+z4g/l4ZfU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9yHYIJL7KwKRhAxK8evqnpalW9C2THyUrqolFDQe04eqHcQH/L
 cfucXX/DiZgXbqGHBjKRE3KIeY49gR4LYWTpvO6eMHtnWlJDoGQobBBE
X-Gm-Gg: AZFdTZeXhO9Y15ewKhCS3FpPXIRdBuWoJ9rEOruicRxHMVYahyGRoNbjapYrI08HBQx
 4Hhxlg28W1RwHx+xMpobkX3Hg8lLTcB4WKlpeKSc2LvghoUtgLBwrbux7oI0OGrHPjGqU6QXwq5
 7neNu3HZtfodYYqNibPP0E+BO+CRd+0xI+UyyS4SKUMuihZIKVkmqebURw0+SJuH+Yubt4ng880
 yzZxdF/WMimxsecXMKunsjRcjfXDMHwni+lmJ34l4r6FKuymnNRrCKqOEXom/cHVC/DV1/xnBWX
 GDroFnS/JGFJzQlognqDr02fj3o6GMuvu8MtsbB6E4RxiMtsK8deYFOToPn51TFUt4/BQyziCsW
 4zLw0SLPNfH+8v+M9aljcvpg9lkQwehj0EGPUXovlgBUZ+t60VABUz9LKPN2VrdZt+VlyBhaY+S
 sKE/0ZauHy+TNVqPpqYNb0hKx/kAIaCpo+5q0/aAP70cikdQenSTuXN2AMOQMbYt9VazL5lmide
 V2iMMIqxpBRcK33Rom6HcSBcmThTJCvVfzXCLMUkknB/03RNg59zV9NvMIhBPlDbV6UDCWL5i8K
 BJ94Oyy6PeVxj8MxWSYV6nqzQg==
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b41c981a67mr20137801a91.41.1795932088655; 
 Sat, 28 Nov 2026 22:01:28 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm48850181a91.17.2026.11.28.22.01.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:01:27 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 29 Nov 2026 15:01:13 +0900
Subject: [PATCH] drm/imagination: Treat firmware as idle until kicked after
 boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-pvr-fw-idle-after-boot-v1-1-f56572cc8f4c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKi/C2sC/yWMWwqDMBQFtyL3uxdMCordSulHEk+a9KFyo7Yg7
 r1J/ZzhnNkoQSISXaqNBGtMcRwyqFNFLpjhDo59ZtK1bpTSHU+rsP9k+wIbP0PYjuPMTdsBvtW
 +1j3l8yTw8fsPX28Hp8U+4OZSKwtrEtiKGVwoqnRleh9hgQtwT17PtO8/PGZh7qQAAAA=
X-Change-ID: 20261129-pvr-fw-idle-after-boot-679eef72f02d
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Baihui Liang <liangbaihui@linux.spacemit.com>, 
 imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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

After the firmware boots during probe, the GPU should autosuspend, but
its power and clocks stay on indefinitely until the first command is
sent:

  pvr_device_init()
    pvr_device_gpu_init()
      pvr_fw_init()              /* firmware boot */
    pm_runtime_put()
      pvr_power_device_idle()    /* .runtime_idle, async */
        pvr_power_is_idle()      /* false */
        return -EBUSY

Since pvr_power_device_idle() returns -EBUSY, the PM core never
attempts to suspend.

The cause:

- pvr_power_is_idle() requires the firmware to report
  ROGUE_FWIF_POW_IDLE.
- The firmware does not report ROGUE_FWIF_POW_IDLE until it has
  processed a command. On J722S it stays in ROGUE_FWIF_POW_ON.

Fix this by treating a firmware that has not been kicked since boot as
idle regardless of pow_state, as it has no work to do. The downstream
driver likewise powers off a freshly booted firmware without waiting
for ROGUE_FWIF_POW_IDLE.

Track this with a flag:

- Clear it once the firmware has booted (pvr_wait_for_fw_boot()).
- Set it when the firmware is kicked (pvr_fw_mts_schedule()).
- Skip the pow_state check in pvr_power_is_idle() while it is clear.

To reproduce, load the driver and check runtime_status after a second
(J722S, FW 36.53.104.796, 10 iterations):

  # modprobe -r powervr; modprobe powervr; sleep 1
  # cat /sys/bus/platform/drivers/powervr/*/power/runtime_status

  without this patch: active    (10/10)
  with this patch:    suspended (10/10)

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Found while testing [1]. With [1] alone, runtime suspend is retried
forever after probe, so this patch should be applied first.

Tested on J722S with and without [1] (module reload, repeated
vulkaninfo, remove right after probe). The hard reset path is untested.

[1] https://lore.kernel.org/dri-devel/20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com/
---
 drivers/gpu/drm/imagination/pvr_fw.c    | 6 +++++-
 drivers/gpu/drm/imagination/pvr_fw.h    | 7 +++++++
 drivers/gpu/drm/imagination/pvr_power.c | 8 ++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index c7988278df3..cf7930617a0 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -850,8 +850,10 @@ pvr_wait_for_fw_boot(struct pvr_device *pvr_dev)
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
 
 	while (ktime_to_ns(ktime_sub(deadline, ktime_get())) > 0) {
-		if (READ_ONCE(fw_dev->fwif_sysinit->firmware_started))
+		if (READ_ONCE(fw_dev->fwif_sysinit->firmware_started)) {
+			WRITE_ONCE(fw_dev->kicked, false);
 			return 0;
+		}
 	}
 
 	return -ETIMEDOUT;
@@ -1043,6 +1045,8 @@ pvr_fw_mts_schedule(struct pvr_device *pvr_dev, u32 val)
 
 	/* Ensure the MTS kick goes through before continuing. */
 	mb();
+
+	WRITE_ONCE(pvr_dev->fw_dev.kicked, true);
 }
 
 /**
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index 626a1fdb6a4..d32950e35b3 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -301,6 +301,13 @@ struct pvr_fw_device {
 	 */
 	bool initialised;
 
+	/**
+	 * @kicked: %true if the firmware has been kicked since it last booted,
+	 *          %false otherwise.
+	 * Must be accessed by READ_ONCE()/WRITE_ONCE().
+	 */
+	bool kicked;
+
 	/**
 	 * @processor_type: FW processor type for this device. Must be one of
 	 *                  %PVR_FW_PROCESSOR_TYPE_*.
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913d7..f1268d91cf0 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -160,6 +160,14 @@ pvr_power_is_idle(struct pvr_device *pvr_dev)
 	enum rogue_fwif_pow_state pow_state = READ_ONCE(pvr_dev->fw_dev.fwif_sysdata->pow_state);
 	bool kccb_idle = pvr_kccb_is_idle(pvr_dev);
 
+	/*
+	 * The FW only reports ROGUE_FWIF_POW_IDLE after processing a command, and stays in
+	 * ROGUE_FWIF_POW_ON after boot until then. A FW that hasn't been kicked since boot has no
+	 * work to do, so treat it as idle.
+	 */
+	if (!READ_ONCE(pvr_dev->fw_dev.kicked))
+		return kccb_idle;
+
 	return (pow_state == ROGUE_FWIF_POW_IDLE) && kccb_idle;
 }
 

---
base-commit: e950f467b8adbfb2f460d9b9454280cdbf597885
change-id: 20261129-pvr-fw-idle-after-boot-679eef72f02d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

