Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A14606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEqBel52
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F9E310F8D5;
	Mon, 14 Dec 2026 17:25:04 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A88FD10E6EA
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:31:59 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so2687842c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251519; x=1797856319; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
 b=GEqBel52rynNt39+XXNjw7tYkWMMZXmMZfy0noKEkfrPrUymih6mQjgoCgucS2rXEh
 JMBoNOdCaMaCCfquF/dcMn0bJ1yT3idhbGURebIw9XmYgUMUp4zIf9t80R0h4pXgYDlk
 HlrBBU3JZCfpNv+Arjlvq74txLYtVZRv1SX2mOwx2WOc5hB5yHRNDN8sVhUl+5i91sqW
 O4cHJgYmsdV5kKUyeispf5PjFOlNHPIX4F0pHGYXFMaI79HbJcGWgCwbT/n1xdvVqyuY
 ymp5HtkNz27loFoA6x4fmI5NBdSW5N9Uf825Ktx8iors8QxI1h4/XIKlhjC5iCJwz4YO
 CP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251519; x=1797856319;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
 b=Z2TU8xd/KMlcjBl39qAmKShiLLX7YK4IXet5dLSKNodC32mO+5VcAL4V7N/jhvEt7P
 YG4GwIiUyAIbE4WRvowK5jyIVvr7GvEqq5+WgXyi0UPcEoKOsJo4wjP/rlBjFo44u0c8
 U9W9BR6jvAaIBPwYNHE5UwB7IGUflCufkXDd2MqwLlLyOUtUOq96w3L686NPwcT4pl5B
 ZjRoBEIn7+ur36QsdmSQTgkchf4D22V9tU1uWVqGHrZEqfIOpFwqrEPsf2WTiK7SVoYL
 yKoRTE19EraA+lcojwJV/DyTtQMtfc9hXk+EmpxkD6vQghaMZhlHLcDuRbtk8J6j3Aay
 b45Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGct6pWcHmaphaPbvuRBMDI2HPpjPb0l/dTqJnf9KOCKejBJ9M7pc5KWXTU/ySnQ37CrQyU0NEeP0s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8bOC4Jjn55SJFPPjC0XY1zofDtPgb9eiNFpb4q/yzXt/duTQ8x
 WDM8B9mWUV45OiGgG181ea6cg2gkKklGRpKevrtHeJFcVuBQdCZQzJgw
X-Gm-Gg: AZFdTZfj9Efox0Wo1r2gLSHSfQSqgVt8cBAxfFOoRqIfbmYQyrknhM2nrqgz/idBsQX
 bC0I2/8OOp13hfwV/Z1wfIOmMQVIzlJB4TSZoPhP4JwIznKHVmIJsdJw9G9h3Cssy/j5KCD7USF
 Pnm1dH8mJ+l/Gq4tbSW22YCX7jSi7VQ5DGNLoXyScRJcU8VoF8FB2gqLW2pC6yJ1DHQ6rG/xjOo
 J70REFrwUHt/UAOC6rsEIhyoJ+cXwhBL8axUliaTSCOPgpzzG2H2La33J6T+ZaJUTRjiZnstyZQ
 FbpAqMb2HkToagf/5SU8KRFNUI0oWDE/NfYlvhO0yFbyEc0U01TwkW3h9iguJjSlGwzSttTHq0a
 X2r3iz8NWt2k++YyzJdCIbRC13CojW3CoQGoRWfTsvh+NSywH31ZpjScoBds1q21b6+yN5MIqSc
 IlfFwAE0Hb9C4pAPtGZ2nPLOg92QfVsV/Yv0FeTmHJQcr1V/ypdlqtk4BxZZ8zkoGlqwyvm4oER
 nxR00hB/hCLv67USqWayNbmprLM2Ij8LyeDuva6oxPRtNLC4K5xuZ6XW/g9wPx2hOTLXU3AusxD
 coK8dJ73yLB2BMrBM1tYK88gr3JK5BGJhDAp/zvcgyBzfVzoFQIouqQqvNXkDK4pp2t1teXzHfg
 =
X-Received: by 2002:a05:701b:2415:b0:1b6:1656:5104 with SMTP id
 a92af1059eb24-1b621b93687mr4792979c88.41.1797251518650; 
 Mon, 14 Dec 2026 04:31:58 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:31:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before
 releasing the file's BOs
Date: Mon, 14 Dec 2026 12:31:22 +0000
Message-ID: <20261214123125.1896111-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
 <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
