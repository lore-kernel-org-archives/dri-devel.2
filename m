Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1316C606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/QOAJQM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A76610FFD1;
	Wed,  9 Dec 2026 07:29:20 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55B7C10FFD1
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:29:14 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so386239f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796801353; x=1797406153; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tvcj9eP12I8vctkLcwzhe/QTbDEKU2UfEjqhuPknk7E=;
 b=W/QOAJQMUixKW0nbWTt6znXmc09U8fxbwGAy+WMPym6oHp+sy/4X0vTKCGcB4XmxvI
 ssF7NFVr8ZzF6Cb95j9zWETR35wfD10gC9E/Mww4QQn7a7XI6/9OHF2zsNrfsWi3pbL/
 HgBOZRCFVbDweCnB6F8xhB34VhsRmoOccyoZXFAFYRMqXB+MfFxRzZGkGO/rzuha4PAu
 tgIbPFje093wWqizuxrmPbNI+HGQtt5c3/dkDIeVlJSlx2wq90rtrFbphyVceL1HCD0S
 DR+Bg18IV3THs26jQDYKTg3dOVNRDcjFN4Wxz54B5bRtRyk0cCH3gZk7gleT3eY5ARy3
 2/EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801353; x=1797406153;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tvcj9eP12I8vctkLcwzhe/QTbDEKU2UfEjqhuPknk7E=;
 b=kDvlU3UvS4nUHRa7i6EoXgvAh09WdHr+IykXJRjn7vYvzcA1YvCKmAkYo5KkvWoLl9
 Kh4q+i+eNQiGtSWSHMwS/HryaPlxZyrE/k8wvsJZAPjKx+lYoOsIgskjFb7+WoVPPoo+
 awrygRuZPvz6QD66dtqgjOTNB86SPPaw4Q7sn9lgd0fciY401InS6vaINj518WTJMt4R
 NMpvF6KN8hFL4hWJA1uK+EBp+qXVakil2oWy0lVlfonKSg/+pQygNYMyNzDxJHtzyj3f
 zbX2pvV8hEXygQ0YbTs9DXkkusfGepJFjpIzxz2B08rVxJ1P/qFvIVIHQWT/euUU+ek6
 YZbw==
X-Gm-Message-State: AB4q+uHzGQv0Iwh/uSA28juqv1PJ5a3u21IiGrWnRWKQT9oCt/sQ1Wx9
 UUtJadXM1gjlk7l9LAli10Xh6ronUU1fNEt9SA32Fk2HzAkdHebzqb9T
X-Gm-Gg: AZFdTZcy+5W8NpejiGCU7RoSJeusFZxCykIocUxa2RlopsutOv5D95/e8USYJk127Sq
 +oRm+OF46ptE/CmsCrQD+aBcaMXYBOwVjGLDSc+rqOQSg06wLLrGyFerRGeSkteKDtH5xLMzx5L
 ABVdMKpqkzz3Zu3AMqO7J/O1Y/1R71XkqxZP1ZeHX4ilefPSB/cnziKom2IQRbW5NZwJd6AtDtk
 NJ7Vwcx61JQr9NPqG9acfIu9HgDvHyphugYJ1IzwnUF0ZRhfK5+XAizLBuSSd5v/FkP2z37eZ6n
 FHViNriFlENPlwFz6BhwvDH2Zui4zkETByU7mjaSIDFFG5RYfXF89aJPtKwsyyIK/Pzd5fm+D3G
 3DzihGr1wtKExqzQUuA5wjXUFh80KL7Z+JUtcYX466Fq+0/0ZEPqYX8Vay0BOMlhDOrlslAnkZw
 ovcjf1GtszBhCTbohzAUiJLuQHixuHjTJPoVzUqHzQB17ElDjleMaYONtzWu20sBskJwJ87YzZd
 lhJMLMyBipmffu6dwn5kDneYJPe8N3nhkPSqXnhH3+LjTZ/VZcqX/GhwV/NjaKpNpOASHlf50iN
 r9Re1E//UHCIlZKRslBLg5jO99WpMxVBf4IqcQ==
X-Received: by 2002:a5d:588d:0:b0:4a3:d77e:4659 with SMTP id
 ffacd0b85a97d-4e040443ca1mr3739853f8f.6.1796801352610; 
 Tue, 08 Dec 2026 23:29:12 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.29.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:29:12 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:37 +0100
Subject: [PATCH RESEND v2 4/4] drm/ci: drop the kms_plane pixel-format
 xfails for vkms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-lut-v2-4-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_plane@pixel-format and pixel-format-source-clamping are listed as
Timeout in vkms-none-fails.txt. With the per-pixel interpolation they take
160.1-167.8 s and 78.9-83.8 s locally; with the precomputed LUT tables
they take 9.70-9.84 s and 4.87-4.90 s, so the entries no longer describe
the driver.

This patch depends on patch 2: removing the entries only helps once the
subtests stop timing out, so a job that takes this patch without patch 2
fails.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..6ebcc7d89fbd 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -16,8 +16,6 @@ kms_flip@flip-vs-panning-vs-hang,Fail
 kms_flip@flip-vs-suspend,Fail
 kms_flip@flip-vs-suspend-interruptible,Fail
 kms_lease@lease-uevent,Fail
-kms_plane@pixel-format-source-clamping,Timeout
-kms_plane@pixel-format,Timeout
 kms_writeback@writeback-check-output,Fail
 kms_writeback@writeback-check-output-XRGB2101010,Fail
 kms_writeback@writeback-fb-id,Fail

-- 
2.56.1

