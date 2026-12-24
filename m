Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BBE606A32A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPbaUKgz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F33510F191;
	Fri, 25 Dec 2026 09:33:29 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98FBA10E847
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 16:28:45 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so22975845e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798129724; x=1798734524; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
 b=aPbaUKgz4MSVM2xg+N6c5GyoJ57TcKMQdx1yQOARNvfJODuTmkHFN3Oji7F04OeGFV
 KFzesOhDh3lNVrD3kol0lJajLRzh5Cjfbbv1rRNfCcyY0v2boHAacbfWq1ExRp38/SdO
 OoSYYVsak+9eP1U/Zr+zKBByaZASf2+Vd3ESlFEtz+oV/xUqfQtgJBRUvZpsX5Nq2Lj+
 vZ92aKhCNf2SzR3NIrOd41H4LCrLX71WF0Wy3R2JIaZEJM+sfG3ghMUsZX7ugfppbqTI
 KRwZs42XKaws4jPY4YJ4zm9LKb6kiwj4AqA+HAxGcdZaX4o1fZNCgbW38SQdDyJOr22H
 oqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798129724; x=1798734524;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=85K14vP3QkFjSwzAbRmEs7atDoujgVkgKf+ZlSEZgbA=;
 b=dPcoTbJx2YL4rq+bLfeJkAhtjymNQ/blPUqbL83tP7T9Mo+K399CII4Yu7D0MyjgPc
 n9dqRzItefDZG0olrW0PP94f64J+wPfm8IhghJf3TLohs/ZteyYMCe5qD3it4rL8bkND
 VLldJlWHET8BiDNcSRBhAEXnAEzTB7LkWsePLQKoByHGXGqmBukPPdmhdBtI/Przyq8B
 iGk0iJ2qRrMCfttF9jyEySmg/gKGq9uoq0NfxoY3Eai0irehuSFB3+P2CytdQlrp8/rt
 HZ4PywNH26co3+rSD74bCs++lebAXikYsXcsRktX3ZnC7ZAxN+P1F2y/UuFaUaGexy+N
 qubA==
X-Forwarded-Encrypted: i=1;
 AL+hErFjGmnh2QPX648Lun2aQqX2t8JKW8WV1mvjd3k7u1nLeyngD38bU8KJ0bXYmr0r/oriqkmscuqgtDo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHURCKvFnnqljakcfvGi7R0WKCfw5M8QbniJ36W+jiY9F7HAu5R
 5726QzzKIZX4w0Xj+m9VvKVum9F3SwNcCuKY0CvBR5LLER6b5ayNZpk=
X-Gm-Gg: AZFdTZdVboH61+CeYQ06HInhyoPVrFeaxMJ3fTvyTEU+gcnIr9fmQ7lvmXaYTYWm4WX
 sRCiWlX24R9zHMbGcYHsp686zSh7DphR2lK8LVTBtevh/FeqiPhgz4g0rH8Csx4bZ+m5S0VucqE
 7NhFMmb2z0OwQwY+JsJ3W7H0nc3/rX3NuNOp80o7C7A1JWciBRzjPRHdzV/OoPquCXO6raGsvzG
 8evW1HyYr0CbC6jqlIoStUYWnu1hHTbxXEy/vtAj0RdlQXkrUbQ+qC628LnTe04fCc5QW7qUFz0
 NhGa3IUh41HKeSIz4Iu0H0Pq/yPTnbMtvU0lTiRhVTJyjqszboP47XpifekSMOgIRWB7BJje7sy
 Nn8vp+l4OQEvEInXyVErCgMG3fNdF0uoNMVR8284BPB+feTId8UnGKIYO4SkdJgtE8NDKhXFiFW
 D7f69qmJR0Qwv4UV6evUuDJvO4i9FQkhn67tBUKzOOx/JL4owiInDh0oS0lbCiexrKAI641wd7s
 we9NVL8Sm83pJJs9V/9ckQKfCjrsyIsBDhBI+l4yuxVXl7BDarOpPzpBLBChc1NnVU/Ln7rW5En
 W6ZxHRtf//HG9+7F91Ih1qB3f1EAUaEQ8m+l
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id
 5b1f17b1804b1-4bdcf8bff47mr169198865e9.34.1798129723691; 
 Thu, 24 Dec 2026 08:28:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm34868942f8f.12.2026.12.24.08.28.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:28:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 Ben Skeggs <bskeggs@redhat.com>
Cc: Dave Airlie <airlied@redhat.com>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3] drm/nouveau/gsp/r535: validate ACPI backlight DSM return
 type and bounds
Date: Thu, 24 Dec 2026 16:28:34 +0000
Message-ID: <20261224162834.1785655-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

From: Tristan Madani <tristan@talencesecurity.com>

The ACPI backlight DSM handler does not validate the return object type
before accessing package fields, nor does it check individual element
types or buffer bounds.  A non-package return causes a type-confused
access, non-integer elements cause garbage reads, and a large package
can overflow the fixed-size backLightData buffer.

Add type checks for the return object (ACPI_TYPE_PACKAGE) and each
element (ACPI_TYPE_INTEGER), and verify that the accumulated data size
does not exceed the buffer before each memcpy.  On validation failure,
reset backLightDataSize and leave ctrl->status at NV_ERR_NOT_SUPPORTED
to avoid sending partial data to GSP RM.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 .../nouveau/nvkm/subdev/gsp/rm/r535/disp.c    | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c1..fc13f67737e99 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1556,21 +1556,35 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 								0x00000102, 0x14, &argv4);
 					if (!obj) {
 						acpi_handle_info(handle, "failed to evaluate _DSM\n");
-					} else {
-						for (int i = 0; i < obj->package.count; i++) {
+					} else if (obj->type == ACPI_TYPE_PACKAGE) {
+						int i;
+
+						for (i = 0; i < obj->package.count; i++) {
 							union acpi_object *elt = &obj->package.elements[i];
 							u32 size;
 
+							if (elt->type != ACPI_TYPE_INTEGER)
+								break;
+
 							if (elt->integer.value & ~0xffffffffULL)
 								size = 8;
 							else
 								size = 4;
 
+							if (ctrl->backLightDataSize + size > sizeof(ctrl->backLightData))
+								break;
+
 							memcpy(&ctrl->backLightData[ctrl->backLightDataSize], &elt->integer.value, size);
 							ctrl->backLightDataSize += size;
 						}
 
-						ctrl->status = 0;
+						if (i == obj->package.count)
+							ctrl->status = 0;
+						else
+							ctrl->backLightDataSize = 0;
+
+						ACPI_FREE(obj);
+					} else {
 						ACPI_FREE(obj);
 					}
 
-- 
2.47.3

