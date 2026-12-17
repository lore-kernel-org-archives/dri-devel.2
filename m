Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8040F606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l30iZPTp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9AB211295B;
	Fri, 18 Dec 2026 08:34:25 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D092E113436
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso740017a91.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545736; cv=none;
 d=google.com; s=arc-20260327;
 b=PfZ0rsGBnIIv2aXSjXyGlmd6WnATwcdFnKkknaM9ZXxbDepOquwlJnQhMj44cI0uXy
 JDdcGlVEllFaGbaMtiDeOlpapkGdGZZQZphUE8mVAeGZvCngt2YMD472BcmlR0Gcn9ix
 bsjYOOoNIpKKTjNWp9CN/pGyFBQ+ZC1vOtnCkvONHowmuNQ9HRQg7ZsYIyn29T9o0sRF
 HGG0pOlFiEdA2sYt2GjhP427F3KqmGqV0LZU9LciXltAzYNG63VFsIcBq0ZZHJP/MchM
 6h6IeDEIUNjZJZXc9RAsGFRc4bjYwewowF+CoLhlfAxmdVtwDVgDr481DupzZ1E85phi
 Hl/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
 fh=66LfDdvyG1f5GY24iiqWd94DzgTehdM8zhbj6LPpgbo=;
 b=OZT/YesPxolx+xv6ul0Q2ECiYR1S2pHtR/IDM/QfGZwXHDhpv+eVIaiBBgVtOmBOuU
 qGRBWaRyIFVyUCbUzRmVyUEicGB7CSyR++cT2gqEHs43XaEziMJFuGzUV9nRuwZXz9iW
 Nd+2Ygn25LLi4XkYiDeO67ES0KcgkLfBTRAvz4jfiuZBT/qES9vNkArdUO9vbN1s0LFd
 OCPsCiyd9Nhit5grM/yk/N5cZfgqFgscpvwKo3CaIG/mk+KCZGLO/5+OxTYyP/B1oWjW
 IzJ3RfEBhE18F+UK71MPYzSmuQugjqGmVU2ml7BWvYtfiBG42JSPpsLLVTccspK0NNdt
 Bzig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797545736; x=1798150536; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
 b=l30iZPTpl26EhZi5PBNj+19LIq3zWHAG2SeRzhKLIbXkJZrG4aQDuhGY8Np5N3Jbna
 ProokQPPDaaVBi7iTIqih0DOgNKQreSzkt2/4+c8aAl3cyAAdUVNGct/xOpOY94ejGpG
 3SlZhuXNSo/cZGb0dnobSwGYL7LXkbkpBTeAPE5HElF8mSCRxJBAq/pUTUc3uKV/KgEv
 XOFwb4WvftIR2C3JErwhSmZgtVgohbuoQJDueiV7a1aF4wsaXRYmAr13TC8sP8Vq/mJs
 LXikupaOeE72a3AL53rF8pTf7zgxHI7CG0BqibmpGbc1V78VwQN3LK87CIEh9NuRyY5I
 Oy0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545736; x=1798150536;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
 b=wdai963Mi8pMjt3JQCI6VR+LXcv5QnHRTD7OdwavsT08XDukeniwABMyODNmNrI0uE
 XI/Pc5AhAH47wzG3f8aAWEl3CYB9dGadK+qF3vjURKZNN+NsOqFeHecJVWkE5lxbPBxR
 x+OfMhlYnBuVIIaeqE/uIjChQMXMocOTlCUXXrEGv/dTcTVCZ9Q3TD+d2JA9Jzr8JwtA
 KHJcysHDpyntKDtNeMfOv3+uB/Xg4fRQd1FqTFgEpQJTqSuc2pLRUoc6UlNT1a4jUzEv
 1+uVxSxrgIDM6LKtKrjTh6/HUeyhmihQq10Vx1EPi+wo7RB4cqfzlKFhZbozvXl+PhFe
 +gJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHt3jdx3fLL3VR9Md+2HXq20f/6i3mIno+/zuaranxWlRi4CQKcqblyLeGMV46KBrfiSOKfI0PVGKI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKjmUw1xHkgYBOt0p9M8TZcgKxCHRH7ZlordxZPpln73blfr1s
 ruSaiMNpcL0IAxaNy010h8fNvo5tIX7qNJ0Whgvnk7JbCsC20RpbwErAwAD+0ZyYbnl1f0ah+h/
 eluJlrC/W05Hl/GjaoAGL6WRKKj6Epr0=
X-Gm-Gg: AZFdTZfhTt3kCMosyneI9bM4GmFSCRHHlXM8Q2bLEnx4BL4c8DxDjXWtTq3xz8Ikub7
 2ltBsbDlCLtz/WKkgJDJLFsMHjjLUB8008F3YO3axVPyEszI8mK3qR07zwPjd1xyYcnvD7EdjzJ
 P7b43wAlPHnRHzD4XCwa4sHGSPauqabQXXl6Os2MN1mply7fbT4/sWnFegHkA7lMvVoAtPAnl2i
 mkANRw05Mz/ZoTFBOi80a4OJAt+IU6ft4V5hzsxgpTplp4ztX7HUOv5ayH1tx1r7pWrfrPREMuC
 n8NPYs5mj7ofqJPjx07VkNDyIjr0m1fHsKXxRJTqm6IF6UtwhGszZgNJCA0uqXU5n9rLFg+pvfJ
 QN57Kgpes6M1RYfyU8jO+iAtWd1URy5CJGS+3j+0RAcBo0JSn/ru87SpVCzt08bdMiKMya1AZeV
 tOT2B7
