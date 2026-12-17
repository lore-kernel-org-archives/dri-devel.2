Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7638E606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qa6AR9Ge
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05D1E112D82;
	Thu, 17 Dec 2026 08:05:10 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8012C10E980
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:11:17 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-6806ed4e83aso362284d50.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:11:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797491476; cv=none;
 d=google.com; s=arc-20260327;
 b=rBkH1SSnB/C50M2rHxWDCAlagz7CMl/72qwZ9MD7MYZsAxRo1ZD+zmpVqbTO5YXROG
 CbZa1jEekG90xm1Kb3/v1BCPCDCsckgIKxY3C92Rz6s4PVy5+veBEFecauMnbrbv+KdI
 aUOIuPwXN2VBElUc1+BaquJXYEDUZn9M/bPGcm0lOy43Kx3W29Jc8ujsy40ScVLZZMbU
 Vo244hdoKv3JENhdmDD16tu8Gu+EPxaAqeiE7TXLVdyVq/aj5RH/NJDejrOtVcaP/I6c
 XlKYM4ipurVERCYi/rS/Kiv1zL8FvSHGHdWCZPlGXO0ihKnhwLcDbRpCzPjhim627Lc5
 P8pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=gz8CEXFuX1umNxh+su5NjxtMlg4xaSiZ64c6aNqfnGs=;
 fh=Ft/2DQbE+bsT+yopNgBNfLzjV6xMhUzTHBE36x8qqIU=;
 b=sgiBV1Ktp2YTNohh1SlxRd2lcENYVID8pYMbgKxHeHY7gX5lnVKDRixVBEpiJjgmwj
 wXe7TEYmxZAEO3AKzxfY7wcfzhLVqha3V+J0Kwxdat8Anejj1Fm/DZB4T8IjIZvBuKHM
 JJLzdTngGpLIW0+v3Zwj7COPJDOB9lwXUd/T+jPCSAdQRoaDqZISXPtwQXpGCvgp38uo
 yClWMDWaX+3X6BsT1Jjj0WJwHd85d9Vsrdx7SZduZp7r3H4gC+nm3oSrqIHlxbhYVq43
 eqQvcbtkimPa+oT5HOXLA0BZpMJUtzd/x5JrIjcs28oaXJdU+FYtj+ZA5ATxXeUGzEPq
 Ab8g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797491476; x=1798096276; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gz8CEXFuX1umNxh+su5NjxtMlg4xaSiZ64c6aNqfnGs=;
 b=Qa6AR9Gex0IhNfJsDtC57ZdqYe/yVHSscS71SErZgYER9v9Piff3q3jXrHoQTHB+3L
 WSmgb+On0rfXjPCQum1uOZmmwc1XYajLG+rSM+VgskSiICUbvLx95AcxBUKrpn8v7grM
 rIhanJ8P4sS80xTjQfYsL2esHKBCk/znN9Xi5Y3s1Jim4II7w/tpAuWmRudn5RzjGtqW
 ZljJTEfQp6IBaSHNsFLdRPr74Vx1RhQJgR8DbLp84iFcQnrVjENrbKvTZonNaIoWwMKK
 P5NYqm/1d/ljjecHqPBXH7u8ZNpKsBTE92WPxAQbtmwRTphnNyOEguWFPUKZQYLrqhsU
 AsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797491476; x=1798096276;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gz8CEXFuX1umNxh+su5NjxtMlg4xaSiZ64c6aNqfnGs=;
 b=iwXwGAAm/EJC5k5JiN/R4GvhUPvFFpTowBTso1dgenmSC3xY+siGZRxtcM9qkvjP7b
 Zq9O2IFjAeV4B9b0dDwfBUri4UZhPw/xEXTjUm0J3eWNvrYAXZ7uTF1PEqdhFBAizdCh
 TRm8doJB+nEfPM3XW5sO+CeFRUaKCP/aW+JpGV83VPDEk/AW+CuTztSnTtetVDcKMj3i
 8GNRWOxMu/c4GPME+xDYKMpHb2R8xbSqj9gjoBamRyqrbAqWx7byEQVy8QiOxlsNM62U
 tv/r4VnlwgQrtWB69AF+Sfa5D2AfD2LMnFc9uJjUPOTwJaGgqHMwwMNX5f+CZ/hCGM5n
 KQYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFqi5mS7gVaDhNPVlQeGS1lMQ9PHF6Tekk7CyOcGiafjG/VqKSO2jt6V73Gwr1HVnDaIrzfS51qghY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+o8NA+D6juTn0aoAHBK51+4C8+mdAqKvqDJoyazFZawTLDGH8
 9rHWnryhDhTDPeJndUwYC+MSN+/mWeGXsrQPoFaiyKT2jedNhCXmhSZobHl2yLa1qhCcbZPHBdN
 j7AY3TWWEUDDNty26/WU/+75SXViIZs0=
