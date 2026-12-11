Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282D7606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xr+fk9rE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CBEA1134CC;
	Fri, 11 Dec 2026 15:45:00 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9EF11134CC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:44:54 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e12426e874so82948b3a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797003894; x=1797608694; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=k4PODutta/WlRBg4JGVRqkqlfPDq41ytPrGN5kIu+Pc=;
 b=Xr+fk9rE/vryBGcC7dOQqgOEm01tGqSHrXZD3KV3+UufkI/CvPheJJY/vt9phs/S3O
 hfJnfk1z02tvJ+gBRtauXGA51eO5aRQ91sCCntO9jIXgZn5FNZDiE+oYthtVNeNK9Y/e
 ibr9ozVSfcg4+oMNNDVyk3eUZt+0YdsuM8DPfTPqokmB+yW05EC/A5wUPeHbFKaXflao
 EIKvZshQQBd3+iiIpn0SnBm+uIkz+V/DqNEn8WARlUDNzQWgVt3PY2bndxCCkX/+cfu9
 fef6DlRhOhsbVVIDTQBXzBZV/VmnfbyL1Meiuxbh7zWYB8TBg5R/SnrYt3PSgQ6xonzG
 IzAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797003894; x=1797608694;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k4PODutta/WlRBg4JGVRqkqlfPDq41ytPrGN5kIu+Pc=;
 b=ljlfZlf1+3SHD6mX1c1GOW1hu2g5ojH58w/yE3bRl5LWRWvEtcSIWCEH7niWIzYzHk
 zn5Gw0rAgMTevA3fM4Q8LapwD3BW4nhkgC79lBgso1iEEfv+CTIg6wmiFMZrdhNFfy7V
 RIEZnnijWejdFCiSzEqE/2KA2P735YKq4pLULojnW2pCCk09PHHNbAITggyjFKokk9Rz
 u2582KTVMdUoKtR0E7NS+dB/kjrU7gaRIQzRh9ShG3roZ41OVBI0Q4hjRebgOnC6Knj6
 q7my5xGpQRipNaHk0aQIRFnxiIXXcAaRpaFcPLFr6hJ+cYW2L3vDWFk3y4YXhThX642R
 vVLw==
X-Forwarded-Encrypted: i=1;
 AL+hErE/zhuAj4iOE1Bb/ITMNrWcKxbXgxWB5qJhZh3yMEwyqmjwubIys3TUiA0zmD/Z7iG2c7sm+zyr4d4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEOix/jeQXfK21iZGx5VFcrTEjEeIGzxiwuYWi9Z7OP22DqZEzM
 BFK99oWanXUimVFF7kbaMA5J+pJhaY+g6RthJTN1eDIjO0r//x8qec4u
X-Gm-Gg: AZFdTZftCOoFq4++R8I1xXQomBOFOYYZWw+2W5DUab7PXTd3lXfpcled13l0QfkWBk0
 P5XOb3zWZl9S3wk40A8zC0Z+bUbM1EE28p4l1uy3YrhWV18dHiLdjrqMZXTzsETo1EzYp0wIUXx
 1Xdr+MGRNdLFuqQkvatw46AmMi+Q+5apPK/qGRYUqa8EKdmp+H4liE2/gBeESDRZnlgOP10uAOw
 dsSDcCW5HJ2wzJBBdMcc6DVvN/p3wIadwffGCAhPoTPVsikYQLLQMtalrD6zjQB6PdEKGhChKK7
 vl4+px+u+qMZqG07h/WnRaD07Dak4gvAYKFrb3nhBGGTsN8HfTBXx6/pGiQL7YsLB9UOs+7g08y
 3PXlf415HgkS6CZRLF0a7PKJibTSNqxwB1DMC8oh84vWba33r1DvHpKYmfYk9AJVBDGzZLwTCAt
 fQqsLr5qim4xqIa+S2P7ErcilL1SRyFC6u+qJ1xYfT3TZn56rf0srxYikCNGYv8Y1kp6vUErD3h
 87pIJO59/L7x+YYUUE5ar7PScnGVbTwf37jm1zYwVdkAhPabq84XIU5P/W/S0U1WpwZCHDajDJu
 N4Qf37jMlq68Q9KoTZQHytPa+Q==