X-Received: by 2002:a17:90b:2f0b:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b98f6decd2mr71315a91.65.1797545736284; Thu, 17 Dec 2026
 14:15:36 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:35 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:35 -0800
X-Gm-Features: Aa3M54qOCMbuAQfjCO2-MAYnsdCukMwjPE2KBxrVVaRbFYQZfN9K9YloChz2dwE
Message-ID: <CAJ5MVFKLGvT-001BqJPoSZM7cScd2mNL0PTMvj3LJCubhV8Onw@mail.gmail.com>
Subject: [PATCH 2/2] misc: fastrpc: release unused remote heap on reboot
To: Srinivas Kandagatla <srini@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>,
 Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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

fastrpc_init_reserved_mem() assigns the Audio PD reserved-memory region
to the DSP during rpmsg probe, but driver remove does not run on reboot.
If the Audio PD never received the heap address (audio_init_mem is
false), a warm reset leaves the XPU assignment in place, so the next
boot can hang when the HLOS accesses pages still owned by the DSP.

Register a reboot notifier that returns the region to the HLOS and
frees the DMA pool allocation when the Audio PD was never initialized.
If audio_init_mem is true, leave the region assigned because the DSP
may still be using it.

Detach the cached region under cctx->lock while checking
audio_init_mem, and recheck the region under the same lock in
fastrpc_init_create_static_process(), so userspace cannot start handing
the heap to the DSP while it is being returned and freed.  Unregister
the reboot notifier at the start of fastrpc_rpmsg_remove(); the blocking
reboot notifier chain serializes unregister against an in-flight
callback before teardown clears cctx->rpdev.  Register the notifier only
when remote_heap_size is non-zero, so channels without a cached remote
heap do not register an unnecessary global notifier, and unregister it
conditionally when notifier_call is set.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/misc/fastrpc.c | 56 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index a0249f101..a95c5429d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -16,6 +16,7 @@
 #include <linux/platform_device.h>
 #include <linux/sort.h>
 #include <linux/of_platform.h>
+#include <linux/reboot.h>
 #include <linux/rpmsg.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
@@ -326,6 +327,7 @@ struct fastrpc_channel_ctx {
 	u64 remote_heap_size;
 	void *remote_heap_cookie;
 	bool remote_heap_assigned;
+	struct notifier_block reboot_nb;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -1624,6 +1626,11 @@ static int
fastrpc_init_create_static_process(struct fastrpc_user *fl,
 	 * initialized memory pool.
 	 */
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		err = -ENOMEM;
+		goto err_invoke;
+	}
 	if (!cctx->audio_init_mem) {
 		pages[0].addr = cctx->remote_heap_addr;
 		pages[0].size = cctx->remote_heap_size;
@@ -2641,7 +2648,8 @@ static bool fastrpc_has_dma_pool(struct device *dev)
 }

 static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
-					 struct device *rdev)
+					 struct device *rdev,
+					 bool skip_if_used)
 {
 	unsigned long flags;
 	void *cookie;
@@ -2650,6 +2658,10 @@ static void fastrpc_release_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 	bool assigned;

 	spin_lock_irqsave(&cctx->lock, flags);
+	if (skip_if_used && cctx->audio_init_mem) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		return;
+	}
 	addr = cctx->remote_heap_addr;
 	size = cctx->remote_heap_size;
 	cookie = cctx->remote_heap_cookie;
@@ -2693,6 +2705,29 @@ static void fastrpc_release_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 			       DMA_ATTR_NO_KERNEL_MAPPING);
 }

+static int fastrpc_reboot_notify(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct fastrpc_channel_ctx *cctx = container_of(nb,
+			struct fastrpc_channel_ctx, reboot_nb);
+	struct device *rdev;
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	rdev = cctx->rpdev ? &cctx->rpdev->dev : NULL;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	/*
+	 * Driver remove does not run on reboot. When the Audio PD never
+	 * received the remote heap address, return the region to the HLOS
+	 * so a warm reset does not leave XPU-protected pages behind.
+	 */
+	if (rdev)
+		fastrpc_release_reserved_mem(cctx, rdev, true);
+
+	return NOTIFY_DONE;
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2893,6 +2928,16 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 		goto err_depopulate;
 	}

+	if (data->remote_heap_size) {
+		data->reboot_nb.notifier_call = fastrpc_reboot_notify;
+		err = register_reboot_notifier(&data->reboot_nb);
+		if (err) {
+			dev_err(rdev,
+				"failed to register reboot notifier: %d\n", err);
+			goto err_deregister_fdev;
+		}
+	}
+
 	return 0;

 err_deregister_fdev:
@@ -2914,13 +2959,13 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);

 	of_platform_depopulate(rdev);
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;

 err_free_data:
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
@@ -2933,6 +2978,9 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;

+	if (cctx->reboot_nb.notifier_call)
+		unregister_reboot_notifier(&cctx->reboot_nb);
+
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);

@@ -2946,7 +2994,7 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);

-	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev, false);

 	of_platform_depopulate(&rpdev->dev);

-- 
2.56.1