X-Gm-Gg: AZFdTZegf9mRJeWphZHl3OVF8ceGSr/YmqJfuc9IH9t1WHWGxMrTfGlSsku7Q8FkFPQ
 v4z5BctqeqoxhDXWUOKsXLwv4wC4P2zFLRAKY6/fP9PgTMzsyrTQWQJ9TFayuCIUg3KhgFmiwnp
 h878mMM/QgUdCt5oShOigCqLYN27V+anyDhKGRwYi8c9nwbJ45DaTZuRUMVSIHApH69cAsOjCM/
 NRFmwg/CJ6sKzp1j0Upnzi6Sy1+k8IrHir3lGoA81+wSOX7PqE1s4g4lZOBDGs/6WIVYZ4BZk3p
 jBs7DarEc3zJlLVocP33KnQCHaCKPY3fmj3zenqyzpdCOUGfU2Mk6o2ewwvftGOX7enk9k+y6yD
 0dUoHbTRYrSyuQ/U/3sWD67q6MtpaR+tPMVrUxZWdp+/+rb/GqQge3Usk
X-Received: by 2002:a53:b44c:0:b0:67d:b155:883d with SMTP id
 956f58d0204a3-680b4efb007mr745858d50.16.1797491476184; Wed, 16 Dec 2026
 23:11:16 -0800 (PST)
Received: from 723974502065 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 23:11:15 -0800
From: Qican Ma <goonsomeway@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 23:11:15 -0800
X-Gm-Features: Aa3M54oI8RqQFY3iCX4LhvB8EyHiRacx4DwwxuNX4dC6XTKynk-xO0AKubPlAGc
Message-ID: <CA+OT+OMP34M1uhPPZrHzgUGLCiBS9qHDOcMfgrHTmeS46X8AOA@mail.gmail.com>
Subject: [PATCH] accel/amdxdna: fix use-after-free of hwctx waitqueue in job
 release
To: lizhi.hou@amd.com, mamin506@gmail.com
Cc: max.zhen@amd.com, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aie2_job_release() increments job->hwctx->job_free_cnt and then wakes
up job->hwctx->priv->job_free_wq without any synchronization against
aie2_hwctx_fini(). The fini path uses wait_event() on the counter
equality job_submit_cnt == job_free_cnt; because the increment is not
the last step of the release, the waiting side can observe the final
count through the lockless fast path of wait_event(), return, and free
hwctx->priv (and the hwctx itself in amdxdna_hwctx_destroy_rcu()) while
the releasing CPU is still inside wake_up(), which then walks the
waitqueue list and acquires the waitqueue spinlock in freed memory.

Increment the counter and issue the wakeup inside the waitqueue lock
with wake_up_locked(). This makes job_free_cnt == job_submit_cnt imply
that every job release has entered that critical section, so teardown
can drain any in-flight wakeup by acquiring and releasing the same lock
once after wait_event() returns, before freeing the waitqueue memory.

Found with an LLM-assisted code review tool and verified by inspection
on v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to
lack of AMD XDNA hardware.

Fixes: 4fd6ca90fc7f ("accel/amdxdna: Refactor hardware context destroy routine")
Cc: stable@vger.kernel.org
Signed-off-by: Qican Ma <goonsomeway@gmail.com>
---
 drivers/accel/amdxdna/aie2_ctx.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/amdxdna/aie2_ctx.c b/drivers/accel/amdxdna/aie2_ctx.c
index d3e46a0c4b3..f34ab28bdb6 100644
--- a/drivers/accel/amdxdna/aie2_ctx.c
+++ b/drivers/accel/amdxdna/aie2_ctx.c
@@ -77,12 +77,23 @@ static void aie2_cmd_put(struct amdxdna_drv_cmd *drv_cmd)
 static void aie2_job_release(struct kref *ref)
 {
 	struct amdxdna_sched_job *job;
+	wait_queue_head_t *wq;
+	unsigned long flags;

 	job = container_of(ref, struct amdxdna_sched_job, refcnt);
+	wq = &job->hwctx->priv->job_free_wq;

 	amdxdna_sched_job_cleanup(job);
+	/* Paired with aie2_hwctx_fini(): incrementing the counter inside
+	 * the waitqueue lock makes job_free_cnt == job_submit_cnt imply
+	 * that every job release has entered this critical section, so
+	 * teardown can drain the in-flight wakeups by acquiring the same
+	 * lock once before freeing the waitqueue.
+	 */
+	spin_lock_irqsave(&wq->lock, flags);
 	atomic64_inc(&job->hwctx->job_free_cnt);
-	wake_up(&job->hwctx->priv->job_free_wq);
+	wake_up_locked(wq);
+	spin_unlock_irqrestore(&wq->lock, flags);
 	if (job->out_fence)
 		dma_fence_put(job->out_fence);
 	if (job->drv_cmd)
@@ -897,6 +908,18 @@ void aie2_hwctx_fini(struct amdxdna_hwctx *hwctx)
 	wait_event(hwctx->priv->job_free_wq,
 		   atomic64_read(&hwctx->job_submit_cnt) ==
 		   atomic64_read(&hwctx->job_free_cnt));
+
+	/* The counter comparison above is only a point-in-time check:
+	 * the last aie2_job_release() increments job_free_cnt before it
+	 * has finished waking up this waitqueue, and wait_event() may
+	 * observe the final count without ever touching the waitqueue
+	 * lock. Acquire and release the lock once so that any in-flight
+	 * wake_up_locked() has completed before the waitqueue memory is
+	 * freed below.
+	 */
+	spin_lock_irq(&hwctx->priv->job_free_wq.lock);
+	spin_unlock_irq(&hwctx->priv->job_free_wq.lock);
+
 	mutex_lock(&xdna->dev_lock);

 	aie2_hwctx_sched_free(ndev, hwctx->priv->sched);
-- 
2.54.0 (Apple Git-157)
