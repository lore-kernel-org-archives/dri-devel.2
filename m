Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77465606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SgfUfMG8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 174C410E9C8;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D30A810E292
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 12:47:44 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so61312105e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798634863; x=1799239663; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=REN81MQJcxsImaKbRUDuL2S3Fse+n8FsTY7gTUasZNw=;
 b=SgfUfMG817clc4EJVfGVlBqV6e5x2ziIOwKXQjQ4RtGofTyTPvUHhTvigezA+NfH/T
 +IT+Vjw8r5F+lyADRWVy6/MB1ITpYoKCm4H1X9igvt32KnAKmFJQLqbATxDWpJsOatlf
 2VjVIip2Zn/DSkA9Gzo/325SYBzU8XDff245ycL76BN59xOW/5AduG4TFATgSxmZYmgh
 rHjNHfUTWckKqayn/GSiNE3gFZEihOlsHvXIlOfBRMK85CxDxqKC8hMGUWJbzn1uYrXw
 bGR5wNELok54FDlRxVEWW8xMdW2kRSKpVCy99vgS5eZT5sT1QJz/8+xFdhg4HnlsYNwl
 YvkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634863; x=1799239663;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=REN81MQJcxsImaKbRUDuL2S3Fse+n8FsTY7gTUasZNw=;
 b=YPC0bq2GSMHzcxS5xdVQkd0nehgwzyRsyblmTsSPna1UweCxtfSuXlwqBk9Npsc2en
 F8I8KBUIuWD4ynYop6KtCJ92yHiU/KoQCUU7BNkhUgeRQNU3Gb4gHxPdHnwP3JPBPn3T
 a18TAtzhnU+6CsfFWAcPqCcFm7cjXU4ScC/kLK3ukNVhKGUfev0k39taLGWXL7iMv0vg
 79626wOq3zH+BQw+2cZC/DFvmtUw2DQXApdsBUFTIRMQVxRIyKEdBP5sZKvLer7sRcQk
 wJSPrPrb73mzPUL4PylLqZqt94HsgYXX12zA5FCTIqbtE1Uty4YIZsB9I9iBYu2WRc1F
 qv7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEi4uLgCIbR2avidcn4mU4zfkvafCa6AoRM1s8yW8th4sKBNdHaWVAqZFi0gSkySTcnBUsodrrSnSw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEUHwEgToN3dQFeXzOmRr6RkE3llfRWb2/uzOEm6OlRAzXSq4Ql
 6j1nrhTVSnELmNVam5JRnmPfXMag1IBcfZT6bRXX/1GEMRN0S7blI9ydEARCI2pk+yk=
X-Gm-Gg: AZFdTZdNv+eR31MPBuUEeVwdtdQgbo0RSu6iYzmUQwNdkp0W8I/HHvDjxaFusRmAq+1
 yx5oTW+iszdYKqs1WyIg10Dk2IUrPL8eYPUhoDQPbYOHrZ8P3IHCrYPGuSAjMo1dTbR3p9vEt8O
 w1++PF9hFMjAL4rspgjWTuqwjYECqAzIJ57qxjNG6MXHHYLglZnk2FQE0Q9bLaWh7V09rXP6Ux0
 j6CyR21kU/h1cqyK/RGoKHQeyBrEUI1RUBsChCCbynszg+OeDwuy0zMPVQLb+n63JSzmCPPrbeT
 0lTnPQEogPn5GmHSx3QtMi54Pfym/Sja1WRGhPfHeaR1PCNXSqfGe+OZndrST+ouis6ubxEKXiR
 oaEH5HBXZGsRW72uds5+CT5kpN2gR60CqhkN+d1igUkTCKA55qHSFHQZBDz3uoY1VVaC80Rhz6K
 SJWe10NbaTu5ND2H3X0P9JLnEyQAaQLSmdqoRvLPv1sfd+jWIr8XL2wDdjBKnY+uTU5lfo4yWDX
 l3KFM7Kri1xIopmpGvs06I36UHpIu8AlwY+kJwinIAjX+PThbaXriolpJsfUU46AkAz7nQdnslq
 1xUIuAfdn1zfudqlqZUEHpE3DgEdyWWloX/IGAvk
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bdcf85c8e6mr447935525e9.1.1798634863034; 
 Wed, 30 Dec 2026 04:47:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134463fdesm47930569f8f.18.2026.12.30.04.47.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:47:42 -0800 (PST)
Date: Wed, 30 Dec 2026 15:47:39 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Tony Cheng <Tony.Cheng@amd.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Tom Chung <chiahsuan.chung@amd.com>,
 Gaghik Khachatrian <gaghik.khachatrian@amd.com>,
 George Zhang <george.zhang@amd.com>, Jun Lei <jun.lei@amd.com>,
 Bhuvanachandra Pinninti <bpinnint@amd.com>,
 Alex Hung <alex.hung@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Austin Zheng <austin.zheng@amd.com>,
 Dillon Varone <dillon.varone@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Chuanyu Tseng <chuanyu.tseng@amd.com>
Subject: [PATCH] drm/amd/display: move enc->inst assignment after the NULL
 check
Message-ID: <azT9a8j7bWBzD3XM@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "enc->inst = 0;" assignment dereferences "enc" before the check
for NULL.  The only caller passes a valid pointer, so this doesn't
cause a crash, but it's still backwards.  Move the assignment after the
checks.

Fixes: af5b78daa5ae ("drm/amd/display: Add inst field to encoder structs")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 .../gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c
index f6b1e2a42baac..598d7517d05fe 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/virtual/virtual_stream_encoder.c
@@ -190,12 +190,12 @@ bool virtual_stream_encoder_construct(
 	struct dc_context *ctx,
 	struct dc_bios *bp)
 {
-	enc->inst = 0;
 	if (!enc)
 		return false;
 	if (!bp)
 		return false;
 
+	enc->inst = 0;
 	enc->funcs = &virtual_str_enc_funcs;
 	enc->ctx = ctx;
 	enc->id = ENGINE_ID_VIRTUAL;
-- 
2.55.0

