Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6488606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF46j8R3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B82CE10E4DA;
	Fri, 25 Dec 2026 09:33:17 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AB4B10E11A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:42:32 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1505628f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798076550; x=1798681350; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
 b=hF46j8R3p/L05n9Mdv5LXJti1Yagm1WBmo32JKPm7utXQfpqf6PcGkja/I2c2/D//2
 UN6egNsk82mdF50Azoq4aRitbErLDEszdVoBILBnLjXmW+9VYJaDcIhJLC843XtPCJVU
 yXW4K/X5GlHaF4+zTH8yDxynI0SPlBUl8Pop1bHo1+96wXLdqmMK5MzSSt9LIdc94toF
 lAsoygXFy4lr1tsLuifDF4iSAs7bupRZqf/WLCG6GIFpOaYPRGnG43eGnXGxqeLV6Rra
 hx7e53OB0CWDJ+C7Hdc+3gno3qKinFjc8ruNkkHBbB45UPVFs06Z4rnC6w8m3UVoTmwK
 ZPkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798076550; x=1798681350;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wvwdWW2sN7XgZ7P6Xz5TnufMyj1EDGZ79gObLifo1hQ=;
 b=UGOiI93vtX74YB/vNiOqjjpNqVwjUr/Ec8Zk0abCuJV6yYnsd6SbjubhRuivRyoS5s
 V8RoNkceDNGnJvzgbuzlk2o9DQY5yDijtlJEeRTF8NNdJg3ukz7VLZ6UAxdWgeI7refe
 8Hrn1k0u34FScWjYV1Wjye7aLdhsImAHR+FUlp+7XCucogzONI/bbFvTiBx15RWdGjjF
 sNgZuKvKqGBB8NIYyVRsS8VGA5aqsWdb1l/dgZGDeJocPzBr8CVm++ESQ12w5S0trlSw
 XVsWSZkUxZ8rIoN3mkQBkQOVz/R47/huO35Bg+C5KVNl4204aQ08yXk/23YjOmxG4woC
 5QUA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZcDuJtR7boqvtFa0oCeBqqMqToyKNOo836TBKwqJjdiTMhF7K8JOdQDl66LSxk68JE0Ypzb1FboE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDUY9hdPUPuwMeELXrW6DtnP1tZD/ZsmqP8aLnJDM+++8T38rQ
 JxU019KgVn7RV3GPlQn6zzE0UvAl9t7Qyu/5zEYwg+93Phcl2ksvPW0=
X-Gm-Gg: AZFdTZdc2brPzzZhBMI62WnQNs5Ny/9R4uAXavUHoOWcNi/TvBQ1fr8gVzxopb7Uteo
 KdrYJWR0rlO0nGtXY+CYfYoSh5LW2eXEH3EyT7qMTpcSrFZxoG8fcbeQA0d8yQi3Pz5pO52hL3H
 b7X8zO/bv2f8zeNL3VmpUOD9Y934gZsFWGDKzcaOFdBAlnDtTOocfkmQuQYtBxtCNPyLAo1BllO
 CBBQ7arNxyTi/nkgLw3jcBmRs4uzRR+4c6kNsVERM/trgDhR5Cfmzq/pRF/03mexhiysALZmPYC
 dLaImKC0Y9soog+TDzdhhqxCHy6fKUnOKkwpQG8agLjvQdIrLpKEV9ZkAAT76N5lUElou8HZfSq
 yTKaxDvWX+P5QW6qlOeKr50Gq/gy30Jmi/Bi3ipDQfhYD3fst4ZfdFSxdubEkqzIMtJmkpPzt3R
 SfQg50PMd8tK+fjbhP18ALTlur8/buLIpUtRA2T/00wCuHz1CZmZWajpn0XX5e4qhRK6ix5gqeb
 WBaeRLmKMtNjvQCaV1DqWF9W8E/OBvF2t20fAHagQznEMhBOuEn71gjiJJ346z1QyN5UDn7YET4
 oUDHNua46XUWlHFMUWBQv1VWcikZxgUfiSrJwssD4lmZh9dPwny3lQNojg==
X-Received: by 2002:a05:6000:41c4:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4effb77152bmr13963398f8f.2.1798076550577; 
 Wed, 23 Dec 2026 17:42:30 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm12787217f8f.7.2026.12.23.17.42.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 17:42:30 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 Ben Skeggs <bskeggs@redhat.com>
Cc: Dave Airlie <airlied@redhat.com>, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2] drm/nouveau/gsp/r535: validate ACPI backlight DSM return
 type and bounds
Date: Thu, 24 Dec 2026 01:42:21 +0000
Message-ID: <20261224014221.2569290-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261024205749.4045480-1-tristmd@gmail.com>
References: <20261024205749.4045480-1-tristmd@gmail.com>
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
does not exceed the buffer before each memcpy.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Rebased to new file path after r535 restructure (c472d828348c)
  - Added buffer overflow check on backLightDataSize
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c1..1dec4aaebbb69 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1556,22 +1556,30 @@ r535_disp_oneinit(struct nvkm_disp *disp)
 								0x00000102, 0x14, &argv4);
 					if (!obj) {
 						acpi_handle_info(handle, "failed to evaluate _DSM\n");
-					} else {
+					} else if (obj->type == ACPI_TYPE_PACKAGE) {
 						for (int i = 0; i < obj->package.count; i++) {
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
 
 						ctrl->status = 0;
 						ACPI_FREE(obj);
+					} else {
+						ACPI_FREE(obj);
 					}
 
 					kfree(argv4.buffer.pointer);
-- 
2.47.3

