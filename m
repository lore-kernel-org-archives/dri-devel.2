Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15651606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Kne09+OX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EEDB10F17D;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FD1310E110
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
 s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
 Message-Id:Date; bh=EsXZDu+zw37NjD5tFCw8i1n2zN3oCDpIUb+jDCh/dR8=;
 b=Kne09+OXcq+TlpLlohNzJKAeOoskNTC+1WgxntWtC4qnPVTJC6emdpqSE9trKD
 VQGoC4txzJIEoG/DjhVhNHay456QkbJbiYf7nbpjT5VaVC90i/D7uJ5a/zH9tC0f
 i5mHzFm6/P4r2evwjR09mCLka1PjyMSJ4qlU1kNcPZdPY=
From: Bilal Hashim <AeeSec@126.com>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: fix UAF of rocket_file_priv in
 rocket_gem_bo_free()
In-Reply-To: <20261129060519.1661679-1-sidong.yang@furiosa.ai>
References: <20261128140353.90-1-AeeSec@126.com>
 <20261129060519.1661679-1-sidong.yang@furiosa.ai>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnR+tzygtrcCTmEA--.5090S2
Message-Id: <6B0BCA74.0C55EF.00008@m16.mail.126.com>
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJb18UUUUU
Date: Sun, 29 Nov 2026 14:47:17 +0800 (CST)
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBnhRtCGsLynQBxQAA31
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidong,

Thanks for the pointer! I hadn't checked drm-misc-fixes before sending
this against 7.3.6 — I'll make sure to check the latest subsystem trees
next time.

Best regards,
Bilal

