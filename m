Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F3B606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLgBOF3Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35F6D10F135;
	Wed, 23 Dec 2026 08:48:45 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F29A410E092
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:25:16 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38ab8092b33so2033324eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797978316; x=1798583116; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9L0DsU3h8AfPA2eRPwvMgdg8IsryjJ74XC4ePXWK16w=;
 b=vLgBOF3ZOda52wf5KwqnY8rO2httXiPhmzAcvj3UzD7rj6eqrUfeGTWxxSaufRKBKT
 pTiXgdM/Tp9Tyb5XI5nzLhmgPlGuMgoU7Xs1eTKL9hefoGAT4pytzLgWhWdzjv21gHGr
 inS56ab77g0cERrYoxmy7PHNZdXTQH/HwS3yQH2mjttoqpHduI5/3pj84NLIHB05G5Si
 lITDBfmEyfBkMbeoEJ6qNQKAeVZ9M7iON8L4oclLCFxtMhKhJCvN9DeDvO3+fpAYPscx
 8RerE4jkKnhW2ELMuOvk3qNHAgeMBAPvpzxIIp4ehkYT0icgwDjgAOcYvBO3Zh4/0Epu
 k2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797978316; x=1798583116;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9L0DsU3h8AfPA2eRPwvMgdg8IsryjJ74XC4ePXWK16w=;
 b=hvnKxPn70FXYRv7ZMUNAUSKh2Ooge8wHDTwIplJPjAFx4lgHgSNrOGHHRf5xRLt3BD
 BiwaVnE5BUby2FOlW/bTf7dLuTQpc0l1j1bp1ePMbcipneGJud8RTyJTnuKJ+dZe4glA
 yTi9MVMTixycC1U13TCcUXHlwEkSIgEF40FzpGC55brOicu2aON5nm+DfmFsvF+E4eNi
 WFbJ1+1rMURkrmm64sg+1cfZsX/tOcSkCE7Gmy32m+N+UDzmwCFsV1gtAIqaVxbTJxcm
 wrBb1lCemPEgeF/B7yCa8+h5MFKmVt7reJjYV1Hk33Sjt30tY3YDxy0U/CYR5oz6mkiT
 s7oQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHc7Nz6VMkJ4xt4wx36UjwHxdXJMIdRWHG0aFcC6cVlEEIHdzSZFOEgOkmZO8AVVz7QVGBRSYaFq7o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFoXffT5Un/kZHWY/XuZKfyLd8XK82lj+YbqpYJoyFVdZSWwgQT
 hIp3oZHQzB7N/MCvVZ2UDrhl0DumHGm0uE0N7VyBU6MPX01mDpjYiaA+
X-Gm-Gg: AZFdTZdDrp5HDtkueiR1H7WdNDIYRgd98t+OKIqCW+TPDN0K1HFIj9Pjrb3sh+5zNaI
 e0QnYPb5JeXGUHfWT9c7CiJs5rfVRNVeFa3Ohmx/WP+zF/+xVOPYf4FivVVCQFmmLd9b9A1Yuo6
 rmA1P8UJOxiZdDMkbR1/Y2KPeyv0XyezYhn+3OxANzVF+XZMliHFt+jroTJ4FSyLXhn82KukqW7
 FRu1E52uv+N14pYQJutLl0d6HiOfefpdD4Ix+fC/HbL3JBdZJ7jgl4gKYaSN8JrK0HgybwjAqbN
 Ii63Im4uXprFsL7i/fbqx+sTya8FF1duKMQh9+8kgJqQTpMMktwvzYCA08htaG8y83LlNgZx5GM
 W0L0eTKl/mrir+Fpomy8mXNCQfWa1swZwwDeGi4kcje72VxIlk2aESkTO6CzU4fUb3gYeR8/coB
 peCqDDpQtheiPcgI7OGEzgdvWd1kRjKeI0E7Y7nBOQy/5DQRflGsr0JK5sM8ra5bQnmKweU5qHW
 6KXGf5EBpcOujqGww3A1K3DlQVlBMfDlriup9Hz9NWHQLGuG5LDNeHhfQ1v9g2nOVavS5scvvWx
 cRU0AjUbJ0gYBHlXpTd/dqX8i/3oBv0C7vzTU3s8S+PspA0YYJeqHnDz1LOzAfGeRPAmAgo/LXp
 vw4Lv55UkY6q3vx8uYxFtjQYX1c8g7n0kFvoPyarcvo2AG42+
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id
 5a478bee46e88-38b2787ec1bmr4580682eec.10.1797978315995; 
 Tue, 22 Dec 2026 14:25:15 -0800 (PST)
Received: from martinminkus-2604.batfish-tailor.ts.net ([2001:5a8:601::167])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm36333401eec.20.2026.12.22.14.25.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:25:15 -0800 (PST)
From: Martin Minkus <martin.minkus@gmail.com>
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: bcm-kernel-feedback-list@broadcom.com, dri-devel@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 Martin Minkus <martin.minkus@sonic.com>
Subject: [RFC PATCH] drm/vmwgfx: Add a shutdown hook to stop memory corruption
 after kexec
Date: Tue, 22 Dec 2026 14:25:11 -0800
Message-ID: <20261222222511.3490860-1-martin.minkus@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Minkus <martin.minkus@sonic.com>

