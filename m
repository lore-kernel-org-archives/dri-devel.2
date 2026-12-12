Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2665606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 06:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQlp5KSI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F35D910E269;
	Sat, 12 Dec 2026 06:50:59 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABF3310E269
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 06:50:53 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b8dbae55dcso30356a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797058253; x=1797663053; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dylFjc8vrd+FDZmGgukifMfSMyPxTCS03N3zJ9AmtP4=;
 b=jQlp5KSIU93cGYwqO8cyVoMykg+p0+xcqJm1zlo2J9f+k6CYrfGBvmpOIqY+xjiTyg
 HCuq+tkUdUDNnZQCCKKRIp3Z+LPUqQSZE50zI6+HkKpcXhFvI+DmmUzPBlAU6wWfx+7B
 7rgfbhb6tGnFdKYVfQV22hTzEzAMa13N4G4k78WoPfIHxDOw2hPGwUsugd74ApDFdssc
 dF1+eekgvHZEcVSCzQ3/u21FYiecX/xd+LiW/OEX/tAriwmO0RCawb9UMZb3k4dhhfIj
 17rqsxULA7PymRYrcYEiwbunHGftQYZ3in+Tr6ammZD6uf9YMyXYc+36QGZO7Y0ZNSd3
 Xjpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797058253; x=1797663053;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dylFjc8vrd+FDZmGgukifMfSMyPxTCS03N3zJ9AmtP4=;
 b=1fI3TaIIMqSeUSwu1VRdnxiLyaisHMOhKlGYcIlwbRDSzvYBT6QSD1P1ggVpH0HT3c
 WFr7SkWSklgZmJ9lrQ4dUHU4Thlh4ptG4IH4JkVACq1Q+7VQEa9bDCFWnmu0czXbjZsb
 JRcsTW9T7No09ClZzMm7xeUuWUWR60isayAkecDgrycdrvT2f7s4Szps4i1c4Oa4TqhK
 OH6LMh36+wRJVDUQfuR3oaUIlUBpA55iaWqszu4ayG8CCMDV7bUk+q+VcpHUpW/taVEu
 +qyPXSxhhuXXcaN/4oCF+XxgeW31Wksu4S5IwlQt1hd0BNRZDpg6as1nw+YwR2CVDdPt
 j6cQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEus4+pjySIol7OSBGBVomQqT8YG2NCxVmerZJ8HKvnnGJTY1XgERZygVvBav5WD5OEkDQrHOvbfqU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEoH3uXmCKCUg7a3c6TJd9d5bdBvM5QNVQlEQWaY57es+q7s5gZ
 b0trj35MiFMZTg4SICAwHF1ZCnKzsVRFwXApSPBsM4kffx5wDMJP/Iq8
X-Gm-Gg: AZFdTZfYHdKAG9uuUAziMghK5lcwWHpSqLQopNm8fL6FxeHvQ5BL1dmtDMrLQsxxiTV
 Mf8IpiqcElbFAsOFmzRvE3+AJNIqolP1Pu7anuOeLkkn7GMc/qbRFwwnZZcEaegVqEmgOElYqJ7
 Pm2WKMhtNzx3stfFthZtg03omzkvWAYKPWMBATy8Jyx/eNXejBaRFna58srUuFQH79VTDiGoZCt
 oS0lLoFbipyuvUR7pk1XjylPTwMD5boBKAEN/C6HaC+qCJsXyyKog0U9kFnDqvt9y+lLGOjNvfX
 N94qOs8p5GcVXLNeYoTKhZQKv3c6RqRn8s9tCKR+f/ug/9NFhFj9nJhLkMobV5hbJ8GnUg38PNr
 vyI3lpgAbmiLO3+WnOz+8mWx8kG8DjMt7QMfDka/al7tEtyBCkONraKJwWCxWZrQL4MLZb7ZIQj
 aIsBoAmkx+wCL4WHDR0d5VSXBtttfW06A4XrYFywcSVtmNYymxi1uQYE52g8Y95BPJV2XyRBMD0
 uGXo96bCMK9v9Ho18iB7GGfgNaPhUbJDDmcqs8RArcXkrAllgrfCnnu0ovDiwYi78pCEOluufsq
 yA21T2+HeK16AqrtIZZjXIrQLQ==
X-Received: by 2002:a17:90b:1fcf:b0:3ac:73c7:9c07 with SMTP id
 98e67ed59e1d1-3b8dccc7cc6mr1795603a91.0.1797058253078; 
 Fri, 11 Dec 2026 22:50:53 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf500fccsm6918363a91.12.2026.12.11.22.50.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 22:50:52 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/amdxdna: validate element_size in
 amdxdna_drm_get_bo_usage()
Date: Sat, 12 Dec 2026 14:50:48 +0800
Message-ID: <20261212065048.366739-1-wirsbf@gmail.com>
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

amdxdna_drm_get_bo_usage() copies min(args->element_size, sizeof(tmp))
bytes from userspace into an uninitialized stack variable tmp and then
reads tmp.pid. Because amdxdna_drm_get_array_ioctl() only rejects
args->element_size == 0, passing an element_size smaller than
sizeof(tmp.pid) (1 to 7 bytes) leaves the remaining bytes of tmp.pid
uninitialized, causing an uninitialized stack read (and allowing
if (!tmp.pid) to leak whether those bytes are non-zero).

Zero-initialize tmp and reject args->element_size < sizeof(tmp.pid) with
-EINVAL.

Fixes: 1f513a3ec3a9 ("accel/amdxdna: Add per-process BO memory usage query support")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested only with W=1 (CONFIG_DRM_ACCEL_AMDXDNA=m).

 drivers/accel/amdxdna/amdxdna_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index f14484bc3..954c8a8b7 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -1531,11 +1531,11 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
 	char __user *buf = u64_to_user_ptr(args->buffer);
 	struct amdxdna_dev *xdna = to_xdna_dev(dev);
 	struct amdxdna_client *tmp_client;
-	struct amdxdna_drm_bo_usage tmp;
+	struct amdxdna_drm_bo_usage tmp = {};
 
 	drm_WARN_ON(dev, !mutex_is_locked(&xdna->dev_lock));
 
-	if (args->num_element != 1)
+	if (args->num_element != 1 || args->element_size < sizeof(tmp.pid))
 		return -EINVAL;
 
 	if (copy_from_user(&tmp, buf, min_sz))
-- 
2.56.1

