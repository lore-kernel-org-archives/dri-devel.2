Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109CF606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEukd8BU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A21D10EAF1;
	Wed,  2 Dec 2026 22:34:23 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82F1011257E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:34:17 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-67df3b1ca06so15291714d50.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250856; x=1796855656; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
 b=fEukd8BU2o1nW1m/mVyMmiP2mv8lCV7nXYUeV+WsOBUqDtL9h83amQutM5cFYCvkaq
 fNrfQDm+G4jf2d1U10BRIibbSMhdCDgqSRUS3KXZflg31wiQgpH6/1GZpaCNjFG2SsDM
 K2SU5zKreBkKGKhgJU5ZIbJAq82E6wgVKkfyh2U113yZq2x+LZ5FTH/uLNLJwmHwN8ia
 WXQBw6HZMg4leyn4/JWZDZpDJBCH7/cV9yfYRJ8aSxPWIbgFL/riOnqgpmC4/LeKNxP7
 GvX5Vt6E3zaw3CdsBNceD2Z0ubXd88jnvAJ2YM7/APgJ+MpewV27w68QeQBdns7K3vUT
 xfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250856; x=1796855656;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
 b=AekKG+eaY/EzXRY6aw8tlfZcWu5YFtuDxtrdTqeOpyoUQLqmGJeyqA3HZ02Oh1xQni
 D+rjetMajkbBe9odcd1huZ11inum/2Swmq1umjV3TmIktAMMsXY5yuW5oayeAM5urCLP
 KRczGKWMUCSG19zVSARnCplgGOBaNeL6fzGEA6cVEOEVOJccrKKnY9Kvk9KXe4NG3h+q
 AR81uR73iagy8LyA067P2OjtYQISqi94PRVjCoySwChSn3jReCSaPETxbXuW76vUO6+Z
 OEBEpk4FmVnHdFaiOV2lhcc1m1U7MwTwuzaw1omIKLvbECBxfmGvut1FWEdTq6G9sZbe
 hesg==
X-Forwarded-Encrypted: i=1;
 AL+hErGqo+As1kbtsnrYN5nsVaAR9WngxSYik9CIQrEppMGqxHKM8buhuLA2vy+9xthHhS6p5l8inaj9w7I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/QRenKeWi7kVjHM+7++NbUOme6mO5uex1qoCtdn0OGRjjh8QPg
 ZzFYAgYza+yGeUX+LEYtBhE6tXYWcayctGY3FewW/O02zJPbMkYa2n0y
X-Gm-Gg: AZFdTZcNJknIJTNv6t8RaXSIWg/j1qv/I/ehJkCn95o7P3wbHz9aK/meH7LrpB+OQlN
 pcoz0vKnycW32KDz+fyUCnR0vhRAlJsJQHRpJILUsBAUyaR+bKle8esAsaOpyN2bmO5aXSBaOEU
 2F9bdnlTxMfrQh8SOo50IrzmSlo5SPK70DvFtAzPitoJs0LzdEVwyLTm2g7P92gJKVkkxsyO11W
 Dhlj4ky7Z757gL96NhBkGOLkQtkrnv0hJ0tPQJoBLAKXPM4USMG+bhU1PjWMaQLDEp8RsR+mOLz
 Ld9tcQ4SbyUMdpO4SFQo7Fgbix4bwZeVo3v9khONs6u+VsAQ0tYWe+O95zVYXirWwGbJ30Cwumo
 rW0SRvsQmlNOfc6XjR5y46i0DQtItoJakPI5mbc2y60vtWJBfOK+Es8zJqpLUlLo/FdaXfi5aHo
 dUfeYhBibPEl0o6n6/bUzc2VoSmbk4scG8sBZL+PpMmdP2BV4K5gZ9ifxKOpYKw9jvm210adgVa
 trFt6Z3tpjxR9xUqAiyEhlL4rGfFXENfUhtft6JmmbHB/kzbBfdrghIUt7YjGjAEkiKQX1mEPdn
 3t/jQGN61U0uHG7f6/jnYyJUAm4hiCiPxSRYn8WakXHoCX85MCQPzI6JGSHh5gB9qH6z3yEmodb
 r0weyC857wAgibP20jx3/BF932HiWH66KzeIVQK9NJWTXWH5qm2S6jWKv1DRtt458FWLG2nHDKQ
 +T4vsOTwSpgjBRswc6nQ==
X-Received: by 2002:a05:690e:4090:b0:67d:c61c:f42b with SMTP id
 956f58d0204a3-67df4415fe4mr20895898d50.51.1796250856289; 
 Wed, 02 Dec 2026 14:34:16 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df330d552sm18668333d50.5.2026.12.02.14.34.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:34:14 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:34:11 -0500
Subject: [PATCH 2/3] drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-fixes-v1-2-59f622a29769@gmail.com>
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1492; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cP4G1mk9AHRCEq5LVyhZPkrcilxYp3NgOYsMdoia/ko=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5jxcubBFO/fHC+vsvF7+sKc5+sXxzR9/M8g6B52P3
 aAv/EOr4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK7pbmBkmNAnpT3ptY
 H/6/UptlEaBs8Oe1mJn53BfFpgooZ0x4TKHob/1T0+mpLF92f/k3j6J3FywsmwyXc+hmmZMnya9
 e33wQc3mQE=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_jpeg_reg_dump_fini() and vcn_v1_0_sw_fini() free the IP dump
buffer but leave adev->jpeg.ip_dump and adev->vcn.ip_dump set. Clear
them, as amdgpu_vcn_reg_dump_fini() already does for the other VCN
versions, so that anything looking at them after teardown sees NULL
rather than a freed buffer.

Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c | 1 +
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
index ec3833c79a01..9f31cb445aa5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
@@ -501,6 +501,7 @@ int amdgpu_jpeg_reg_dump_init(struct amdgpu_device *adev,
 static void amdgpu_jpeg_reg_dump_fini(struct amdgpu_device *adev)
 {
 	kfree(adev->jpeg.ip_dump);
+	adev->jpeg.ip_dump = NULL;
 	adev->jpeg.reg_list = NULL;
 	adev->jpeg.reg_count = 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
index 897310d04f83..ee30cf1503ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
@@ -233,6 +233,7 @@ static int vcn_v1_0_sw_fini(struct amdgpu_ip_block *ip_block)
 	amdgpu_vcn_sw_fini(adev, 0);
 
 	kfree(adev->vcn.ip_dump);
+	adev->vcn.ip_dump = NULL;
 
 	return 0;
 }

-- 
2.56.1

