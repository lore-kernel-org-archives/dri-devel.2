Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD433606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS2Fl9Jy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5C6B10F89E;
	Mon, 14 Dec 2026 17:24:08 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8478510E52B
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:19:24 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so3563275e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797157163; x=1797761963; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ETmYbnss3EwNlKKo0K6JWXSsnFJdP3lMY5wOKdllCGU=;
 b=CS2Fl9JyWerIZ1Uu08Qa3SBCgj5mEltp5S8M+GSJ7XqpkKobFFBgyoRgaUlenDodsl
 lZPnOIb9vyjwzYvxtZKKF/verBOXJLbEUEh6w5Gudb8ptwYOP2zxAzTwa5hsIi5DP3u8
 zMhIBOW2/jgvhSw8IXlt7AwskHHoTFq7kJIYG6d8xWLsgVievs+rC8dpwF5quhxl2ind
 cGH6m2kIuVRfljdbUNLNEsP88ek0oHw8BNn2BnOgkVNiwOHA9OVBxHzCRo6yUFGUcwzG
 nna+zeg+ETNkQtTm11CpX6s57wx0+9W7cb7Wgu/JmoNl1AeEGj7dqjFdI9cvo7S3UfWb
 QNSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797157163; x=1797761963;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ETmYbnss3EwNlKKo0K6JWXSsnFJdP3lMY5wOKdllCGU=;
 b=aGPMnGHJ7bmG/Y45W6lwFPSGwgfC23Yo/xk7eDrl/g55L53kxyQencfPnBDUcDfMcn
 0moXUIpKtb/5F1cjR112Ax4+sLbL6mtLaNr+VEh/67PYoVvjOiP4NKlR8+Bzr095mfkJ
 WmSUk5rQfRdNSYq4ZUwpUOsysl5mQWp5og2kKl/0YIXitjn1nAWNWCvUZ6iY1gw8Z9ua
 rbmrR9k+6U69NQLyo0oyF9n0JoCmXx83a52ck/JLmWZHDVva3xLK7zFXYDI+E5FcY15D
 33QQxTggdPM8P4KCWVT1zhJNIPu3sKElJcuSVc+B/i4RVKl5GTJukvRngFroGa9ovPJX
 5PYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFM6S2SwKQPzNSLx7YKnzTXpfL6rnSfKHaKgsGRYsHoPoblX7UKju2Et6lVfv9tkPP82Tp23oUKYO4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+U0X7kq7yClrMH1agrcj8pmmOJjCrkc868EaXUoqlNYgKHZe4a
 3YJphifUiptZCLY165vXwRZa+X7a3UFr7PIS4DF3+MSoOGUfygH/0xpQ
X-Gm-Gg: AZFdTZf0R8sjCXzZd5EXtI5gD1nCUv/aV3S9AvXeNByz2hT0cskUhC4Sb0i+q2vspPp
 s6K9e4QywpeVbdPciyZQu7LImb8srpME+eQGHV9JnkybW9RqTTJmuTpz1CeieFMZaKTannwAXvP
 brZJXV1rdaIF2wz7krds9+sKWg4rPr0mdfcD25be/kBq0TeozbH1LK1Ibk1ATE/ym9Wh7GLfxxy
 nT1Qg13FIRzJ3NTLpPcjpRUdrqvabg9mUZVKgWyWLRXDtrgGZhBA6QOA7Y1SfpJ5ScmVLDvXaWG
 GUlX0hpKxi8HCcboSUOsfzwuSihcwONBS0fPmcvNlHhSTCj5qYg4FpJbjXxqlnysJhvkyYyWSVk
 j5vhSnsra/7icv3RHGgZZ2hLl0hHAMPHNO91mZuMGeZvxVnDf7ZmONBso16URLV5yxtSBWU8iYu
 ke+VtChSWs9qHcqpIGFlNRZRSCwQgRsc0TP0xeW1GEwE2oLHu8ta7HvC4GNE4+nwK9L78CtaCDL
 9A33ayeIWAKucS1w5JcxPbpZSjRwNzYqhcDlyo8NIURStaAZRkfQhwjXEIGI8646JY17xP1xYTM
 Myj5edNQtVpxW8bDMyvUqufcDDvTnkcmkjmwEyCoR7KlDBjFsjko2qj/07ohlahqy/qPHkyJrg=
 =
