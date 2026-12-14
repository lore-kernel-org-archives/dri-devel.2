Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2152606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivrsQyEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2785D10F883;
	Mon, 14 Dec 2026 17:23:47 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C003A10E7A4
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:32:00 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-170135e43c7so5548620c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251520; x=1797856320; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
 b=ivrsQyEF7S00t2dM0ve/Ndwu+WbE4HXaKZi9FNu6engFIB7DyKO+h30GatSyRCJOsQ
 BCvAKNzF65dBtUBvqQ+44pJYucAzdsMKEZeZZNyrl2UecNDhTx9x87AXwNKAIKK5gIkz
 tgOrSgGxtkvjDd9M2v+PZkW1F0wsQgb6aByQKcwtSM+846g74R9l2y9+nlkPxt8/acOn
 WTN1inrkKwKbPKYRMO/om77YPykmWFxGBOnVxnq+Ilkh4tjsNsWGTc+GGQGLran7nI3p
 eak2fVWnHlV/IAfpRSKiKWPwtv/pvRR1aGLm1vWaqQ8nflBwXs1fo0nQZSbky3KjD0gR
 aV7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251520; x=1797856320;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
 b=W9IW0mS0HWogfN/oRtwuLbM1IlwEyAoGnoGFY8S8U9usPG8KvAuzZDs+uIMkWG1Y/C
 uRKtL1o4aUdRfALvkp+2SEVjUBrxTdORbf+Xeyclr47gt+IHkaUbZQTGD9fSbszOxzlG
 ylRzyhurPa7bNKqebfLAiLs/3Y3JixgF5c22pMRHE4vKCZVbBYjt0U+Ma9HY47uD/DMA
 kUtxM2vOP/XC7UGQ4hv5httX1d3kVtYrKDf1rYTglQKjLDNiPPhBrchGeoX1jvVywEPI
 5y1DY1Tf7Uztjj2+H8lKxB/Ut7gklkiJBSfygBalvOrkd2nDCOsKse5NsHq5FyQpBdtu
 PkTw==
X-Forwarded-Encrypted: i=1;
 AL+hErFrIv4xwwpmxczZuJNoikEpumHXxwtoKcW9Ib2ElsZalMcC09gDyL5W/GppybosWnDm94uPn4hqK+E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+ZW6SQO6cxu/tKPlCLKQwz3XiycNrOqpB2CR+4FWxOzJ7V3kQ5
 8TErd0eP0m7goyUYFUDHpjFEtaI82NupjVFXtIZUJJ/FcF31Ywe/OkkH
X-Gm-Gg: AZFdTZcBwE9DY7GfuohXkZjww+tkOS0G5AVy+5KPNj2iwikrWGPooYkQE2RNIwc+Fz4
 1DHah1dye1q9Pd/BY3YH1OpacCEKXvWx7P6oVMfbd3tpzKDp+pwtkaE6PCeGQ+nHvGlabPKRAni
 zAsD8wshVKfGeVhQOzZrBGIwjUr14Xhedbqptt/yWmHVo0IqsfGXI/BtLQ9M8QoYSpry+f/TGnv
 0PWU77A+hAnxASQHj3LXjoFyCMFZao/uFO2o4wF7aftR/s+zfJ5OspCXUJulEzS4wHHo/w5R71O
 jLRzhpLdJdDrAEH5XxWcHDMDwZLXhVhqWVitrbewnMPQVq25u1ccYI0b5WtlZTS2Knps04he0u+
 Nidxx6ceNuLHfR+cknqKWa52RTcgIq6YAtP7Eg1n0fhK/TBiW9AbmmC1P/h3x+YVUbsVJaIHJ/R
 Cg8FjfIl6yjO2dScReJhV34WTPU5zczCrskwY16HPpL2qe8cAi7vt3gEzmS8/K4I0GF/y7U753U
 0Arimbck/TkAhC0B6ojTI/5c8E2nHy+tpJhED0RCREuDXyZ2gznhrswt1UXIa9OcAaJBJkgmX/G
 aeGDdjJylNHJ4H3j0pl9Kqm8hjnGlZFJ6LeYm6lGqv9/YUjkkboxKz/m21B0K5TsmCHGPBaNScT
 S
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id
 a92af1059eb24-1b6252bbab5mr5124691c88.22.1797251519923; 
 Mon, 14 Dec 2026 04:31:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:31:59 -0800 (PST)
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
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its
 IOMMU
Date: Mon, 14 Dec 2026 12:31:23 +0000
Message-ID: <20261214123125.1896111-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
 <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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