vmwgfx has no .shutdown callback, and kexec does not reset the virtual
machine. The SVGA device therefore keeps the guest-backed objects of the
old kernel across a kexec. It addresses them by guest page number: the
object tables registered with SVGA_3D_CMD_SET_OTABLE_BASE64, and the
MOBs listed in them.

When vmwgfx probes in the next kernel, the device destroys the screen
target the old kernel left behind and writes the screen target object
table to the page the old kernel registered for it. That page now
belongs to the new kernel. One 4 KiB page is overwritten with 64 empty
SVGAOTableScreenTargetEntry records (ff ff ff ff followed by 60 zero
bytes each). We have seen it land in page cache pages of executables
and shared libraries, in kernel data (oops in the memcg stats flush),
and in the .orc_unwind section of the running kernel image.

Guests whose initramfs does not contain vmwgfx are the most exposed:
the driver then probes after the root filesystem is mounted, when the
old table page is likely to be in use again.

Reproduced on ESXi 9.1.2 build 25946735, virtual hardware version 19,
kernel 6.12.0-264.28.1.el10_3 (RHEL 10.3), vmwgfx 2.21.0:

 1. Note the page frame of the live screen target object table.
 2. kexec the same kernel with memmap=4K$<address of that page> and
    modprobe.blacklist=vmwgfx. The reserved page still holds the old
    table.
 3. Fill the page with a marker through /dev/mem, then modprobe vmwgfx.
 4. The page now holds 64 empty entries. vmware.log has "SWBScreen:
    Screen 1 Destroyed: xywh(0, 0, 1280, 800)" at that moment, seven
    seconds after "CPU reset: soft".

Call vmw_pm_freeze() from a new .shutdown callback. It withdraws the
object tables and evicts all resources, as hibernation already does.
kexec_in_progress is not exported to modules, so this runs on every
shutdown and reboot, not only on kexec.

With the change, on the same guest and kernel:

 - the marker in step 3 survives the modprobe (3 of 3 runs);
 - vmware.log shows the 1280x800 screen target destroyed about 0.57 s
   before "CPU reset: soft" on every kexec (6 of 6), and no screen
   target left when vmwgfx initializes in the next kernel;
 - three kexec reboots with nothing reserved and the driver loaded by
   udev, and two cold reboots, came up without errors.

This was found, reproduced and fixed with the help of an AI coding
assistant (Claude Code).

Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
Signed-off-by: Martin Minkus <martin.minkus@sonic.com>

---

Notes:
    RFC, because I am not sure vmw_pm_freeze() is the teardown you want
    here, and because of what is and is not tested:
    
    - Run-time tested only on the RHEL 10.3 kernel named above, where
      vmw_pm_freeze() and vmw_pci_driver are the same as in mainline. On
      mainline (204d9a62039b, 7.4.0) it is build tested only: x86_64
      defconfig plus DRM_VMWGFX=m, W=1, no warnings.
    - vmw_pm_freeze() returns -EBUSY when 3D resources are still active.
      That can happen when user space is still running (kexec -e,
      reboot -f), and suspend_locked is not set on this path. The test
      guest is a headless server with no 3D clients, so this is untested.
    - fbcon stays bound after the hook. I saw no problem from that. In some
      runs vmware.log shows the device back in register mode at 800x480
      between the hook and the CPU reset.
    - A crash kexec runs no shutdown callbacks. A kdump kernel that loads
      vmwgfx would still trigger the write, into the memory of the crashed
      kernel. Not tested.
    - Only the screen target table write was demonstrated. In the one run
      where I checked, the 512 pages of the old surface object table were
      not rewritten. I did not look at MOBs, contexts or shaders.
    - Should the device write to a guest-backed object table at all when
      the driver re-initializes? That half is not mine to answer. Broadcom
      support case 60138208 has the logs and memory images.
    - Probably wants Cc: stable once the approach is agreed.
    
    Separate bug found on the way, 6.12 only: unbinding the driver through
    sysfs oopses in hrtimer_active(), called by hrtimer_cancel() in
    vmw_vkms_crtc_cleanup(). The timer is only set up in
    vmw_vkms_enable_vblank(). Mainline guards this with vkms_enabled.

 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb..c419668bf 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -1607,11 +1607,23 @@ static const struct drm_driver driver = {
 	.patchlevel = VMWGFX_DRIVER_PATCHLEVEL
 };
 
+static void vmw_shutdown(struct pci_dev *pdev)
+{
+	/*
+	 * kexec does not reset the device, and the device addresses its
+	 * guest-backed objects (object tables, MOBs) by guest page number.
+	 * Withdraw them as hibernation does, or the device writes to those
+	 * pages after the next kernel has reused them.
+	 */
+	vmw_pm_freeze(&pdev->dev);
+}
+
 static struct pci_driver vmw_pci_driver = {
 	.name = VMWGFX_DRIVER_NAME,
 	.id_table = vmw_pci_id_list,
 	.probe = vmw_probe,
 	.remove = vmw_remove,
+	.shutdown = vmw_shutdown,
 	.driver = {
 		.pm = &vmw_pm_ops
 	}

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.52.1

