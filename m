Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A696606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSpW/Njv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCD9A11253F;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86F8510FD74
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:36:35 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-387486ad5abso1162560eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797334595; x=1797939395; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
 b=zSpW/NjvcrG7S2Js5BU8d2tn7tgCWZHGUv3T+vGOXvfb8OuBa9P/Pymp6M+HpnoygI
 SzWK3Z5Ytv/NQ9PPlRUuF8H3+TPoM2epSxWCPyLMYuO2E7RFmnR6szOOPEKaMRe1LlSN
 FtTUpIlI/chRc370Njqd7kjI8SRWd21VqnYlgWawnHDo+4yd9I6ltBJJ5wmRO0Z01oXL
 baD3JEREXSiiIwzVMzU0ZcdFbEyWt+MUM3E5+EfoIboQtmrFEoosz8/YYylLMiL799gi
 +5/kpSrIWC5d4nXgda/tJsrhOAlraHYk8Oy0fI34xtYmdwKQdGnkmNLTqasAjMqrd8KW
 ne+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334595; x=1797939395;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G0CCixaPNUAW39f3tPaAhNpaapo9Cfe12mA+wl4Tf7o=;
 b=yqpb1izmm8dNJd/m0nhLDGaV5WXv4JGXYi6pS1226kfAc+7DnicCcPDdg27VI5E3o6
 WXEetmT0ghbsf4XTux+CpUBHz6O6vy7ga8cK/70fHA1sy0CVp9GV1wQo1xqWksSojL9U
 u4GGLq+utsnQmbSj0ppZsHtPBwDS8lUeZE6Xlqjuny7f7rfAJtv4/aIRRVIeTxe7pBKa
 N1gnwKPjOaGmor/p72uWIn86azqen/IQJpVdE6RFGNAluZCm+Uw9y11yxOlpEAObPVNz
 2gJ9RnnD+hncd/YXD0NxS9iFOmgSnndkcnPY+I65TlfEJZoWCSCPS/iGnIUACB9yXIXL
 farg==
X-Forwarded-Encrypted: i=1;
 AL+hErGkzkk31JMuFUv5cwMPcJxoinaf0+B7ZIPRw6X7r3vebpsCHeaZym9pK5E54mmCyFagFPu2lF03a0s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhKk6yVFhHJs60v+vtBZWt86A6jOngEdEcZq09WZ4qykOwRspI
 W/jywDav751A5AIiBk0MdqoAX9RjQhMnE9UhmczEpPt/LV6ZfqhbV75V
X-Gm-Gg: AZFdTZeEdb2yEaCT5OslWX6ERIPdGp4ypSEGbqiUJryTUETAl7BuvFsO31J2J9g2qfu
 +3Uljx8CuPAqrH5H4nUwK7JI3KJjUFfiDKrjOG1k1y58Cj+gIg5DqCVW7KN8AYsngVj8aIa/LUe
 xlccQs3NzKfnvLDa/RWtFF/Ed4Z1zatWJp8PmuxS1LVglmpCvnCXfZChuMRJR4QeWpQRmTlh6Ua
 VKSMcyaARKtQANWfw6M7ogBp7/xEv+zDtKNzp0up3LV15WyZE/qV6D/AYPXO/flWH71mG3OuEle
 0cdC9YCb4kIONar/y64IfVi9YUL5saYkGtS/RHK9fwwY4k0ztjRKlh85OgIKaWIym2nVWaKHmJU
 2JDx5Lq7GQhBAz+L9bL29z+SSLI1GkbYCOCz8QHG76lN997pUjRScQXLxelNkmw+soZrUjErh1S
 ymDltaCMAqBTURzsl9afJHL8UskEb89lgoW2BTly1XfRsuU7zhTuBKWRzKUzsCkKua6DTjjGuT+
 hI/8/BzwW3CroZ4Aqt27Fiiga9BC1WRr3+/Af45xdGic3lTh5G0gMv1we3Xa0gS16qEUK03iIgM
 w4qjnAnCDpLgjdD9vZj2qxQvMORIwe4B6vyHu5CDLcV5p+fDp63SJBhJOXWK8Ft9JQ1Pax3qYKc
 =
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id
 5a478bee46e88-38a40adea6emr2771551eec.9.1797334594585; 
 Tue, 15 Dec 2026 03:36:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4d8e370csm376429eec.24.2026.12.15.03.36.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:36:34 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Gyeyoung Baek <gye976@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Tue, 15 Dec 2026 11:36:13 +0000
Message-ID: <20261215113615.2018174-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206025407.560876-1-sidong.yang@furiosa.ai>
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Hi Sidong,

The rocket_drv.c hunk doesn't apply to v7.4-rc6 or linux-next. There,
rocket_probe() already has these two, which drm-misc-next doesn't have
yet, so this will conflict with mainline:

  97e48904cbdb ("accel/rocket: number the cores by devicetree position, not bind order")
  349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")

For a test I redid that hunk by hand on rc6 (the same change, keeping
rc6's cores[core].index = index and devres_release_group() in the error
path); the rocket_job.c half applied as is. On an RK3588 laptop, three
rmmod/insmod cycles of rocket.ko: all three cores probed each time,
three Teflon processes at once ran jobs on all three cores, and there
were no errors or warnings in the kernel log. I didn't try to hit the
race itself.