X-Received: by 2002:a17:90b:46:b0:3b4:f23:43f6 with SMTP id
 98e67ed59e1d1-3b8ba8a0c8emr3816124a91.4.1797003894144; 
 Fri, 11 Dec 2026 07:44:54 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bea50206sm4305930a91.0.2026.12.11.07.44.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:44:53 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/habanalabs: Fix pointer wraparound in CQ and TS offset
 validation
Date: Fri, 11 Dec 2026 23:44:49 +0800
Message-ID: <20261211154449.3721432-1-wirsbf@gmail.com>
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

validate_and_get_ts_record(), _hl_interrupt_ts_reg_ioctl(), and
_hl_interrupt_wait_ioctl() add user-supplied 64-bit offsets (ts_offset
and cq_offset) directly to kernel pointers before comparing against the
end of the buffer. A large u64 offset wraps around the 64-bit address
space and bypasses the bounds check, allowing out-of-bounds kernel memory
reads and writes via DRM_IOCTL_HL_WAIT_CS. In addition,
set_record_cq_info() silently truncates the u64 cq_offset to u32.

Fix this by comparing the u64 offsets directly against the maximum
element counts before any pointer arithmetic, widening
set_record_cq_info() to take u64 cq_offset, and logging the maximum
element count instead of the raw kernel end pointer ts_cb_last.

Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
Fixes: d64a29af120e ("habanalabs: add validity check for cq counter offset")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 .../habanalabs/common/command_submission.c    | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/accel/habanalabs/common/command_submission.c b/drivers/accel/habanalabs/common/command_submission.c
index ba4257bda..a6cbb3adc 100644
--- a/drivers/accel/habanalabs/common/command_submission.c
+++ b/drivers/accel/habanalabs/common/command_submission.c
@@ -3212,7 +3212,7 @@ static int hl_cs_wait_ioctl(struct hl_fpriv *hpriv, void *data)
 }
 
 static inline void set_record_cq_info(struct hl_user_pending_interrupt *record,
-					struct hl_cb *cq_cb, u32 cq_offset, u32 target_value)
+					struct hl_cb *cq_cb, u64 cq_offset, u32 target_value)
 {
 	record->ts_reg_info.cq_cb = cq_cb;
 	record->cq_kernel_addr = (u64 *) cq_cb->kernel_address + cq_offset;
@@ -3223,20 +3223,19 @@ static int validate_and_get_ts_record(struct device *dev,
 					struct hl_ts_buff *ts_buff, u64 ts_offset,
 					struct hl_user_pending_interrupt **req_event_record)
 {
-	struct hl_user_pending_interrupt *ts_cb_last;
-
-	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-						ts_offset;
-	ts_cb_last = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-			(ts_buff->kernel_buff_size / sizeof(struct hl_user_pending_interrupt));
+	u64 max_ts_offset = ts_buff->kernel_buff_size /
+				sizeof(struct hl_user_pending_interrupt);
 
 	/* Validate ts_offset not exceeding last max */
-	if (*req_event_record >= ts_cb_last) {
-		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(0x%llx)\n",
-				ts_offset, (u64)(uintptr_t)ts_cb_last);
+	if (ts_offset >= max_ts_offset) {
+		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(%llu)\n",
+			ts_offset, max_ts_offset);
 		return -EINVAL;
 	}
 
+	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
+						ts_offset;
+
 	return 0;
 }
 
@@ -3331,8 +3330,7 @@ static int _hl_interrupt_ts_reg_ioctl(struct hl_device *hdev, struct hl_ctx *ctx
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
@@ -3404,8 +3402,7 @@ static int _hl_interrupt_wait_ioctl(struct hl_device *hdev, struct hl_ctx *ctx,
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
-- 
2.56.1

