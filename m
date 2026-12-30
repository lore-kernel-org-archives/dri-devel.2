Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7C3606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gnTgErlF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98E8010E00C;
	Wed, 30 Dec 2026 15:55:41 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8122D10E00C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:55:35 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f7eac4cf53so5398915ad.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798646135; x=1799250935; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jWvHMhQ6aaRPHgXyrXQj7GbGtWMu/TiCFK/53bkKSKk=;
 b=gnTgErlFKrl3R45NqT1z1CjDD5/JX4CTup9ZPIIsYtZMQAH70flMF5bR9//vyOQLSA
 gcDuVuWw535QO+hbhLkERb3E/crLmtAJBjs8yRH5jg8NCzxtsphqQiiX7eYSAPlGihkm
 n3dXsR/mrZuNL9GIyFnBmdxV8yy3LulDyd+JPAvuMy8nskuqyL/kuWgHaWP/WjXuF0mA
 DEc/yA+jRc78b0J+s7efwK2XCdpgkOzUtAc7Sdw2iBf3kG/GoyXAXIQbUCbBLU+OSWhB
 fHzNboNXzaA88oM3/dWikgCvkR5RBt2QvNnnatXlxMuL1j+4BuHHKaIVwRkXNeVzlIQt
 RhiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646135; x=1799250935;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jWvHMhQ6aaRPHgXyrXQj7GbGtWMu/TiCFK/53bkKSKk=;
 b=GC26q69rxp3FCt3Z/3gnPDmAwTflUzptscOVhToZN4CjG7cPoZvAhsixQzlirqTi0b
 5f8NVywOGOj+hMRkKaCV6L67RSOYiprK+J+FZzDrYLl0nk7GawmKEN0rB4ecaHZ7ky3V
 A6UCrjUXQcHYzOuEBEjM1P4iFVYWKLFAvTJvu0euNuuybgsodJGd66RGpTt0C7IUPdm2
 9aEktcJxRKojWv/74TQCIuVpDOJ+CEwTs0TX2W8Ojxask88eCUEk0Xfm40ZLjPOKBeXN
 3CFijjDbxGjvULe8YYnrLjgOFypreCb2kqNbvgDhXD2cCKwzGLHmy6rT+6VENAb3JC3/
 /gBA==
X-Forwarded-Encrypted: i=1;
 AL+hErF4C24SBMjIpdd3MO27TI/75Hf6E/6zeG8uP/nEPEc8wYI0E6LJeYWRPYjy3WR+GiRH7FJPQYgR/ko=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEfjec6d/DI+3muFpMO+4qI8oz5oO5ElBPLOoRbFnE/3yZBKgK3
 lVfgCDH81BxrinK5kVe+UO/nwFwd78ojAUplei1NQJR98BvufkWbNt4r/XwVMCoT
X-Gm-Gg: AZFdTZcFcgnzvbyap6P6BSl+pCqd0xMtRRytJmEgXZUhP2CGyKvrsgwqJFANHlwvZ6p
 Ccp2ZVXZ+0DqCkY/J5A8fw4ke6eVoD9DZeegCqVDTrM1LVLkZbT5QlG75lqHPZASfnLW/tsChSV
 T8F8LudakdVKpClsF/U9811JmqeKtucYiff7/0x7vwceMGuO+SbSKspqGdNv12mS293fV0TSQbx
 9HpoYz+18HIrIewc8qOZylwUDSSkLcMeHizFIROqrqjAwCmSlHe9W04Le/UbVn+Fr01r/dBYc6c
 YK7TrjDLsZ3RGPB6l3ipqQPsYk40JnPX9jZjcnh/Ah07dIH+YjpNJ4T7xxS9qZnZ8KPOsNT7ntY
 2l2+Sjv7U1DgCDdhX/vCSkm3D9g5lkMnU+WoJb5kP0y46/XD3PW4dx/Gojuqbc+/JKHHm30BC61
 8Ji5XKfFq2DwYkXjG5YFFg2qcDSxxFSSIzyO3+NOrYaUu//K+OAzgeXDSWCxZlY8RB1qqvPXBw1
 oE5s3sfFwxdJVn8jTfqf7ucMM79N5WAoRzBcIhTlWw33/fIlpeQTFFPppX+e3yw67RhJ2Eg3sYh
 QSja9OVzulAAQ4CdVieX5AZbBKW+V2RRYGxD/LUX6sfWaf0=
X-Received: by 2002:a17:903:32cc:b0:2f7:2bb0:95e7 with SMTP id
 d9443c01a7336-2f771b01ebamr365133735ad.0.1798646134947; 
 Wed, 30 Dec 2026 07:55:34 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f84fadcdeesm42862665ad.71.2026.12.30.07.55.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:55:34 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/habanalabs: Fix pointer wraparound in CQ and TS
 offset validation
Date: Wed, 30 Dec 2026 23:55:30 +0800
Message-ID: <20261230155530.2082714-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
set_record_cq_info() to take u64 cq_offset, and logging the record
count instead of the raw kernel end pointer ts_cb_last.

Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
Fixes: d64a29af120e ("habanalabs: add validity check for cq counter offset")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v2:
- Rename max_ts_offset to num_ts_records (Konstantin Sinyuk).
- Reword the dev_err() message to report the out-of-range TS index and
  record count, and drop the redundant comment above the check
  (Konstantin Sinyuk).
- Link to v1: https://lore.kernel.org/dri-devel/20261211154449.3721432-1-wirsbf@gmail.com/

 .../habanalabs/common/command_submission.c    | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/habanalabs/common/command_submission.c b/drivers/accel/habanalabs/common/command_submission.c
index ba4257bda..bff4d728b 100644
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
@@ -3223,20 +3223,18 @@ static int validate_and_get_ts_record(struct device *dev,
 					struct hl_ts_buff *ts_buff, u64 ts_offset,
 					struct hl_user_pending_interrupt **req_event_record)
 {
-	struct hl_user_pending_interrupt *ts_cb_last;
+	u64 num_ts_records = ts_buff->kernel_buff_size /
+				sizeof(struct hl_user_pending_interrupt);
 
-	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-						ts_offset;
-	ts_cb_last = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-			(ts_buff->kernel_buff_size / sizeof(struct hl_user_pending_interrupt));
-
-	/* Validate ts_offset not exceeding last max */
-	if (*req_event_record >= ts_cb_last) {
-		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(0x%llx)\n",
-				ts_offset, (u64)(uintptr_t)ts_cb_last);
+	if (ts_offset >= num_ts_records) {
+		dev_err(dev, "TS index %llu out of range for %llu records\n",
+			ts_offset, num_ts_records);
 		return -EINVAL;
 	}
 
+	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
+						ts_offset;
+
 	return 0;
 }
 
@@ -3331,8 +3329,7 @@ static int _hl_interrupt_ts_reg_ioctl(struct hl_device *hdev, struct hl_ctx *ctx
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
@@ -3404,8 +3401,7 @@ static int _hl_interrupt_wait_ioctl(struct hl_device *hdev, struct hl_ctx *ctx,
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
-- 
2.98.0

