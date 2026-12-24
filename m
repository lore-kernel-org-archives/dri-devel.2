Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A92606A686
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frW/iUDS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1496E10EB85;
	Thu, 24 Dec 2026 01:36:12 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C74E10EA2F
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:35:59 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38d03109f4cso3988652eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798076158; x=1798680958; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
 b=frW/iUDSREMA+pG/HX5a1A669GZZAzXjAKNOzFlWr56/NzQYZ8KyvsCWnqW7QO7E50
 TfBOIMyAyhMMPFYhVafuw81iTNswamDeyTCOcrxDwHX78U4HawLF8V7DbkDO7HOOKy0c
 Y+HlyKrQ7Xbona/A1NKbZHgdfjuqg+OKegb9e827nToDg5fRqO4NvtlQSvIAiIZ+3P1a
 CsCt+HrzY9GL1o7TE931kUpOBUuJb/ui2vYqr8NmrxjIZnibPrQgnL1l5vcmvjJTeYar
 7CIXxFIz7MKGEh3mW5RoFvbu5pT2D3nd8j7WfiUP2nuloA+h/+XGkZR4MeOZXUXLFom/
 SYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798076158; x=1798680958;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pIuCSs6wmnAAuBM8jDUJV3C4vtclq7a/9h6A+NejAlI=;
 b=Z5qzAuxaYlpyC5KEsrjYJmy/34G7ZYBQ3snEY6ZiEEnBZbsiRUG77GkAGs1yGK2A+h
 6+HtbWSHzFrMmbv7P0hmRGckcXl7sfWrarVIkpOtTr5eecbGY+H7+Bx9Rykh4UIzINKp
 zJNN7Qi1lw3GPvA6FCFhviWe799MouDI0iEetITdPd3V6Ajqj3r7gbjHW13EoeiZ9H2P
 uj7KRfTRMYGrcEn0nHivvhl3CtEuu68SqIGU+wQ4Axy28WctHLuhD28c2tIRMv8lVjMH
 /ioflzCDkrkcf8HWuIFeaWJcRCzCkwuKtg4SmA8tzLi668Vx3+MmPnk1PLFbJWsBoBjN
 PxNg==
X-Gm-Message-State: AB4q+uGmw4BonE6dYev3jLH60r6nz8gLEtu3t20WYPMVimmEJyF0iKHL
 Gms6FnvKrjcYDNJ2ZiH62YAJh5RzPMWUzbRbVuhaWjdQ4DDaRr+7INeB
X-Gm-Gg: AZFdTZd/NM4QUGtrwhZ2F8NpGQ2pKdMqr36UcW0yFMmEa4QmNLjVGl23xtaMKpM4k8O
 MZovM7wmQEirhFE3zt2aQKjuLTJ180Pu6nhAiWZUPTZ0isgLU0CLOWIjzdQFDetnFvLdU2vJ6AA
 jGieq/vi0Hv1RrQr5fQwRdpd5btW3xXlXRJw7/CcALMkSKP6ktxAxSYTiqGiX7EO+Fie8S5j/Lv
 Gfx6oNrl301FgRoDEKjp4SLdMidRAu0DrcRgw2Rfcq1fmkYAOwNa3T59el8KDySbaoFv0ocOib/
 9WfcECOO1f3/eCVfIGyQrhwHtvgCUlb2y+Ah7atfq/Jp5NQJjQQhZxOjTAfB8Z23ZwkMZhQOHWr
 QQBz5ttvKzPbAMnystiVuOvKfo9qZPzZqiM/Rhp7rkutCs94nYYI/faMOmwA1h4qgGba4NUX9hH
 C3+R7Q+b0UZLsmGUSWXez74yWivu6rEkJZyXlEvWYIzbM7A/PVIlIcsgGgvEJGFwCAvBJIps7BD
 qSrPm16Bqs2QS6DKI0fAPrWFkhfFmy/kmpc5h+JJNLHRKYKkJ5Gz0GIqOvnCqGEEkoHf64De559
 vqohvt1fOBqMU6gtDrKKW9NaN4NX6EtDSYKOCydLanY9SvyWoqE2VtK3ee8=
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id
 5a478bee46e88-38b148088dbmr11459448eec.4.1798076158432; 
 Wed, 23 Dec 2026 17:35:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm46071250eec.17.2026.12.23.17.35.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 17:35:58 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: sumit.semwal@linaro.org,
	christian.koenig@amd.com,
	phasta@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>,
 syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Subject: [PATCH] dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling
 timeline
Date: Wed, 23 Dec 2026 22:35:52 -0300
Message-ID: <20261224013552.137142-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A thread dropping the last reference to a sync_pt decrements
pt->base.refcount to zero and enters timeline_fence_release(), where it
waits to acquire obj->lock before removing the point from obj->pt_list.

If sync_timeline_signal() (or sw_sync_debugfs_release()) acquires
obj->lock first, it still sees the dead sync_pt on obj->pt_list.
Calling dma_fence_get() unconditionally triggers a refcount_t
addition-on-zero / use-after-free warning and crash.

Use dma_fence_get_rcu() in sync_timeline_signal() and
sw_sync_debugfs_release() to skip points whose refcount has already
reached zero, and release the acquired references outside obj->lock.

Verified with the syzbot reproducer under KASAN in QEMU/KVM (crashed in
0.006s unpatched; completed 100/100 epochs / 100,000 rounds with zero
errors after the fix).

Reported-by: syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cba1a1f459230395a076
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/dma-buf/sw_sync.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/sw_sync.c b/drivers/dma-buf/sw_sync.c
index 8df20b0218a9ee..dc93494a7eaa8f 100644
--- a/drivers/dma-buf/sw_sync.c
+++ b/drivers/dma-buf/sw_sync.c
@@ -221,7 +221,8 @@ static void sync_timeline_signal(struct sync_timeline *obj, unsigned int inc)
 		if (!timeline_fence_signaled(&pt->base))
 			break;
 
-		dma_fence_get(&pt->base);
+		if (!dma_fence_get_rcu(&pt->base))
+			continue;
 
 		list_move_tail(&pt->link, &signalled);
 		rb_erase(&pt->node, &obj->pt_tree);
@@ -326,17 +327,29 @@ static int sw_sync_debugfs_open(struct inode *inode, struct file *file)
 static int sw_sync_debugfs_release(struct inode *inode, struct file *file)
 {
 	struct sync_timeline *obj = file->private_data;
+	LIST_HEAD(signalled);
 	struct sync_pt *pt, *next;
 
 	spin_lock_irq(&obj->lock);
 
 	list_for_each_entry_safe(pt, next, &obj->pt_list, link) {
+		if (!dma_fence_get_rcu(&pt->base))
+			continue;
+
+		list_move_tail(&pt->link, &signalled);
+		rb_erase(&pt->node, &obj->pt_tree);
+
 		dma_fence_set_error(&pt->base, -ENOENT);
 		dma_fence_signal_locked(&pt->base);
 	}
 
 	spin_unlock_irq(&obj->lock);
 
+	list_for_each_entry_safe(pt, next, &signalled, link) {
+		list_del_init(&pt->link);
+		dma_fence_put(&pt->base);
+	}
+
 	sync_timeline_put(obj);
 	return 0;
 }
-- 
2.56.1

