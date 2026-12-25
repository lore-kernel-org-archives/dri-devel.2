Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365E7606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwcKzCjl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6F4310E035;
	Fri, 25 Dec 2026 23:00:24 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EA5F10E035
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:00:18 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38acbc73b74so3743072eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798239617; x=1798844417; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RDZS4QmXdIDU5zEzvHJkch1lDXe6Pg3pgkgghUQbjpY=;
 b=BwcKzCjlqhViadd/9mU9SwGeW/wf2iUi1B36icNBn7lK1HBYVsy9EJguvKZsgrCWmr
 f0uFjlMOCTPRuxETIa9Om2epaunvoWgnbJTAAiYupBlejL2O5SIvhKvC4tBek1FaWuJU
 Hci3lX8W8dHPioLRPwaLPo2aPD62bmaaAIOls20dGpLmuiMOxoFF0+qF23mdn1RtE5ub
 zw0QJID2Omo1G8SPqIhX3WvhIqD9aTbZktCpOJtg472e/163k+KCl5SC879tjO3yA/im
 noxq2XdUmbUTjrDE8EuYufiK+9aa7AnpUj5HaB7C0WuPIW4mO4usN/JF5NigwUAl2Bjo
 /4pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798239617; x=1798844417;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RDZS4QmXdIDU5zEzvHJkch1lDXe6Pg3pgkgghUQbjpY=;
 b=V+hgiDY/oJe0RYxzKluCYCDrLhjO1Us56ofn1qO783stYA6JMiehQURypeRd+NCfDW
 efRLuoUtlRzZNpyDGp+5S49T3fp0YhQuW8Yd7hlAvpTAKZukEOI5d9qZIK0m0zh9G8uM
 KPincajCPM0E+c74ZMhH7Lth832bRvjZk2rR3kfYOgTWC5EJVMEzfFOPY8jfJP0W28es
 T0DnQvPxs3XvpDNG9co6b3slys1kuKjSS0yQg/weU9HJk/gSpetrlBHF5EIdYSVBfZFo
 62fD1Q+4VRA6quYacVfQokZnb7c3pCcnZCTAzDMXbI0vxQKCAqDxKlkrYTfB+nucx3HS
 LbvA==
X-Gm-Message-State: AB4q+uEYsaI/QgXQbVC2zQqxAqujTnJmG9r5brGTn1gxsB+EjoOKDKGd
 uRmDrrogKLQG82KHsLRDGwejfauf96DJ/BK66JGdDrjXWEn2BAQB6Gfa
X-Gm-Gg: AZFdTZe8n9CJQvBMaRDniwpWE2i2+OgnJYxH5hKC74pQeRMAjwHbciPKU3kTM4bCR2L
 wXbUWGAjL+/V70TGJwn1WffTOO+6AlxD8GLRSOMbnmGgwVXSdHdLRePm+lIcHGgdIc4BbboES/C
 8DiyOfARNpFull8xcQ06HJsIdknha4ten1CNQ/j8YbCbzgDlc3z96Qvj1Je7Hic/wCvYOHSmzxQ
 q+psB/kXaSOn8AZAoaPzfsPuKAq1zsVEC9ggXQkSp3wZWXRJ34NDiRK9EUQwAoHPETOxK2MmENb
 BU56GmbpS2wPotC5BdrQ1v/Oy8bsGK4v/8fdaPWzV/gOA1/vHyjuZ23H0NO4yKXn+ak9J64c6pX
 VOQC5qr7X8K7I4cpOmpH4Q2CT1MsaqtI1QGNPR3v05vX9BdEnFZOaHxi2c8/+arFG4UUvXI87H8
 uL3k7g7MY0Y3svaNJKdo4i/uBhn890nulhFfoHx9RwP+gqkYJPKfVKNgsbD3stpnGchFrDVXfZb
 fnLzbjJxeI+XB6z3gRh0SMNLM8UFjcQkztPaoF+8Bji+6vTJycmDRx2A79+fwpNYB13sVIIYV5p
 zInbV2MFrCn645JmLcfmBkpEAgnX8CIAa/5UoNEq5KdyCPz/oItpC1z8F1zHyTbAasLrhkxv4RC
 50pEF
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id
 a92af1059eb24-1c9b9c97489mr12340882c88.5.1798239617054; 
 Fri, 25 Dec 2026 15:00:17 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c16074af22sm61189486c88.14.2026.12.25.15.00.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:00:16 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: christian.koenig@amd.com,
	phasta@kernel.org
Cc: dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>,
 syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Subject: [PATCH v2] dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling
 timeline
Date: Fri, 25 Dec 2026 20:00:05 -0300
Message-ID: <20261225230005.13541-1-muniquefeitoz4@gmail.com>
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

If sync_timeline_signal() acquires obj->lock first, it still sees the
dead sync_pt on obj->pt_list, and calling dma_fence_get()
unconditionally triggers a refcount_t addition-on-zero / use-after-free
warning and crash.

Similarly, sw_sync_debugfs_release() called dma_fence_set_error() and
dma_fence_signal_locked() directly under obj->lock without checking the
refcount or deferring dma_fence_put() outside the lock, risking a
recursive obj->lock deadlock or signaling a zero-refcount fence.

Use dma_fence_get_rcu() in both sync_timeline_signal() and
sw_sync_debugfs_release(). When a point's refcount has already reached
zero, unlink it from obj->pt_list and obj->pt_tree under obj->lock and
skip it; otherwise move it to a local list and release the acquired
references after dropping obj->lock.

Fixes: e531fdb5cd5e ("dma-buf/sw_sync: Avoid recursive lock during fence signal")
Fixes: ea4d5a270b57 ("dma-buf/sw_sync: force signal all unsignaled fences on dying timeline")
Reported-by: syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cba1a1f459230395a076
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
Changes in v2:
- Unlink zero-refcount sync_pt entries from obj->pt_list and
  obj->pt_tree when dma_fence_get_rcu() fails.
- Clarify the sw_sync_debugfs_release() changes in the commit message
  and add Fixes tags.
 drivers/dma-buf/sw_sync.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/sw_sync.c b/drivers/dma-buf/sw_sync.c
index 8df20b0218a9ee..109e9889ce8bc0 100644
--- a/drivers/dma-buf/sw_sync.c
+++ b/drivers/dma-buf/sw_sync.c
@@ -221,7 +221,11 @@ static void sync_timeline_signal(struct sync_timeline *obj, unsigned int inc)
 		if (!timeline_fence_signaled(&pt->base))
 			break;
 
-		dma_fence_get(&pt->base);
+		if (!dma_fence_get_rcu(&pt->base)) {
+			list_del_init(&pt->link);
+			rb_erase(&pt->node, &obj->pt_tree);
+			continue;
+		}
 
 		list_move_tail(&pt->link, &signalled);
 		rb_erase(&pt->node, &obj->pt_tree);
@@ -326,17 +330,32 @@ static int sw_sync_debugfs_open(struct inode *inode, struct file *file)
 static int sw_sync_debugfs_release(struct inode *inode, struct file *file)
 {
 	struct sync_timeline *obj = file->private_data;
+	LIST_HEAD(signalled);
 	struct sync_pt *pt, *next;
 
 	spin_lock_irq(&obj->lock);
 
 	list_for_each_entry_safe(pt, next, &obj->pt_list, link) {
+		if (!dma_fence_get_rcu(&pt->base)) {
+			list_del_init(&pt->link);
+			rb_erase(&pt->node, &obj->pt_tree);
+			continue;
+		}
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

