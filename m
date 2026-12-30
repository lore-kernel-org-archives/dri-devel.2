Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D76606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGhFilWh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CA4210E4AE;
	Wed, 30 Dec 2026 10:08:37 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2ADF410E116
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:40:51 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e44359a6c7so2621318b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798605650; x=1799210450; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=V5KdwDfIju4hLZFgCvzwJC/geb10sGvbNoYjYpt6zk8=;
 b=WGhFilWhCy9NoKN0+HMTid46427ULBBtS+IekDsG4ny8HfcoI/bE61yMES7HCOPebf
 r0ghMv6Xl98nJerIpsgJDC6fawKg2qQGnvNMzGEiwcouywIvDTH3+hQ6heh/ItE64xHX
 IFevdK+YXQrU6JdBpeEJg4i/paBlIR/gv0S+epDyatE8HrBlPAED5ZUPQDApyhQj2+qH
 XRRL9YqZAwnky76wDfB9xEIhoISpPZUsIfsBu/BawUhtv54LWERFbAkwI1vZRLhkRcSc
 VaZmjmMmi2MBCpt/s3i2DORh38V+zgxvpcyp6DXxBiVrYg2EWfNAXaokcnFQl6FN2oHC
 bRPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798605650; x=1799210450;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V5KdwDfIju4hLZFgCvzwJC/geb10sGvbNoYjYpt6zk8=;
 b=Pg8b5wVY+2MdKaxjqOFpKNno10OsKygJYlaMNa5OveHRG6pKCM6gM0df9HfcGIXSjP
 wueGQ5c9x1YNRaOtLUn7zAHl2L7Do2i2zsvlrTdNeCyL8KhYTWBwr0QvyTXIMEh6673l
 A8dP9f94+I6FXU2iAsNIcwM2kW7EpsZSD/3HH2+xquz1/KQv6x6MG365SSy9e4HPxpF9
 d/OhHZfdGQOuxT5SehNuLDDBWk5cpmXJnOqMKkQhx9gbPYPTLAH9K4dlRS6+I2twv1dv
 R4mthcRuuzpJ0lK53m/lLHFGeynj5MMCQYBXRRUjDK3JJ7ackdpGOI7nhVIM525KGLhd
 zclg==
X-Forwarded-Encrypted: i=1;
 AL+hErGBWkpyJc6e/GCkBCmrwzcJ8nguYAhGKQLAwGJ0zu0By2q0rXLHSVi6pXgm7IsID1q3YzCPoId8k1M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEM+ERkWAtA4nQVooMevCcqg+sWgIABwKbeJ8H0iJ9IetY/skQw
 i5iTYxR+ySzQhT3YUbG3HgonsF/X4pBby3doW2D3OjdJgofEPjpCVk1c
X-Gm-Gg: AZFdTZcr5QLPCqcMg5GhSY0zRwr8Jz6A/qMTSRLvWPRSWUL7iEnCHRjW6UB6qCSbCMa
 UcvkrCUcdE8atl7lHNurjAWbTfhFo4ARm1PCyB3wL8c1zzcnvu9PlI30clsLbBKKWYQ3kWoz82l
 tPPKIrWeIowhEor3WHrg2lCUgNv6GsCvBPyjRGB5OMwaPfcIIWijmVGazgTtyYVY1I/SruePbyQ
 Bo6Bb4fkbZoK+iNbrix9tbkOJ9CVEMsgsttXXIlSx0XYmEJl5DJKis6EAAjTdJMEy/UtrHQ41w4
 TAyNXJqOosw7N9uysPzpoj2jTaOij2hMkvIkfzSoFypkqisFunbllGfBcZaD7o1k4QABIYsOmVB
 72F/gbuVvtICfz9Rk4jgU+yBavMj7lZxUzVixB+W4FhSbl5AocMK+Q+PGLRwISBJeoeo+IFLKM6
 le/jEiD3afedU/3yMS+TRrlfcFWWBxWXdv1Z7wfwUUQe9i52WtPg2CH8y8caL4UPI7Hco7m8EqV
 bSQO6ju05wwozDYIHnuQgk3NXzfN9a0/GzA52oFb4OCOs1PWaqsuIQ8HJRbijTu7NAoZJ+A9mHk
 yIMA4RrbpHf0b7O6V+WoEo1g84R0TuzZDATjBHJp/w/+H0JwLT8X+nU=
X-Received: by 2002:a05:6a00:1704:b0:8e4:dc51:fbe6 with SMTP id
 d2e1a72fcca58-8f274e081f5mr18974839b3a.37.1798605650500; 
 Tue, 29 Dec 2026 20:40:50 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246287a43sm24092666b3a.43.2026.12.29.20.40.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:40:50 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] accel/qaic: Read usr->qddev inside the SRCU section
Date: Wed, 30 Dec 2026 12:40:45 +0800
Message-Id: <20261230044045.444714-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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

qaic_destroy_drm_device() sets usr->qddev to NULL and calls
synchronize_srcu(), so that no user still works with the device when it is
freed. qaic_postclose() reads the pointer before it enters the SRCU read
section, so that synchronize_srcu() does not wait for it:

  CPU0 qaic_postclose()             CPU1 qaic_destroy_drm_device()
  qddev = usr->qddev
                                    usr->qddev = NULL
                                    synchronize_srcu(&usr->qddev_lock)
                                    <the read-section is not started yet>
  srcu_read_lock(&usr->qddev_lock)
  qdev = qddev->qdev
  <null pointer dereference>

Enter the SRCU read section first so that the reads of usr->qddev are
consistent throughout the srcu read section.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: c501ca23a6a3 ("accel/qaic: Add uapi and core driver file")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/accel/qaic/qaic_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -209,8 +209,8 @@ static void qaic_postclose(struct drm_device *dev, struct drm_file *file)
 	int usr_rcu_id;
 	int i;

-	qddev = usr->qddev;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
+	qddev = usr->qddev;
 	if (qddev) {
 		qdev = qddev->qdev;
 		qdev_rcu_id = srcu_read_lock(&qdev->dev_lock);
--
2.46.0