X-Received: by 2002:a05:600c:5247:b0:4bc:e426:9550 with SMTP id
 5b1f17b1804b1-4bce426981fmr25372275e9.26.1797157162668; 
 Sun, 13 Dec 2026 02:19:22 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2093e1sm2698983f8f.20.2026.12.13.02.19.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:19:22 -0800 (PST)
From: zzz4android@gmail.com
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ian Forbes <ian.forbes@broadcom.com>,
 Thomas Hellstrom <thellstrom@vmware.com>, Sinclair Yeh <syeh@vmware.com>,
 Peter Zmanovsky <zzz4android@gmail.com>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, lvc-project@linuxtesting.org
Subject: [PATCH] drm/vmwgfx: Propagate vmw_cmdbuf_cur_flush() error in
 vmw_cmdbuf_idle()
Date: Sun, 13 Dec 2026 15:19:19 +0500
Message-ID: <20261213101919.4488-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

From: Peter Zmanovsky <zzz4android@gmail.com>

vmw_cmdbuf_idle() flushes the current command buffer before waiting for
the command buffer manager to become idle, but the return value of
vmw_cmdbuf_cur_flush() is stored in ret and then unconditionally
overwritten by the result of wait_event_*_timeout().

With interruptible == true, vmw_cmdbuf_cur_flush() returns -ERESTARTSYS
if mutex_lock_interruptible() on man->cur_mutex is interrupted by a
signal. In that case the current command buffer is not moved to the
submitted queue, yet vmw_cmdbuf_idle() still waits on
vmw_cmdbuf_man_idle(), which does not take man->cur into account. If
the context queues happen to be empty, the manager is reported idle and
0 is returned while unsubmitted commands are still pending in man->cur,
and the interruption is never reported to the caller.

The only interruptible caller chain is the overlay ioctl:
vmw_overlay_ioctl() -> vmw_overlay_stop() -> vmw_overlay_send_stop()
-> vmw_fallback_wait() -> vmw_cmdbuf_idle(). There a spurious 0 makes
vmw_overlay_send_stop() retry the command reservation instead of
returning -ERESTARTSYS to userspace.

Return the error from vmw_cmdbuf_cur_flush() before registering the
waiter, so the waiter add/remove calls stay balanced and callers see
the interruption. Non-interruptible callers are unaffected, since
mutex_lock() cannot fail. Document the additional return value in the
kernel-doc comment.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 3eab3d9eef65 ("drm/vmwgfx: Add command buffer support v3")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
index f45d93e8c1c8..fbc2aa4efc89 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cmdbuf.c
@@ -717,7 +717,8 @@ int vmw_cmdbuf_cur_flush(struct vmw_cmdbuf_man *man,
  *
  * Wait until the command buffer manager has processed all command buffers,
  * or until a timeout occurs. If a timeout occurs, the function will return
- * -EBUSY.
+ * -EBUSY. If @interruptible is true, the function may also return
+ * -ERESTARTSYS if interrupted while flushing the current command buffer.
  */
 int vmw_cmdbuf_idle(struct vmw_cmdbuf_man *man, bool interruptible,
 		    unsigned long timeout)
@@ -725,6 +726,9 @@ int vmw_cmdbuf_idle(struct vmw_cmdbuf_man *man, bool interruptible,
 	int ret;
 
 	ret = vmw_cmdbuf_cur_flush(man, interruptible);
+	if (ret)
+		return ret;
+
 	vmw_generic_waiter_add(man->dev_priv,
 			       SVGA_IRQFLAG_COMMAND_BUFFER,
 			       &man->dev_priv->cmdbuf_waiters);
-- 
2.43.0

