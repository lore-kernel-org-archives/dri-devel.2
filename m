Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8013606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8H9pBd0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16B61112E77;
	Thu, 17 Dec 2026 09:30:04 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8C13112E96
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:29:57 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so4487875e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797499796; x=1798104596; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CFHzsjelzRGO7LV+H8RJ9DMA0P9GkSQ/6KTY9c2hpSw=;
 b=n8H9pBd0a1Bl0FkAFgo+MBreFLAKYgJe7iCy5rZjWyWY57se3UBVVdplg3sSxeq6Co
 HizHLGZg71irgv4sKgvw3VU1Qd0CBCdN2YzTBVMxLzxQqY3Z2lNc/WFA8zzOvKS09m7o
 vx7UThi/bsR77+h2UknOGlv8RRPcohgAdYVYzgZR3JoVaDFNsMmeDV79Ed5cOaa5vua6
 U7IdxnRU1CPr7qBho4RaKe/+ieSfSUlZFU20IYFLAZexB9MrKjBn+97JSxthAaYq21iD
 ZxnjvWcbM0RwXjxLvWTQwjzpu448vnAJW9mQWvCaoh7OYLsHF5YEop9cHKOntS//lgIH
 E9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797499796; x=1798104596;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CFHzsjelzRGO7LV+H8RJ9DMA0P9GkSQ/6KTY9c2hpSw=;
 b=blc6Xr/hnXaEf3C8P68uXAlo0DFGI7ILKtyEvKFVsMV46NMve9GwMTlhARZdI+Nhuu
 HUykdR9mG7jsGgGKusH2tCgjr3kOHPNCUpbrv4VYd2GqTxMNW79lKWPjdIXuws0oXw9n
 MViW2Sqz6m0xJR7rD7BLVn+91vLCIernE2WuCMIRouYXkBheygtSNpAo7zeoe9jKe+SC
 OJlFCXmsszYZT82bkoqazMH/MB8dheqr6yHY1ZqVR6wuIxADb5PVI3BX9g2xci/AcWYS
 z/yc9uJb1+f6G6oYD9d+0+Y9Ev51y5CPJBj/eQBzdVkZS6/bmp/SHr/tpsg25Je2qbA7
 QkxQ==
X-Gm-Message-State: AB4q+uFnwojhUGp3DVC6GJH88uJTGBTSiPvqdPcPa5jav/R8l/8sJ5OK
 5ZHeGG0D4TEAALPYNjGjHZK5oS2ZE8p7kgBrw1m/vaOoXB/yWAbWGrVE
X-Gm-Gg: AZFdTZfMaaoiu8ZfwAonVv3SyTAHcutsj+TUv+YZqqymKpKp5wWaTlQDOoUVCNHISRY
 2s32Xqm3F0wupLF0NVZKsrXYSn8r17656Wo6rt7Rh+dX0nztKXRINvX4QmuMS4e7mr0hwM/Cjo2
 dH7ncSyqZFOMPPjPwW6UXzFKMfpq/adFZUtS18dRiDBnzauA4SBIBlOfGEsgHYgjWf9ZRGGKgh4
 Qw4w2XHCrHfbUcPm89lRHFGhb53Z+0VMKhPeKvVGu+PRGP3wW6ik3w+RxqG1+ulsyOOV6PUOehS
 0LMOHV5ZK1sJ5a/YayRF50Prgl1P6Y1qk7mwBilo3lIOz4oSfGzTyIu8psjEXwbuv6/4t8cfzV9
 wroCzlL0caa48eKtUi0hNjSqlpFtR1boskkfyqrNYum5FNkKn2R0pp14xg+C6ZVUhoqai1YN0SQ
 23lecB6Phv9ssis8etfc5DAW6QC6PEYvZLL4+rHIIZdHr2oEmy86dKXXU48BPJUlAoMRirgs3E9
 wSL5POtWZleYVNcxtwcBVu2d7XlMpQm7amJTR8dtumY/mDPIHPjNBO9//PnwURZ6P6NHHlHqnLo
 W/ZLdF3vC6InmmDA4Fe/Fqq2wAqn/A396gZGX1gk58DorYwPicZ3EhCG2eHV
X-Received: by 2002:a05:600c:628c:b0:4bb:ac6c:de67 with SMTP id
 5b1f17b1804b1-4bd9e0bab26mr23280505e9.14.1797499795531; 
 Thu, 17 Dec 2026 01:29:55 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8911sm173050605e9.4.2026.12.17.01.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:29:55 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
References: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
Subject: Re: [PATCH] drm/fixed: use fls64() in drm_fixp_msbset()
Message-Id: <179749979137.46760.400026185222729681.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:29:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 17 Nov 2026 12:32:19 +0100, Oarora Etimis wrote:
> Replace the loop with fls64() on the value with the sign folded away.
> 
> Output is unchanged. The loop runs once per bit it has to skip, so a
> channel value takes it about 47 iterations and 347 executed
> instructions. The replacement is 6, and the work is one bit scan: bsr on
> x86-64, two bsrl on i386, clz on arm and riscv.
> 
> [...]

Applied, thanks!

[1/1] drm/fixed: use fls64() in drm_fixp_msbset()
      commit: 57df5570d4f04579ff125a095b1dfedc80d9f3c2

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

