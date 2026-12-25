Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE56606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOB247a+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBC9F10EA42;
	Sun, 27 Dec 2026 17:53:29 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04AE810E02A
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:53 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-36a6ce64b95so1010152eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219852; x=1798824652; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bzWJlsfwf5+OV2u9ZY2jCXoV5jpBPwt2R0xAkYPN3T4=;
 b=qOB247a+1vzLJ5pX+KASUvE6CqrfTssyrlP9892UHUfjFWrdwm4d/G9FfJqHIxWsw2
 UZBKNNKcMe2KoelyTmUSp9jgoYVq9aaXxaTZoUswr09ulmWdGr0FVf2EkHYuedDm18Pl
 Fz9H+22S2YBNII8cweUbNIcumMNtb/UVf6kzWgf5nIstknqnYgZCL8L39vJVVvQyDhri
 k5a1canlIAu80YV5x3gJOD6dTrIyZxILE37pZhz55CNO9KQfVlTAHCLSGuOXe+qZA2lP
 UMRM3eVTsm5eY7Syl4i+9x9S/FDzssIAaaicgpwOZ8osoMtewhWmC43o6L0ptFeNh0mr
 I+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219852; x=1798824652;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bzWJlsfwf5+OV2u9ZY2jCXoV5jpBPwt2R0xAkYPN3T4=;
 b=jsUz+le1Ft0vaJwADZhGwTFSgEql0DFdro5IBWz1UXHyE5wmXRY2cqcsjv4wr6Yx9y
 xDdX635VAvUuE8ckIS45/CCAQ4Gtx24AvEvWTFCFJEEjMOV3qSLxoNXUxg8do5uZT4L+
 qqJgPFtsHQRZLmLjIT2N+uMtUQmga32jIKiBt4Q16BiERgbsAzBs94jXRN1sO1ln5fO1
 aURjlIIgPUxi6Jt+Dmp537TvfA5//9YKUWgOfYvmNuLpXblSV8Vy1bDeKUuc09/9U34u
 pRmwgt+yMmCptB7VQkhkLsTgFYEzmBGMllyf1kTPEPxcGmWDZqySEoHOke2S5hTlCMAM
 zPfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH9PnEk3n8kxuXK5JBuEIanp2P6goIA18Wf2yzvuHymsb3FyAeLkHhRFoqPc3KMaEIhpltyBBzz3jw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFuNdKzALT3frhh9ePOLch+3TNbOb828a4pXSl/Pwdk6EISdLiB
 PaQc3e9+WAEWOzOL4Yidlwt1Cay9ThcatTT9asX5oNL/CCoXjGFm5pES
X-Gm-Gg: AZFdTZditAcXq1wVH0ozbiRqMTZhraZtqedP0XMsqn0CwVBv4PrP4DxpM0h7kOoRDlJ
 ff6PkR0nXrVKwRBUgzX5u5tdWsmowui1Px0jGT2e/pezcV6OxTzmLZNC3T53ZIJA03u41X1yzAq
 m4X9/HAuIMFcFxfNZnWcIPJW1244zBd1G1TC9U4a8NlMInMSrj3Y62MinZksoigOvADCw3difKe
 0kPWUZ7VEIFYeGWi3zuDtEQ7iMuq3j8sQquCCPfMd6UNZyeeHNnM32vSCoke9Y9cTHuz24ozHDp
 9U6BGq68KbcCCjIWywiX/GNJ196O16RT5gCAIdw1KxulFcUy25TaQ5ha/nGrBseumrH/rOsUKQ8
 3qYMSMLKixxO1SrbEODACj6eOXOqStjiScHgLZTO+qGWKPmOaR6mhqoz/RP07sYqTfDfLBTG/Wn
 Er7TZGlxx4HPNCOfJPVgMKGK+aZzn9K8SbfIZsUZvEaigeRANkRMA1vER/lnrEwe0jhzqKktWYt
 hf/3kb7/eN05r/M+nFvaqwI/cyBqlXSIpSmczWKHbQ7hdmVAS+hBX8o717CSjN3ktKeMGkw3Mdb
 +Kb/OvA2SLS2jh0xv5pH8vXKhN/gNGzxUXMqZ3fzXhCP3Aq5G24n
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id
 5a478bee46e88-38b182a901cmr18056815eec.15.1798219852140; 
 Fri, 25 Dec 2026 09:30:52 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:51 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 4/4] drm/amd/display: Set enable_legacy_fast_update to false
 for DCN1
Date: Fri, 25 Dec 2026 23:00:13 +0530
Message-ID: <20261225173013.11377-5-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225173013.11377-1-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With enable_legacy_fast_update, a CTM or regamma change is a full update.
On DCN1 that re-requests clocks, reprograms the whole pipe and waits for
the next VUPDATE. Compositors that animate the color temperature change
both many times per second, which limits a 60 Hz display to 30 fps.

Set it to false, so that these changes are fast updates. The same was done
in commit d0728aee5090 ("drm/amd/display: set enable_legacy_fast_update to
false for DCN36").

Tested with the whole series on an HP 15s-gr0009au (Raven, DCN 1.0) with
one eDP display, both with and without pipe splitting.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
index 8e584c259..5785efcbb 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
@@ -588,7 +588,7 @@ static const struct dc_debug_options debug_defaults_drv = {
 };
 
 static const struct dc_check_config config_defaults = {
-		.enable_legacy_fast_update = true,
+		.enable_legacy_fast_update = false,
 };
 
 static void dcn10_dpp_destroy(struct dpp **dpp)
-- 
2.98.0

