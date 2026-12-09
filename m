Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE24606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlG+QKAi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B28C410E1A3;
	Wed,  9 Dec 2026 07:06:48 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F190210E5A8
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:06:41 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a358881793so356422f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796800000; x=1797404800; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SyBa9CISIQ3zKbmuIZ0HBM9yHKRwx5X1tIngxQTZC/I=;
 b=BlG+QKAiKtogppPMgyLg+igna4BvIjdmLjWv9jGoB+GFcvcNC02wnQgMI5CkdQ20vd
 NmcnynD3wbjMdDx30SDWpXWyIRgHj1/Unaxhi+TtedV7zXP1W98Xdc9JPjtTkYw6Do/i
 cZuAnwVmS65o0Qe1n/BuUFJrYxuUjhEQr7+OcQ3f1t5perZU6wnGM1KTr7HmMnnVib2/
 jF6RG2UurAdieTeWrSNS2ywc3TkfpQ3vCK4ZhbpPhBYnICTcs3FUYqwR3r50wWUc6cgp
 bwbLoGu3GeBAkCdiabe/iOgLhSE9CM5WmfMD1jPjHWWyPfYT7xRuNeCa17bcxH89U3ri
 EwVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800000; x=1797404800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SyBa9CISIQ3zKbmuIZ0HBM9yHKRwx5X1tIngxQTZC/I=;
 b=wA5AWVhHDpJ25hHSXYEpnpF8tBJKRCTULVywaHEtnekZd6DKvJorVrMD0SFgJgetUL
 /F9d8CKEMqZMTvHZbuuzMJGoFrEIKrtFmLut58Gt0/mUJXndDptyQP9uzreBFi9L7dpT
 /uUphSmGKmF3LPF91nyBg1R/8USYmXJY/kwyf4eu1SxrKHekSI2PxMSIBJ1Sq78mZ5mu
 DROZ0dVKSu2ozc5F/kueoqYAedPja5nZ1yL1jK6+IsNAR23ql3/UCUfKuNRHv4ymbArS
 rdbN0wrkxebY5lVLhsT5W99X8v4OXMEariFjMd/UkTPH8YQkCbBt5EvC/kI5Wp0hlEr0
 wXeQ==
X-Gm-Message-State: AB4q+uE0jV70haNtDmLlIsCZTzwR4g1SDrsVPZT/gERiHKSoF2Y65Gq1
 7TnW2eYydMvGT2OrXcd61Gs2EpCJTTCiEjiDPBBjXJfclV3FuVlAUXXL
X-Gm-Gg: AZFdTZfaHtG5zCCFvl7sQRYmMRGniLGZlpKL95ufRs0cJaH5bAbrSIXwxCPMSmAxMsP
 +V6Cr9OdyReeTvzLUGhoVKqHJTVY2YHgMv37lQjnmZDzTheWdavk8cFqwBXq5nnsWbHDHq9JVGP
 fTikg0SxNmW7qNH0ullCXn3O8VKilzyl/lm1haXktbhrz0HiCvQMU/FSQ5fyng3JlDwl+o7N26e
 IxmDHqOdPqgWrcuO8Y32+suAkcr2EBCrcbAX0X2iBRVl3OGaEWAEEnHI6+J4xX5yEJ8b0ux9dD4
 D8k56NKox1vEVR9azYQt0EV30cRyK2KWqPMDwFhO4rNmSSWt1Py445ePCFsEJdAYfEFs6U/5RPN
 5yMvWhiKP1mhUBQ3a0olkEtkHl1xFZ/jmE5GjwG1o2sYHA0wZ/N2h2AZ4wwYpSGvA3fIvPCFBlM
 854kVaZ+1D+GHnQpbO26sRFIjb2UnngJu2vzR7rAhNXNMck6vZKldLKd+aPmbCAtuN7DfhlqnNw
 e2hwG/l166NdW/9C+fdYeNuQDQLMZVcMx9ceuTSAfuVdevaCEHR5zf3mm+k5l72o+do76i07Qec
 dNd3H7XHno8f43SMmb8PDeWyoF91omU=
X-Received: by 2002:a05:6000:29c9:b0:4a8:12d3:c0b2 with SMTP id
 ffacd0b85a97d-4e04c0211b7mr1863118f8f.23.1796800000220; 
 Tue, 08 Dec 2026 23:06:40 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885a604sm4340179f8f.24.2026.12.08.23.06.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:06:38 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/fixed: use fls64() in drm_fixp_msbset()
Date: Wed,  9 Dec 2026 08:06:32 +0100
Message-ID: <20261209070632.454865-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
References: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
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

A gentle ping on this one, sent three weeks ago. It still applies to
drm-misc-next. Anything blocking it, or does it just need more time?

Thanks,
Oarora Etimis
