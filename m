Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A69606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Y9Q+44dL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC43410EB0E;
	Sat,  2 Jan 2027 10:50:55 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD76F10E292
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 12:47:09 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so1821663f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798634828; x=1799239628; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4GxKQ8TzOT4xLqw7AbBNhTrKZQcQyA3Vhh9F2NoMfvg=;
 b=Y9Q+44dLA8wpoDpmkZWHk8nEOFZh7nP3ouq++UFHswcsrFHPOLqChl1Hx6bIrqkLed
 5bjwhg/tfzNMXTJAIPFY4At2aKR4CHN3jMbHzR1eJbvO+K9CS5ngOlqIuz/BSyI5ARPX
 X26WWAtyF+QbvDCVTUZLBVFpF/RU15h0KLwuHNPZPPKybDsQ/uh60NfaYSw4er2VW4BQ
 NlIMWhfS6/9sjCpBIz9VaYG2ByoA3Z2CY4Ra6YDXI0FSMONsXEOV+u32ctDSCWNNA539
 d9YrqgQwmLzBAJe+JmgZzaNAurTQ34s9fIzDnYVZ77L7Mqkvucz8H7qhRuHKPEo96+Sb
 myNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634828; x=1799239628;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4GxKQ8TzOT4xLqw7AbBNhTrKZQcQyA3Vhh9F2NoMfvg=;
 b=P+zv2x3Y38tEd//EjT9OAhB0gxbgZMn0dwAL+SFRFEJjB5+S9F9RMeTpHmB6KaZCBK
 WJ1UxoJwnQsGFjwY0yJ+HaV4M0YhB85q4njBkve0g76X+zTUXA1NzXiKuTutQwlR08ei
 uZPL9HC9AgcpC2qTFXaD0ai2YvFM+gsE6rSVihIwzj/cN4kpZf6sb+lsxpxLupN/JAPD
 xv1m0iYxvVmEnFFnpjxy05GN/I7mqsqcyOUdhH7Ebe8TqCdrPI5atbH3c4kk8ha5NxkO
 Ak9R+0emr1ruGQlhcujQZedUvk56t/gsbnflKmqXcQ5+pBwY9v194xgOaWk/8XmB1gMD
 71jg==
X-Forwarded-Encrypted: i=1;
 AL+hErFRPWRDMssuGaJZJosPmWKnONwv3+A+R5ywLBPw8Fq2uT3+ntHMXWZ2HUv4aAJ9f1XBu5KFESZYRtk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJs/eMIoS5f93cnleGUv+i9unoB0rpA0PFJmDctDR9xDD4XxTD
 ZlGSj+f6nFkDzx9doC52qh9qFxKmbTz1tPjteM0qEP799Kbc903KoMr3ipa/zpwmKBo=
X-Gm-Gg: AZFdTZe5MwhPnaxS0ySwM/aK/DWFzF8iqmZT0VMXK48+S+dO32+mkJ9LBango5Jk+SI
 bJRKizILPVz61TPkINTn3MiTtaEuPOAjkGg+EZH+cN4iWHUUt6g2rvQfuoUsaDBfHEjs2ivLl5F
 iuafrPdS6xJOEBci7doPDW/XSB/JmePykpbSpzayTNni+bDFw3IcA2RvnDdJKwWKC2RUIvaDtd8
 ydR14bIe1xJYCJIbu0XAyyO0HAR9Z05/NAnXSYJpQc/qCK0SVhgl+DjIejHqbdGkUI4ZOF0yPLc
 paK1Ux/0/wJEQxiTPx+8FCFfqSee+ktU6WnnIq5LSISzcD0i1mKdZV4CcF9FiKi0cYjxnzsEe94
 EQtGgibU68ttMrbeAOgNk9AXpcbFH88IFQipmhK+9KCvAIGeQIXrVkKpgp2zXj1HjqFuqvh+16C
 fQWKiCEBvEdmrhedJZXYQbPvc8qSPHkXEpYQ1q+XULiRYfQcm7oeC9twS18tuYEMj5yMDtXR8Yr
 BmiLM8lDeC5FBfWeRDqnP+2Fa5SLF5Tm4xDM1KQJzipoQbY9ivtEgMLxAHn+h0JanlKta3CC/cZ
 omLD7Hso5AtzrlwKiSz1wP1HckyFdq/PUk5LC8Js6dBot2Q+V7h1sncYjM/EjQ==
X-Received: by 2002:a5d:59c9:0:b0:4f1:5c5e:4887 with SMTP id
 ffacd0b85a97d-4f15c5e4bdfmr22943542f8f.12.1798634827866; 
 Wed, 30 Dec 2026 04:47:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm57390787f8f.26.2026.12.30.04.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:47:07 -0800 (PST)
Date: Wed, 30 Dec 2026 15:47:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fangzhi Zuo <jerry.zuo@amd.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Hung <alex.hung@amd.com>,
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>,
 Ivan Lipski <ivan.lipski@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>,
 Tom Chung <chiahsuan.chung@amd.com>,
 Albert Esteve <aesteve@redhat.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amd/display: fix indenting in
 compute_mst_dsc_configs_for_link()
Message-ID: <azT9SKQMzls3xWbw@stanley.mountain>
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

The min_target_bpp_x16 and max_target_bpp_x16 declarations are
indented one tab too far.  Fix the indenting.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 433106d522d3c..e22f3facacc1f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1360,8 +1360,8 @@ static int compute_mst_dsc_configs_for_link(struct drm_atomic_commit *state,
 	DRM_DEBUG_DRIVER("%s: MST_DSC Try to set up params from %d streams\n", __func__, dc_state->stream_count);
 	for (i = 0; i < dc_state->stream_count; i++) {
 		struct dc_dsc_policy dsc_policy = {0};
-			u32 min_target_bpp_x16;
-			u32 max_target_bpp_x16;
+		u32 min_target_bpp_x16;
+		u32 max_target_bpp_x16;
 
 		stream = dc_state->streams[i];
 
-- 
2.55.0

