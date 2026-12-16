Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA40606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBOkQ7fz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 545CA11252F;
	Wed, 16 Dec 2026 08:34:32 +0000 (UTC)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA6711252F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:34:25 +0000 (UTC)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b413f6dda6so131097a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410065; x=1798014865; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
 b=cBOkQ7fz0iRCLLJOn1D206SNaR6mS0ZGLYh3MPUIpXPFXxNi/b1AKJAj/rhus6oQOa
 gfiUn/OfgT4D+xIuDrGB+0ATyBDCEyQU2nxcSZXUnajG8tpjbUNJ1mcRa9XG2Ol66F7M
 CoMt6AOX3xzb9J3zPh0xDdXtwRrCOIDBIlEaU/UOj+aXLlHfJS3v3xHauH2w2VfTsbk2
 2m7Cdnfc0iNi6oOS3bPCNfam28GEjHAgltUDarYNTmF+goCT3yZFtO7YbKE/xnW97E25
 h5Pz86oY6/0006a4g7tM78fv2M7lfk27WLd7SNzGdNhA1UAJY/yaqvMSpwYBzOUkDHTk
 6gyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410065; x=1798014865;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ztdnld67e1dcBh93BUvdXF68127hk0OntJ0VEN8LhIA=;
 b=fJliWRKUlDYmAG4BEAtyYaOScWOAZH4LzNvFomni/ArdAjnn7EDiAaOadPjJDV6WVo
 X+MMTif9x44+yGoTva/vmsVzlIpBDYF1DKc46wRYnF5ROyZOnFZBHK4ErigzcakGibF/
 v2ygoICt7Txe4y3waFAHMdu6f+lyKcETVqIDdCgm7cBbRGCMos62MZCsrzC3c5ffuo/A
 cr0q6UkUHTCMTZqH9lBhLde44gCI8Ra2DUC085m0j3pplyQGE1NTkw74NFxhLu16OJ7R
 PTn6JfW1C5XZGJFgnrDKYNZ1WnTnruTToRg8In6Q403uoxsH/AZjkrXPC0TrUtL5ZYYP
 cNsg==
X-Forwarded-Encrypted: i=1;
 AL+hErEcsKqBWlM69/z8ZzijADwSVYf1hYJtGcUFhozt3yCNvNabX1Fg3arVIl6lyl1wz5CVeP4Opfv+N2o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1SCs+AtU4Ezopuz4uSPSQfFnwttYMd4A9Hqub1oRxFhMzqFFt
 dsN+6BkwpJmacCA49MgLN8cFlwod9WXFjtTDyKvPM2wGNHEZulOKQ6hk
X-Gm-Gg: AZFdTZfZeDfb6mCSic44sxWIE8d/Dx89dZc4juVVrGS8K6EfnPlkWpJGnXiS0sBiKOD
 OLxqistkUPn2zpgusZVJhiUNq9bo5+0lQ/7L1Iyef6vQ2H/dAWOw3knzH5hO/4gTMK1Xt4Rw6XA
 srwYcfN3e6m/6u1VEc57tO3EMoErmNoK4tqX9QcxUOzLIS8mPBQeEzBPTsT57o7lneX1e7x86n2
 dgahikizEZJLiTKHFeC7G1gOV00F0xuRe1dAKms6SFHyzMtYPnsdTlk0C9rA934KZPrbuQfROhr
 8DyZDuyFsxm40VbJGcYxro66E4yus3MgQ9CNmweXUE7PmywPA+PxjBKDRbdzQRabdQpYbYlkd7x
 y2karwfx2Q3+1iM0uVtiTYOufs0a00Y0bDG1SArFteqqMMssnAIUYE5ZXr1JetEu35RF0X9frNZ
 gCB0gbZUlQn+YyMj9zKgp9NjFSDE8vy4Zu4k7O5tQAQ+sOiPB9oN+T0r6mzWmuuJs6YfB6G4/7n
 vjaduX+2hHB6MKQN+aPOupbhN9ELaNlPvBMmYLo5oAoR5oRPUAVpvTrZ1RCTohoOksXi0K4sQXL
 RZciH3ShsXuy7ofgzj7ygMfaxiCkBVZUSVDpKLGy0Ofl2sw=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id
 98e67ed59e1d1-3b946057994mr3402845a91.4.1797410065078; 
 Wed, 16 Dec 2026 00:34:25 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352ef9b5sm8922277a91.11.2026.12.16.00.34.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:34:24 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Sidong Yang <sidong.yang@furiosa.ai>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Li Sheng <wirsbf@gmail.com>
Subject: Re: [PATCH] accel/rocket: Fix iommu_map_sgtable() return value
 handling
Date: Wed, 16 Dec 2026 16:34:20 +0800
Message-ID: <20261216083420.2924920-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216081908.2909797-1-wirsbf@gmail.com>
References: <20261216081908.2909797-1-wirsbf@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please disregard/drop this patch -- I just noticed Sidong Yang already
posted a fix for the same issue on Dec 4:

  https://lore.kernel.org/all/20261204174009.274509-2-sidong.yang@furiosa.ai/

Sorry for the noise!

Best regards,
Li Sheng
