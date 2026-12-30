Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71F7606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BQZjVIqD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9399710EC26;
	Sat,  2 Jan 2027 10:51:36 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B76C210E448
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 12:50:04 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso47300015e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798635003; x=1799239803; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9mjnrJ001s73a9T5J+IhBm3GNKNe6/94gwLGj9EcvAo=;
 b=BQZjVIqDo7WwbjBSIk/wBUzCsD1AXAmdO7M1gJCDGZwRkrt+tAFGDcxVD08i8kv9hj
 EdcByfjr7e/VUUGX8mJBEmMFAqKf8pGjyZKTepMVPfS3cHsQ7JBz2OCZmelkahhR5uuD
 kP8rEStz3IpujoqzVe8TATNY5+Ih5T+lJxwleuzplHSa634bFQnK/xuwzFSgrVjCT7HG
 0z3zwyINGJNjXJuDzporNnGdHRvvY/2n26aWUlZqURGxJm02gGxyjCH9WxzqEabJdT21
 Ko6Sbldmxj6AIRGj+b7WML4xW6MGLVixxhupja2XlWBSk4aN3oEV9I5b1x/W71nWoCQa
 Bxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798635003; x=1799239803;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9mjnrJ001s73a9T5J+IhBm3GNKNe6/94gwLGj9EcvAo=;
 b=x27xH7CuhN04PPLx6jfmPybBlA20f4VX/bqxOUHdGfiV4hdOUDCo5unz6J1aOhZHLh
 14coAhb5DRIf7kBO/44u414UOeYXMrHr25i0I1Fq7CAuRg2lYJsLV9mYApXQu16Mm+4P
 fIXuycSSje8OknoIJw2uHeSzBs+3pYBzK1olvc8L67nG4uh7qI08v3qvX/HI0t5Mw2H1
 63iimZNnf3cVFvJTPFTAanSfvfV6gwqivIEVewytqWYfqNw+eRK9l9N6t3+qp7FyYI7o
 F/47eb/iR/5bl/pNxIS/11j5jqfkJ3UAZW8bss+xj/w6rkbTcyeWXNlsEla2jScQj+/Z
 T8Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErHKEmhSh7/k9LHv8gag/3bZTN9+APkRAhgWUTM4jeyvpeTuILmydayI9X3O8Fpk+JXNOl3hIB0aKpA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHY521AeY9AizVu4oBmmYezA9KLRAGT/9PWKbnFnGiiXPU/LQaj
 ShEUsI+/B6z2q6Kb+8SAvoPrxvIzsvV5W8zKn4HQ0AhaSxx/5FSLyQHGG3PBMpP9Flo=
X-Gm-Gg: AZFdTZfNKC+njXNUwYSkR0Kzt8/xqPCvNp7pEU+0T6EXEJgv4O97gHQqu/n90PtpEEc
 4Rs/JHDOXMyg2N+/+9Ipoo6s5ryHnLTaRuOnWDGuUjXNCP8c+MbWf+ziZIw+dNvEa+0YBdiLzcs
 km8HS3K/dxSIpl/mK6zuvhz0PimFDU4aFqOTbjq4b4kCJ3WbOEUi5tErUFaFYQGvfSKQlkqS+1Z
 UaEcM4ggzH3y9Hu2k1qrU4pp0ruLsyoi3jg/bk5GzTaqpXVHGT7PQ+UF7JpqOoyopzezEbRJ9EP
 M8S95ONG8Mtf6tfm2qQsV/6xAepVxqaUl6mwz/3WEmKYOXVOpyvY/zAsTLGXcgugsicnJpzNMcg
 1Hdr0uz9jZWKPv4iI6+2+/Xg1tBzd3+nybS1U7sKcx99L62tXkMUqqvO3QpPac0+eTEfn/Z4hxJ
 HASO//LwL8s9hPE9ppMqZg4E0uikUkm0FTryQAi0HBaa+OCwMi+WRK8FcaqxXtgBuGX8JYtFB0G
 6mCTbcynbiApWKWv+x3DALAZtoYuaVPVRoG1qGI8tYUIGTqk6duToRT2/LenF5ARSEPuIkVlYvx
 bhzu24PRHK2wQRIJtGs/BN8HShdidfyyU8zrcwg/
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id
 5b1f17b1804b1-4bdcf8d6febmr426633315e9.24.1798635003008; 
 Wed, 30 Dec 2026 04:50:03 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm874988945e9.4.2026.12.30.04.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:50:02 -0800 (PST)
Date: Wed, 30 Dec 2026 15:49:59 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Frank Min <Frank.Min@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jesse Zhang <Jesse.Zhang@amd.com>, Sunil Khatri <sunil.khatri@amd.com>,
 Timur =?iso-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: fix indenting in gfx_v13_0_kiq_init_register()
Message-ID: <azT99-2El1Tb_KQw@stanley.mountain>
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

The "if (amdgpu_emu_mode == 1)" statement is part of the loop, but it
is indented one tab too little, so it looks like it comes after the
loop.  Indent it one more tab.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 5eacf1416e833..888734c044099 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -3250,8 +3250,8 @@ static int gfx_v13_0_kiq_init_register(struct amdgpu_ring *ring)
 			if (!(RREG32_SOC15(GC, 0, regCP_HQD_ACTIVE) & 1))
 				break;
 			udelay(1);
-		if (amdgpu_emu_mode == 1)
-			msleep(1);
+			if (amdgpu_emu_mode == 1)
+				msleep(1);
 		}
 		WREG32_SOC15(GC, 0, regCP_HQD_DEQUEUE_REQUEST,
 		       mqd->cp_hqd_dequeue_request);
-- 
2.55.0

